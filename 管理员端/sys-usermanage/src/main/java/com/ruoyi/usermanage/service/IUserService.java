package com.ruoyi.usermanage.service;

import java.util.List;
import com.ruoyi.usermanage.domain.User;

/**
 * 学生用户管理Service接口
 * 
 * @author cyp
 * @date 2024-04-13
 */
public interface IUserService 
{
    /**
     * 查询学生用户管理
     * 
     * @param userId 学生用户管理主键
     * @return 学生用户管理
     */
    public User selectUserByUserId(Long userId);

    /**
     * 查询学生用户管理列表
     * 
     * @param user 学生用户管理
     * @return 学生用户管理集合
     */
    public List<User> selectUserList(User user);

    /**
     * 新增学生用户管理
     * 
     * @param user 学生用户管理
     * @return 结果
     */
    public int insertUser(User user);

    /**
     * 修改学生用户管理
     * 
     * @param user 学生用户管理
     * @return 结果
     */
    public int updateUser(User user);

    /**
     * 批量删除学生用户管理
     * 
     * @param userIds 需要删除的学生用户管理主键集合
     * @return 结果
     */
    public int deleteUserByUserIds(Long[] userIds);

    /**
     * 删除学生用户管理信息
     * 
     * @param userId 学生用户管理主键
     * @return 结果
     */
    public int deleteUserByUserId(Long userId);
}
