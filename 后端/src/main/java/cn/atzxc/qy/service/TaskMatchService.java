package cn.atzxc.qy.service;

import cn.atzxc.qy.domain.Address;
import cn.atzxc.qy.domain.Rider;
import cn.atzxc.qy.domain.User;
import cn.atzxc.qy.domain.vo.TaskVo;
import cn.atzxc.qy.mapper.*;
import cn.atzxc.qy.utils.JwtUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.*;

/**
 * 任务智能匹配服务
 * 采用多维度加权评分算法，为骑手推荐最合适的任务
 *
 * 评分维度及权重：
 *   校区距离匹配  30% - 骑手地址与任务取货地址是否在同一校区
 *   历史接单偏好  25% - 骑手历史接单分类占比与当前任务分类的匹配度
 *   骑手信用评分  20% - rider表scores字段归一化
 *   任务时效紧迫度 15% - 截止时间越近得分越高
 *   性别匹配     10% - 任务性别要求与骑手性别是否匹配
 */
@Service
public class TaskMatchService {

    private static final double WEIGHT_CAMPUS = 0.30;
    private static final double WEIGHT_PREFERENCE = 0.25;
    private static final double WEIGHT_CREDIT = 0.20;
    private static final double WEIGHT_URGENCY = 0.15;
    private static final double WEIGHT_GENDER = 0.10;

    @Autowired
    private TaskMapper taskMapper;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private AddressMapper addressMapper;
    @Autowired
    private RiderMapper riderMapper;
    @Autowired
    private OrderMapper orderMapper;

    public List<TaskVo> getMatchedTaskList(String token, Long categoryId) throws Exception {
        Claims claims = JwtUtil.parseJWT(token);
        Long userId = Long.parseLong(claims.getSubject());

        // 1. 查询骑手基本信息
        LambdaQueryWrapper<User> userQuery = new LambdaQueryWrapper<>();
        userQuery.eq(User::getUser_id, userId);
        User user = userMapper.selectOne(userQuery);
        if (user == null || user.getUniversity() == null) {
            return Collections.emptyList();
        }

        // 2. 查出所有待接单任务（复用现有查询）
        List<TaskVo> tasks = taskMapper.selectListByUniversityAndCategory(
                user.getUniversity(), categoryId, userId);
        if (tasks == null || tasks.isEmpty()) {
            return Collections.emptyList();
        }

        // 3. 补充地址信息
        for (TaskVo task : tasks) {
            fillAddress(task);
        }

        // 4. 构建骑手画像
        RiderProfile profile = buildRiderProfile(userId, user);

        // 5. 计算每个任务的匹配分数
        for (TaskVo task : tasks) {
            int score = calculateMatchScore(task, profile);
            task.setMatchScore(score);
            task.setMatchLevel(scoreToLevel(score));
        }

        // 6. 按匹配分数降序排序
        tasks.sort((a, b) -> b.getMatchScore() - a.getMatchScore());

        return tasks;
    }

    /**
     * 计算单个任务的匹配分数（0~100）
     */
    private int calculateMatchScore(TaskVo task, RiderProfile profile) {
        double campusScore = calcCampusScore(task, profile);
        double preferenceScore = calcPreferenceScore(task, profile);
        double creditScore = calcCreditScore(profile);
        double urgencyScore = calcUrgencyScore(task);
        double genderScore = calcGenderScore(task, profile);

        double finalScore = WEIGHT_CAMPUS * campusScore
                + WEIGHT_PREFERENCE * preferenceScore
                + WEIGHT_CREDIT * creditScore
                + WEIGHT_URGENCY * urgencyScore
                + WEIGHT_GENDER * genderScore;

        return (int) Math.round(finalScore);
    }

    /**
     * 校区距离匹配（满分100）
     * 同校区=100, 同校不同校区=60, 无地址信息=50
     */
    private double calcCampusScore(TaskVo task, RiderProfile profile) {
        if (profile.campus == null || task.getAddressHome() == null) {
            return 50;
        }
        String taskCampus = task.getAddressHome().getCampus();
        if (taskCampus == null) {
            return 50;
        }
        if (profile.campus.equals(taskCampus)) {
            return 100;
        }
        return 60;
    }

