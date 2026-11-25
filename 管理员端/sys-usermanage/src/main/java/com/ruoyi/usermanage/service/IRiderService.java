package com.ruoyi.usermanage.service;

import java.util.List;
import com.ruoyi.usermanage.domain.Rider;

/**
 * 骑手信息Service接口
 * 
 * @author atzxc
 * @date 2024-04-13
 */
public interface IRiderService 
{

    /**
     * 填充用户认证状态
     * 判断用户状态
     * @param userId 用户ID
     * @return
     */
    public Rider selectRiderByUserId(Long userId);


    /**
     * 查询骑手信息
     * 
     * @param riderId 骑手信息主键
     * @return 骑手信息
     */
    public Rider selectRiderByRiderId(Long riderId);

    /**
     * 查询骑手信息列表
     * 
     * @param rider 骑手信息
     * @return 骑手信息集合
     */
    public List<Rider> selectRiderList(Rider rider);

    /**
     * 新增骑手信息
     * 
     * @param rider 骑手信息
     * @return 结果
     */
    public int insertRider(Rider rider);

    /**
     * 修改骑手信息
     * 
     * @param rider 骑手信息
     * @return 结果
     */
    public int updateRider(Rider rider);

    /**
     * 批量删除骑手信息
     * 
     * @param riderIds 需要删除的骑手信息主键集合
     * @return 结果
     */
    public int deleteRiderByRiderIds(Long[] riderIds);

    /**
     * 删除骑手信息信息
     * 
     * @param riderId 骑手信息主键
     * @return 结果
     */
    public int deleteRiderByRiderId(Long riderId);
}
