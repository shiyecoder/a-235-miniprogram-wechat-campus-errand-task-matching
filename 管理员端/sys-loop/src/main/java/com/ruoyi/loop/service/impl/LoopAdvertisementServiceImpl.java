package com.ruoyi.loop.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.loop.mapper.LoopAdvertisementMapper;
import com.ruoyi.loop.domain.LoopAdvertisement;
import com.ruoyi.loop.service.ILoopAdvertisementService;

/**
 * 轮播图管理Service业务层处理
 * 
 * @author atzcx
 * @date 2024-04-15
 */
@Service
public class LoopAdvertisementServiceImpl implements ILoopAdvertisementService 
{
    @Autowired
    private LoopAdvertisementMapper loopAdvertisementMapper;

    /**
     * 查询轮播图管理
     * 
     * @param id 轮播图管理主键
     * @return 轮播图管理
     */
    @Override
    public LoopAdvertisement selectLoopAdvertisementById(Integer id)
    {
        return loopAdvertisementMapper.selectLoopAdvertisementById(id);
    }

    /**
     * 查询轮播图管理列表
     * 
     * @param loopAdvertisement 轮播图管理
     * @return 轮播图管理
     */
    @Override
    public List<LoopAdvertisement> selectLoopAdvertisementList(LoopAdvertisement loopAdvertisement)
    {
        return loopAdvertisementMapper.selectLoopAdvertisementList(loopAdvertisement);
    }

    /**
     * 新增轮播图管理
     * 
     * @param loopAdvertisement 轮播图管理
     * @return 结果
     */
    @Override
    public int insertLoopAdvertisement(LoopAdvertisement loopAdvertisement)
    {
        return loopAdvertisementMapper.insertLoopAdvertisement(loopAdvertisement);
    }

    /**
     * 修改轮播图管理
     * 
     * @param loopAdvertisement 轮播图管理
     * @return 结果
     */
    @Override
    public int updateLoopAdvertisement(LoopAdvertisement loopAdvertisement)
    {
        return loopAdvertisementMapper.updateLoopAdvertisement(loopAdvertisement);
    }

    /**
     * 批量删除轮播图管理
     * 
     * @param ids 需要删除的轮播图管理主键
     * @return 结果
     */
    @Override
    public int deleteLoopAdvertisementByIds(Integer[] ids)
    {
        return loopAdvertisementMapper.deleteLoopAdvertisementByIds(ids);
    }

    /**
     * 删除轮播图管理信息
     * 
     * @param id 轮播图管理主键
     * @return 结果
     */
    @Override
    public int deleteLoopAdvertisementById(Integer id)
    {
        return loopAdvertisementMapper.deleteLoopAdvertisementById(id);
    }
}
