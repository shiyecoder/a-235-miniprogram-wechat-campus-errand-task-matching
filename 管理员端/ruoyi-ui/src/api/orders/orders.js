import request from '@/utils/request'

// 查询订单功能列表
export function listOrders(query,id) {
  return request({
    url: '/orders/orders/list',
    method: 'get',
    params: {
      ...query,
      id: id
    }
  })
}

// 查询订单功能详细
export function getOrders(orderId) {
  return request({
    url: '/orders/orders/' + orderId,
    method: 'get'
  })
}

// 新增订单功能
export function addOrders(data) {
  return request({
    url: '/orders/orders',
    method: 'post',
    data: data
  })
}

// 修改订单功能
export function updateOrders(data) {
  return request({
    url: '/orders/orders',
    method: 'put',
    data: data
  })
}

// 删除订单功能
export function delOrders(orderId) {
  return request({
    url: '/orders/orders/' + orderId,
    method: 'delete'
  })
}
