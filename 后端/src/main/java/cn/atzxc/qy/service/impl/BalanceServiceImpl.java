package cn.atzxc.qy.service.impl;

import cn.atzxc.qy.domain.BalanceRecord;
import cn.atzxc.qy.domain.LoginUser;
import cn.atzxc.qy.domain.User;
import cn.atzxc.qy.mapper.BalanceRecordMapper;
import cn.atzxc.qy.mapper.UserMapper;
import cn.atzxc.qy.utils.RedisCache;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import cn.atzxc.qy.service.BalanceService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.List;

@Service
public class BalanceServiceImpl implements BalanceService {

    @Autowired
    private UserMapper userMapper;
    @Autowired
    private BalanceRecordMapper balanceRecordMapper;
    @Autowired
    private RedisCache redisCache;

    @Override
    @Transactional
    public double recharge(Long userId, double amount) {
        UpdateWrapper<User> uw = new UpdateWrapper<>();
        uw.eq("user_id", userId);
        uw.setSql("balance = balance + " + amount);
        userMapper.update(null, uw);

        User user = userMapper.selectById(userId);
        double balanceAfter = user.getBalance();

        insertRecord(userId, "充值", amount, 1, balanceAfter, null, "余额充值");
        syncRedisBalance(userId, user);
        return balanceAfter;
    }

    @Override
    @Transactional
    public double deduct(Long userId, double amount, String orderCode, String remark) {
        UpdateWrapper<User> uw = new UpdateWrapper<>();
        uw.eq("user_id", userId);
        uw.ge("balance", amount);
        uw.setSql("balance = balance - " + amount);
        int rows = userMapper.update(null, uw);
        if (rows <= 0) {
            return -1;
        }

        User user = userMapper.selectById(userId);
        double balanceAfter = user.getBalance();

        insertRecord(userId, "支付", amount, -1, balanceAfter, orderCode,
                remark != null ? remark : "任务支付");
        syncRedisBalance(userId, user);
        return balanceAfter;
    }

    @Override
    @Transactional
    public double refund(Long userId, double amount, String orderCode, String remark) {
        UpdateWrapper<User> uw = new UpdateWrapper<>();
        uw.eq("user_id", userId);
        uw.setSql("balance = balance + " + amount);
        userMapper.update(null, uw);

        User user = userMapper.selectById(userId);
        double balanceAfter = user.getBalance();

        insertRecord(userId, "退款", amount, 1, balanceAfter, orderCode,
                remark != null ? remark : "订单退款");
        syncRedisBalance(userId, user);
        return balanceAfter;
    }

    @Override
    @Transactional
    public double income(Long userId, double amount, String orderCode, String remark) {
        UpdateWrapper<User> uw = new UpdateWrapper<>();
        uw.eq("user_id", userId);
        uw.setSql("balance = balance + " + amount);
        userMapper.update(null, uw);

        User user = userMapper.selectById(userId);
        double balanceAfter = user.getBalance();

        insertRecord(userId, "收入", amount, 1, balanceAfter, orderCode,
                remark != null ? remark : "接单收入");
        syncRedisBalance(userId, user);
        return balanceAfter;
    }

    @Override
    @Transactional
    public double withdraw(Long userId, double amount) {
        UpdateWrapper<User> uw = new UpdateWrapper<>();
        uw.eq("user_id", userId);
        uw.ge("balance", amount);
        uw.setSql("balance = balance - " + amount);
        int rows = userMapper.update(null, uw);
        if (rows <= 0) {
            return -1;
        }

        User user = userMapper.selectById(userId);
        double balanceAfter = user.getBalance();

        insertRecord(userId, "提现", amount, -1, balanceAfter, null, "余额提现");
        syncRedisBalance(userId, user);
        return balanceAfter;
    }

    @Override
    public List<BalanceRecord> getRecords(Long userId) {
        LambdaQueryWrapper<BalanceRecord> qw = new LambdaQueryWrapper<>();
        qw.eq(BalanceRecord::getUserId, userId);
        qw.orderByDesc(BalanceRecord::getCreateTime);
        return balanceRecordMapper.selectList(qw);
    }

    @Override
    public double getBalance(Long userId) {
        User user = userMapper.selectById(userId);
        return user != null ? user.getBalance() : 0;
    }

    /**
     * 同步余额到Redis缓存，保证"我的"页面显示最新余额
     */
    private void syncRedisBalance(Long userId, User user) {
        try {
            String redisKey = "login:" + userId;
            LoginUser loginUser = redisCache.getCacheObject(redisKey);
            if (loginUser != null) {
                loginUser.getUser().setBalance(user.getBalance());
                redisCache.setCacheObject(redisKey, loginUser);
            }
        } catch (Exception e) {
            // Redis同步失败不影响主流程
            System.out.println("Redis余额同步异常: " + e.getMessage());
        }
    }

    private void insertRecord(Long userId, String type, double amount, int direction,
                              double balanceAfter, String orderCode, String remark) {
        BalanceRecord record = new BalanceRecord();
        record.setUserId(userId);
        record.setType(type);
        record.setAmount(amount);
        record.setDirection(direction);
        record.setBalanceAfter(balanceAfter);
        record.setOrderCode(orderCode);
        record.setRemark(remark);
        record.setCreateTime(new Date());
        balanceRecordMapper.insert(record);
    }
}
