package com.ruoyi.usermanage.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.usermanage.mapper.UserMapper;
import com.ruoyi.usermanage.domain.User;
import com.ruoyi.usermanage.service.IUserService;

/**
 * 学生用户管理Service业务层处理
 * 
 * @author cyp
 * @date 2024-04-13
 */
@Service
public class UserServiceImpl implements IUserService 
{
    @Autowired
    private UserMapper userMapper;

    /**
     * 查询学生用户管理
     * 
     * @param userId 学生用户管理主键
     * @return 学生用户管理
     */
    @Override
    public User selectUserByUserId(Long userId)
    {
        return userMapper.selectUserByUserId(userId);
    }

    /**
     * 查询学生用户管理列表
     * 
     * @param user 学生用户管理
     * @return 学生用户管理
     */
    @Override
    public List<User> selectUserList(User user)
    {
        System.out.println("获取到的user为："+user.toString());
        return userMapper.selectUserList(user);
    }

    /**
     * 新增学生用户管理
     * 
     * @param user 学生用户管理
     * @return 结果
     */
    @Override
    public int insertUser(User user)
    {
        return userMapper.insertUser(user);
    }

    /**
     * 修改学生用户管理
     * 
     * @param user 学生用户管理
     * @return 结果
     */
    @Override
    public int updateUser(User user)
    {
        return userMapper.updateUser(user);
    }

    /**
     * 批量删除学生用户管理
     * 
     * @param userIds 需要删除的学生用户管理主键
     * @return 结果
     */
    @Override
    public int deleteUserByUserIds(Long[] userIds)
    {
        return userMapper.deleteUserByUserIds(userIds);
    }

    /**
     * 删除学生用户管理信息
     * 
     * @param userId 学生用户管理主键
     * @return 结果
     */
    @Override
    public int deleteUserByUserId(Long userId)
    {
        return userMapper.deleteUserByUserId(userId);
    }
}
