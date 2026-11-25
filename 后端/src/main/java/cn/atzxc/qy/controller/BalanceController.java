package cn.atzxc.qy.controller;

import cn.atzxc.qy.domain.BalanceRecord;
import cn.atzxc.qy.domain.ResponseResult;
import cn.atzxc.qy.domain.User;
import cn.atzxc.qy.mapper.UserMapper;
import cn.atzxc.qy.service.BalanceService;
import cn.atzxc.qy.utils.JwtUtil;
import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/user/balance")
public class BalanceController {

    @Autowired
    private BalanceService balanceService;
    @Autowired
    private UserMapper userMapper;
    @Autowired
    private PasswordEncoder passwordEncoder;

    /** 充值 */
    @PostMapping("/recharge")
    public ResponseResult recharge(@RequestHeader("token") String token,
                                   @RequestBody Map<String, String> body) throws Exception {
        Long userId = parseUserId(token);
        double amount = Double.parseDouble(body.get("amount"));
        String payPassword = body.get("payPassword");

        if (amount <= 0) {
            return new ResponseResult(400, "充值金额必须大于0");
        }

        // 校验支付密码
        ResponseResult verifyResult = verifyPayPassword(userId, payPassword);
        if (verifyResult != null) return verifyResult;

        double balanceAfter = balanceService.recharge(userId, amount);
        return new ResponseResult(200, "充值成功", balanceAfter);
    }

    /** 提现 */
    @PostMapping("/withdraw")
    public ResponseResult withdraw(@RequestHeader("token") String token,
                                   @RequestBody Map<String, String> body) throws Exception {
        Long userId = parseUserId(token);
        double amount = Double.parseDouble(body.get("amount"));
        String payPassword = body.get("payPassword");

        if (amount <= 0) {
            return new ResponseResult(400, "提现金额必须大于0");
        }

        ResponseResult verifyResult = verifyPayPassword(userId, payPassword);
        if (verifyResult != null) return verifyResult;

        double result = balanceService.withdraw(userId, amount);
        if (result < 0) {
            return new ResponseResult(400, "余额不足");
        }
        return new ResponseResult(200, "提现成功", result);
    }

    /** 查询余额 */
    @GetMapping("/info")
    public ResponseResult getBalance(@RequestHeader("token") String token) throws Exception {
        Long userId = parseUserId(token);
        double balance = balanceService.getBalance(userId);
        return new ResponseResult(200, "查询成功", balance);
    }

    /** 查询余额流水 */
    @GetMapping("/records")
    public ResponseResult getRecords(@RequestHeader("token") String token) throws Exception {
        Long userId = parseUserId(token);
        List<BalanceRecord> records = balanceService.getRecords(userId);
        return new ResponseResult(200, "查询成功", records);
    }

    private ResponseResult verifyPayPassword(Long userId, String payPassword) {
        User user = userMapper.selectById(userId);
        if (user.getPayPasswordSet() == null || user.getPayPasswordSet() != 1) {
            return new ResponseResult(402, "请先设置支付密码");
        }
        if (payPassword == null || !passwordEncoder.matches(payPassword, user.getPayPassword())) {
            return new ResponseResult(401, "支付密码错误");
        }
        return null;
    }

    private Long parseUserId(String token) throws Exception {
        Claims claims = JwtUtil.parseJWT(token);
        return Long.parseLong(claims.getSubject());
    }
}
