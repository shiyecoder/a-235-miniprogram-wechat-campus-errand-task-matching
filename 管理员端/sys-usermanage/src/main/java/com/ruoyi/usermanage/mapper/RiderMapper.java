package com.ruoyi.usermanage.mapper;

import java.util.List;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.usermanage.domain.Rider;

/**
 * 骑手信息Mapper接口
 * 
 * @author atzxc
 * @date 2024-04-13
 */
public interface RiderMapper extends BaseMapper<Rider>
{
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
     * 删除骑手信息
     * 
     * @param riderId 骑手信息主键
     * @return 结果
     */
    public int deleteRiderByRiderId(Long riderId);

    /**
     * 批量删除骑手信息
     * 
     * @param riderIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteRiderByRiderIds(Long[] riderIds);
}
