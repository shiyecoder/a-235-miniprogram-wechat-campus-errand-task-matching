package com.ruoyi.university.service;

import java.util.List;
import com.ruoyi.university.domain.University;

/**
 * 高校管理Service接口
 * 
 * @author atzxc
 * @date 2024-04-14
 */
public interface IUniversityService 
{
    /**
     * 查询高校管理
     * 
     * @param universityId 高校管理主键
     * @return 高校管理
     */
    public University selectUniversityByUniversityId(Long universityId);

    /**
     * 查询高校管理列表
     * 
     * @param university 高校管理
     * @return 高校管理集合
     */
    public List<University> selectUniversityList(University university);

    /**
     * 新增高校管理
     * 
     * @param university 高校管理
     * @return 结果
     */
    public int insertUniversity(University university);

    /**
     * 修改高校管理
     * 
     * @param university 高校管理
     * @return 结果
     */
    public int updateUniversity(University university);

    /**
     * 批量删除高校管理
     * 
     * @param universityIds 需要删除的高校管理主键集合
     * @return 结果
     */
    public int deleteUniversityByUniversityIds(Long[] universityIds);

    /**
     * 删除高校管理信息
     * 
     * @param universityId 高校管理主键
     * @return 结果
     */
    public int deleteUniversityByUniversityId(Long universityId);

    /**
     * 通过学校名称查询出指定的学校ID
     *
     * @param universityName 高校名称
     * @return 返回指定高校的ID
     */
    public Long selectUniversityIdByName(String universityName);

}