    /**
     * 历史接单偏好匹配（满分100）
     * 该分类在骑手历史中占比越高得分越高，无历史记录得基础分50
     */
    private double calcPreferenceScore(TaskVo task, RiderProfile profile) {
        if (profile.categoryPreference.isEmpty()) {
            return 50;
        }
        Long taskCategory = task.getTaskCategoryId();
        if (taskCategory == null) {
            return 50;
        }
        int totalOrders = profile.categoryPreference.values().stream()
                .mapToInt(Integer::intValue).sum();
        Integer categoryCount = profile.categoryPreference.getOrDefault(taskCategory, 0);
        double ratio = (double) categoryCount / totalOrders;
        return 50 + ratio * 50;
    }

    /**
     * 骑手信用评分（满分100）
     * scores范围假设0~100，直接归一化
     */
    private double calcCreditScore(RiderProfile profile) {
        if (profile.scores < 0) {
            return 50;
        }
        return Math.min(profile.scores, 100);
    }

    /**
     * 任务时效紧迫度（满分100）
     * 距截止时间≤2小时=100, ≤12小时=85, ≤1天=70, ≤3天=50, >3天=30
     */
    private double calcUrgencyScore(TaskVo task) {
        if (task.getTaskDeadlineTime() == null) {
            return 50;
        }
        long now = System.currentTimeMillis();
        long deadline = task.getTaskDeadlineTime().getTime();
        long remainMs = deadline - now;
        if (remainMs <= 0) {
            return 100;
        }
        long hours = remainMs / (1000 * 60 * 60);
        if (hours <= 2) return 100;
        if (hours <= 12) return 85;
        if (hours <= 24) return 70;
        if (hours <= 72) return 50;
        return 30;
    }

    /**
     * 性别匹配（满分100）
     * 不限=100, 性别匹配=100, 不匹配=20
     */
    private double calcGenderScore(TaskVo task, RiderProfile profile) {
        String demand = task.getTaskSexdemand();
        if (demand == null || "不限".equals(demand)) {
            return 100;
        }
        String riderGender = profile.gender == 1 ? "男" : "女";
        if (demand.equals(riderGender)) {
            return 100;
        }
        return 20;
    }

    private String scoreToLevel(int score) {
        if (score >= 85) return "极力推荐";
        if (score >= 70) return "非常匹配";
        if (score >= 55) return "推荐";
        return "一般";
    }

    /**
     * 构建骑手画像：默认地址校区、历史偏好、信用分、性别
     */
    private RiderProfile buildRiderProfile(Long userId, User user) {
        RiderProfile profile = new RiderProfile();
        profile.gender = user.getGender();

        // 骑手信用分
        LambdaQueryWrapper<Rider> riderQuery = new LambdaQueryWrapper<>();
        riderQuery.eq(Rider::getUserId, userId);
        Rider rider = riderMapper.selectOne(riderQuery);
        profile.scores = (rider != null) ? rider.getScores() : 50;

        // 骑手默认地址的校区
        LambdaQueryWrapper<Address> addrQuery = new LambdaQueryWrapper<>();
        addrQuery.eq(Address::getUserId, userId);
        addrQuery.eq(Address::getIsDefault, 1);
        addrQuery.eq(Address::getIsDelete, 0);
        addrQuery.last("LIMIT 1");
        Address defaultAddr = addressMapper.selectOne(addrQuery);
        profile.campus = (defaultAddr != null) ? defaultAddr.getCampus() : null;

        // 历史接单分类偏好
        List<Map<String, Object>> prefList = orderMapper.selectCourierCategoryPreference(userId);
        profile.categoryPreference = new HashMap<>();
        if (prefList != null) {
            for (Map<String, Object> row : prefList) {
                Object catId = row.get("categoryId");
                Object cnt = row.get("cnt");
                if (catId != null && cnt != null) {
                    profile.categoryPreference.put(
                            Long.parseLong(catId.toString()),
                            Integer.parseInt(cnt.toString()));
                }
            }
        }

        return profile;
    }

    private void fillAddress(TaskVo taskVo) {
        String homeId = taskVo.getTaskHomeaddressId();
        if (homeId != null) {
            LambdaQueryWrapper<Address> q1 = new LambdaQueryWrapper<>();
            q1.eq(Address::getAddressId, homeId);
            taskVo.setAddressHome(addressMapper.selectOne(q1));
        }
        String goId = taskVo.getTaskGoaddressId();
        if (goId != null) {
            LambdaQueryWrapper<Address> q2 = new LambdaQueryWrapper<>();
            q2.eq(Address::getAddressId, goId);
            taskVo.setAddressGo(addressMapper.selectOne(q2));
        }
    }

    /**
     * 骑手画像内部类
     */
    private static class RiderProfile {
        String campus;
        long scores;
        long gender;
        Map<Long, Integer> categoryPreference;
    }
}
