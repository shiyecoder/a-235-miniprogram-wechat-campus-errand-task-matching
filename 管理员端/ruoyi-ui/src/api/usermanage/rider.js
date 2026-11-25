import request from '@/utils/request'

// 查询骑手信息列表
export function listRider(query) {
  return request({
    url: '/usermanage/rider/list',
    method: 'get',
    params: query
  })
}

// 查询骑手信息详细
export function getRider(riderId) {
  return request({
    url: '/usermanage/rider/' + riderId,
    method: 'get'
  })
}

// 新增骑手信息
export function addRider(data) {
  return request({
    url: '/usermanage/rider',
    method: 'post',
    data: data
  })
}

// 修改骑手信息
export function updateRider(data) {
  return request({
    url: '/usermanage/rider',
    method: 'put',
    data: data
  })
}

// 删除骑手信息
export function delRider(riderId) {
  return request({
    url: '/usermanage/rider/' + riderId,
    method: 'delete'
  })
}
