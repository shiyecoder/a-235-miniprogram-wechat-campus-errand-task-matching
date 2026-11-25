package com.ruoyi.orders.service;

import java.util.List;
import com.ruoyi.orders.domain.Orders;
import com.ruoyi.orders.domain.vo.OrderVo;

/**
 * 订单功能Service接口
 * 
 * @author atzxc
 * @date 2024-05-02
 */
public interface IOrdersService 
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

    public List<OrderVo> selectOrderInfoByCategoryId(Orders orders, String categoryId);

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
     * 批量删除订单功能
     * 
     * @param orderIds 需要删除的订单功能主键集合
     * @return 结果
     */
    public int deleteOrdersByOrderIds(Long[] orderIds);

    /**
     * 删除订单功能信息
     * 
     * @param orderId 订单功能主键
     * @return 结果
     */
    public int deleteOrdersByOrderId(Long orderId);
}
