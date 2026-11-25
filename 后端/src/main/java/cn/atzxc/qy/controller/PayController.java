package cn.atzxc.qy.controller;

import cn.atzxc.qy.domain.ResponseResult;
import cn.atzxc.qy.domain.Task;
import cn.atzxc.qy.domain.User;
import cn.atzxc.qy.mapper.TaskMapper;
import cn.atzxc.qy.mapper.UserMapper;
import cn.atzxc.qy.service.BalanceService;
import cn.atzxc.qy.service.TaskService;
import cn.atzxc.qy.utils.JwtUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/user/pay")
public class PayController {
    @Autowired
    private TaskService taskService;
    @Autowired
    private BalanceService balanceService;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private TaskMapper taskMapper;
    @Autowired
    private PasswordEncoder passwordEncoder;

    /**
     * 余额支付任务
     * 1. 校验支付密码
     * 2. 查询任务金额
     * 3. 扣除余额
     * 4. 修改任务状态为"待接单"
     * 5. 记录流水
     */
    @PostMapping("/taskPay")
    public ResponseResult taskPay(@RequestHeader("token") String token,
                                  @RequestHeader("taskCode") String taskCode,
                                  @RequestBody(required = false) Map<String, String> body) throws Exception {
        Long userId = parseUserId(token);

        // 1. 校验支付密码
        String payPassword = null;
        if (body != null) {
            payPassword = body.get("payPassword");
        }
        User user = userMapper.selectById(userId);
        if (user.getPayPasswordSet() == null || user.getPayPasswordSet() != 1) {
            return new ResponseResult(402, "请先设置支付密码");
        }
        if (payPassword == null || !passwordEncoder.matches(payPassword, user.getPayPassword())) {
            return new ResponseResult(401, "支付密码错误");
        }

        // 2. 查询任务金额
        LambdaQueryWrapper<Task> qw = new LambdaQueryWrapper<>();
        qw.eq(Task::getTaskCode, taskCode);
        Task task = taskMapper.selectOne(qw);
        if (task == null) {
            return new ResponseResult(400, "任务不存在");
        }
        double amount = task.getTaskReward();

        // 3. 扣除余额
        double result = balanceService.deduct(userId, amount, taskCode, "任务支付 - " + taskCode);
        if (result < 0) {
            return new ResponseResult(403, "余额不足，请先充值");
        }

        // 4. 修改任务状态
        int num = taskService.upTaskPayStatus(token, taskCode);
        if (num > 0) {
            return new ResponseResult(200, "付款成功", result);
        }

        // 支付成功但状态更新失败，退款
        balanceService.refund(userId, amount, taskCode, "支付异常退款");
        return new ResponseResult(400, "付款失败");
    }

    /**
     * 取消任务并退款
     * 退回已支付的金额到用户余额
     */
    @PostMapping("/taskPayCancel")
    public ResponseResult taskPayCancel(@RequestHeader("token") String token,
                                        @RequestHeader("taskCode") String taskCode) throws Exception {
        Long userId = parseUserId(token);

        // 查询任务金额
        LambdaQueryWrapper<Task> qw = new LambdaQueryWrapper<>();
        qw.eq(Task::getTaskCode, taskCode);
        Task task = taskMapper.selectOne(qw);

        if (task != null && !"未付款".equals(task.getTaskStatus()) && !"已取消".equals(task.getTaskStatus())) {
            double amount = task.getTaskReward();
            // 退回余额
            balanceService.refund(userId, amount, taskCode, "取消任务退款 - " + taskCode);
        }

        // 修改任务状态为已取消
        int num = taskService.upTaskPayStatusCancel(token, taskCode);
        if (num > 0) {
            return new ResponseResult(200, "取消成功，已退款");
        }
        return new ResponseResult(400, "取消失败");
    }

    private Long parseUserId(String token) throws Exception {
        Claims claims = JwtUtil.parseJWT(token);
        return Long.parseLong(claims.getSubject());
    }
}
