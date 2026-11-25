package cn.atzxc.qy.controller;

import cn.atzxc.qy.domain.ResponseResult;
import cn.atzxc.qy.domain.User;
import cn.atzxc.qy.mapper.UserMapper;
import cn.atzxc.qy.utils.JwtUtil;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import io.jsonwebtoken.Claims;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/user/payPassword")
public class PayPasswordController {

    @Autowired
    private UserMapper userMapper;
    @Autowired
    private PasswordEncoder passwordEncoder;

    /** 查询是否已设置支付密码 */
    @GetMapping("/status")
    public ResponseResult getStatus(@RequestHeader("token") String token) throws Exception {
        Long userId = parseUserId(token);
        User user = userMapper.selectById(userId);
        boolean isSet = user.getPayPasswordSet() != null && user.getPayPasswordSet() == 1;
        return new ResponseResult(200, "查询成功", isSet);
    }

    /** 首次设置支付密码 */
    @PostMapping("/set")
    public ResponseResult setPassword(@RequestHeader("token") String token,
                                      @RequestBody Map<String, String> body) throws Exception {
        Long userId = parseUserId(token);
        String password = body.get("password");
        if (password == null || password.length() != 6) {
            return new ResponseResult(400, "支付密码必须为6位数字");
        }

        User user = userMapper.selectById(userId);
        if (user.getPayPasswordSet() != null && user.getPayPasswordSet() == 1) {
            return new ResponseResult(400, "支付密码已设置，请使用修改功能");
        }

        String encoded = passwordEncoder.encode(password);
        UpdateWrapper<User> uw = new UpdateWrapper<>();
        uw.eq("user_id", userId);
        uw.set("pay_password", encoded);
        uw.set("pay_password_set", 1);
        userMapper.update(null, uw);

        return new ResponseResult(200, "支付密码设置成功");
    }

    /** 修改支付密码 */
    @PostMapping("/update")
    public ResponseResult updatePassword(@RequestHeader("token") String token,
                                         @RequestBody Map<String, String> body) throws Exception {
        Long userId = parseUserId(token);
        String oldPassword = body.get("oldPassword");
        String newPassword = body.get("newPassword");

        if (newPassword == null || newPassword.length() != 6) {
            return new ResponseResult(400, "新支付密码必须为6位数字");
        }

        User user = userMapper.selectById(userId);
        if (user.getPayPasswordSet() == null || user.getPayPasswordSet() != 1) {
            return new ResponseResult(400, "尚未设置支付密码");
        }

        if (!passwordEncoder.matches(oldPassword, user.getPayPassword())) {
            return new ResponseResult(401, "原支付密码错误");
        }

        String encoded = passwordEncoder.encode(newPassword);
        UpdateWrapper<User> uw = new UpdateWrapper<>();
        uw.eq("user_id", userId);
        uw.set("pay_password", encoded);
        userMapper.update(null, uw);

        return new ResponseResult(200, "支付密码修改成功");
    }

    /** 校验支付密码 */
    @PostMapping("/verify")
    public ResponseResult verify(@RequestHeader("token") String token,
                                 @RequestBody Map<String, String> body) throws Exception {
        Long userId = parseUserId(token);
        String password = body.get("password");

        User user = userMapper.selectById(userId);
        if (user.getPayPasswordSet() == null || user.getPayPasswordSet() != 1) {
            return new ResponseResult(402, "尚未设置支付密码");
        }

        if (!passwordEncoder.matches(password, user.getPayPassword())) {
            return new ResponseResult(401, "支付密码错误");
        }

        return new ResponseResult(200, "校验通过");
    }

    private Long parseUserId(String token) throws Exception {
        Claims claims = JwtUtil.parseJWT(token);
        return Long.parseLong(claims.getSubject());
    }
}
