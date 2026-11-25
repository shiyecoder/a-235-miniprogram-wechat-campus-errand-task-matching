package cn.atzxc.qy.controller;

import cn.atzxc.qy.domain.ResponseResult;
import cn.atzxc.qy.domain.User;
import cn.atzxc.qy.mapper.UserMapper;
import cn.atzxc.qy.service.LoginService;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.sql.Timestamp;
import java.util.Date;

@RestController
@RequestMapping("/user")
public class LoginController {

    @Autowired
    private LoginService loginService;

    @Autowired
    private UserMapper userMapper;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @GetMapping("/weixinLogin")
    public ResponseResult weixinLogin(@RequestParam("code") String code) {
        return loginService.weixinLogin(code);
    }

    @PostMapping("/login")
    public ResponseResult login(@RequestBody User user) {
        return loginService.login(user);
    }

    @PostMapping("/register")
    public ResponseResult register(@RequestBody User user) {
        if (user.getPhoneNumber() == 0) {
            return new ResponseResult(400, "手机号不能为空");
        }
        String pwd = user.getPassword();
        if (pwd == null || pwd.length() < 5 || pwd.length() > 16) {
            return new ResponseResult(400, "密码长度必须为5~16位");
        }

        LambdaQueryWrapper<User> qw = new LambdaQueryWrapper<>();
        qw.eq(User::getPhoneNumber, user.getPhoneNumber());
        Long count = userMapper.selectCount(qw);
        if (count != null && count > 0) {
            return new ResponseResult(409, "该手机号已注册");
        }

        User newUser = new User();
        newUser.setPhoneNumber(user.getPhoneNumber());
        newUser.setPassword(passwordEncoder.encode(pwd));
        newUser.setUsername("用户" + String.valueOf(user.getPhoneNumber()).substring(7));
        newUser.setAvatarImage("https://b0.bdstatic.com/0df6c8c7f109aa7b67e7cb15e6f8d025.jpg@h_1280");
        newUser.setBalance(0);
        newUser.setRegistrationTime(new Timestamp(new Date().getTime()));
        int result = userMapper.insert(newUser);
        if (result > 0) {
            return new ResponseResult(200, "注册成功");
        }
        return new ResponseResult(500, "注册失败，请稍后重试");
    }

    @RequestMapping("/user/logout")
    public ResponseResult logout(){
        return loginService.logout();
    }
}
