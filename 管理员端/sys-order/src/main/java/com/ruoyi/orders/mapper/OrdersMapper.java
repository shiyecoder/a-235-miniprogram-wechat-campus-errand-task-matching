package com.ruoyi.orders.mapper;

import java.util.List;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.ruoyi.orders.domain.Orders;
import com.ruoyi.orders.domain.vo.OrderVo;
import org.springframework.core.annotation.Order;

/**
 * 订单功能Mapper接口
 * 
 * @author atzxc
 * @date 2024-05-02
 */
public interface OrdersMapper extends BaseMapper<Orders>
{
    /**
     * 查询订单功能
     * 
     * @param orderId 订单功能主键
     * @return 订单功能
     */
    public Orders selectOrdersByOrderId(Long orderId);

    /**
     * 查询订单功能列表
     * 
     * @param orders 订单功能
     * @return 订单功能集合
     */
    public List<Orders> selectOrdersList(Orders orders);

    /**
     * 新增订单功能
     * 
     * @param orders 订单功能
     * @return 结果
     */
    public int insertOrders(Orders orders);

    /**
     * 修改订单功能
     * 
     * @param orders 订单功能
     * @return 结果
     */
    public int updateOrders(Orders orders);

    /**
     * 删除订单功能
     * 
     * @param orderId 订单功能主键
     * @return 结果
     */
    public int deleteOrdersByOrderId(Long orderId);

    /**
     * 批量删除订单功能
     * 
     * @param orderIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteOrdersByOrderIds(Long[] orderIds);

    List<OrderVo> selectOrderInfoByCategoryId(Orders orders);

}
