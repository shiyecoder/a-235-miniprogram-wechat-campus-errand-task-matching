import request from '@/utils/request'

// 查询轮播图管理列表
export function listAdvertisement(query) {
  return request({
    url: '/loop/advertisement/list',
    method: 'get',
    params: query
  })
}

// 查询轮播图管理详细
export function getAdvertisement(id) {
  return request({
    url: '/loop/advertisement/' + id,
    method: 'get'
  })
}

// 新增轮播图管理
export function addAdvertisement(data) {
  return request({
    url: '/loop/advertisement',
    method: 'post',
    data: data
  })
}

// 修改轮播图管理
export function updateAdvertisement(data) {
  return request({
    url: '/loop/advertisement',
    method: 'put',
    data: data
  })
}

// 删除轮播图管理
export function delAdvertisement(id) {
  return request({
    url: '/loop/advertisement/' + id,
    method: 'delete'
  })
}
