package com.ruoyi.loop.service;

import java.util.List;
import com.ruoyi.loop.domain.LoopAdvertisement;

/**
 * 轮播图管理Service接口
 * 
 * @author atzcx
 * @date 2024-04-15
 */
public interface ILoopAdvertisementService 
{
    /**
     * 查询轮播图管理
     * 
     * @param id 轮播图管理主键
     * @return 轮播图管理
     */
    public LoopAdvertisement selectLoopAdvertisementById(Integer id);

    /**
     * 查询轮播图管理列表
     * 
     * @param loopAdvertisement 轮播图管理
     * @return 轮播图管理集合
     */
    public List<LoopAdvertisement> selectLoopAdvertisementList(LoopAdvertisement loopAdvertisement);

    /**
     * 新增轮播图管理
     * 
     * @param loopAdvertisement 轮播图管理
     * @return 结果
     */
    public int insertLoopAdvertisement(LoopAdvertisement loopAdvertisement);

    /**
     * 修改轮播图管理
     * 
     * @param loopAdvertisement 轮播图管理
     * @return 结果
     */
    public int updateLoopAdvertisement(LoopAdvertisement loopAdvertisement);

    /**
     * 批量删除轮播图管理
     * 
     * @param ids 需要删除的轮播图管理主键集合
     * @return 结果
     */
    public int deleteLoopAdvertisementByIds(Integer[] ids);

    /**
     * 删除轮播图管理信息
     * 
     * @param id 轮播图管理主键
     * @return 结果
     */
    public int deleteLoopAdvertisementById(Integer id);
}
