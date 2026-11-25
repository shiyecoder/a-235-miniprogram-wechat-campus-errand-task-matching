import request from '@/utils/request'

// 查询高校管理列表
export function listUniversity(query) {
  return request({
    url: '/university/university/list',
    method: 'get',
    params: query
  })
}

// 查询高校管理详细
export function getUniversity(universityId) {
  return request({
    url: '/university/university/' + universityId,
    method: 'get'
  })
}

// 新增高校管理
export function addUniversity(data) {
  return request({
    url: '/university/university',
    method: 'post',
    data: data
  })
}

// 修改高校管理
export function updateUniversity(data) {
  return request({
    url: '/university/university',
    method: 'put',
    data: data
  })
}

// 删除高校管理
export function delUniversity(universityId) {
  return request({
    url: '/university/university/' + universityId,
    method: 'delete'
  })
}
