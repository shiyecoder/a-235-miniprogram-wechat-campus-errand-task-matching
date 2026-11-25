package cn.atzxc.qy.service;

import cn.atzxc.qy.domain.User;

public interface UserService {
    User redisGetUserInfo(String subject);
    User redisSetUserInfo(String subject,User user) throws Exception;

    User updateCollegeById(String token,String collegeName) throws Exception;

    int updateUserInfo(User user);



//    User getUserInfoAll(String user_id);
}
