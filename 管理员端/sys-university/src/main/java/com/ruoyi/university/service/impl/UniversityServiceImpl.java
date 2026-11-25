package com.ruoyi.university.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.university.mapper.UniversityMapper;
import com.ruoyi.university.domain.University;
import com.ruoyi.university.service.IUniversityService;

/**
 * 高校管理Service业务层处理
 * 
 * @author atzxc
 * @date 2024-04-14
 */
@Service
public class UniversityServiceImpl implements IUniversityService 
{
    @Autowired
    private UniversityMapper universityMapper;

    /**
     * 查询高校管理
     * 
     * @param universityId 高校管理主键
     * @return 高校管理
     */
    @Override
    public University selectUniversityByUniversityId(Long universityId)
    {
        return universityMapper.selectUniversityByUniversityId(universityId);
    }

    /**
     * 查询高校管理列表
     * 
     * @param university 高校管理
     * @return 高校管理
     */
    @Override
    public List<University> selectUniversityList(University university)
    {
        return universityMapper.selectUniversityList(university);
    }

    /**
     * 新增高校管理
     * 
     * @param university 高校管理
     * @return 结果
     */
    @Override
    public int insertUniversity(University university)
    {
        return universityMapper.insertUniversity(university);
    }

    /**
     * 修改高校管理
     * 
     * @param university 高校管理
     * @return 结果
     */
    @Override
    public int updateUniversity(University university)
    {
        return universityMapper.updateUniversity(university);
    }

    /**
     * 批量删除高校管理
     * 
     * @param universityIds 需要删除的高校管理主键
     * @return 结果
     */
    @Override
    public int deleteUniversityByUniversityIds(Long[] universityIds)
    {
        return universityMapper.deleteUniversityByUniversityIds(universityIds);
    }

    /**
     * 删除高校管理信息
     * 
     * @param universityId 高校管理主键
     * @return 结果
     */
    @Override
    public int deleteUniversityByUniversityId(Long universityId)
    {
        return universityMapper.deleteUniversityByUniversityId(universityId);
    }


    /**
     * 根据高校名称查询出指定学校的ID
     *
     * @param universityName 高校名称
     * @return
     */
    @Override
    public Long selectUniversityIdByName(String universityName) {
        Long result = universityMapper.selectUniversityIdByName(universityName);
        return result;
    }
}
