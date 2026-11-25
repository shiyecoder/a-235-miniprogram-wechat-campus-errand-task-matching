package com.ruoyi.university.mapper;

import java.util.List;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.university.domain.University;

/**
 * 高校管理Mapper接口
 * 
 * @author atzxc
 * @date 2024-04-14
 */
public interface UniversityMapper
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
     * 删除高校管理
     * 
     * @param universityId 高校管理主键
     * @return 结果
     */
    public int deleteUniversityByUniversityId(Long universityId);

    /**
     * 批量删除高校管理
     * 
     * @param universityIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteUniversityByUniversityIds(Long[] universityIds);

    /**
     * 根据学校名查询出学校ID
     *
     * @param universityName
     * @return
     */
    public Long selectUniversityIdByName(String universityName);


}
