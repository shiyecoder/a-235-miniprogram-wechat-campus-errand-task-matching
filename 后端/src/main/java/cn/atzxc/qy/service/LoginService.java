package cn.atzxc.qy.service;

import cn.atzxc.qy.domain.ResponseResult;
import cn.atzxc.qy.domain.User;


public interface LoginService {
    ResponseResult login(User user);

    ResponseResult logout();

    ResponseResult weixinLogin(String code);
}
