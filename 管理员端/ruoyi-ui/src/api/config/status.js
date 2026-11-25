import request from '@/utils/request'

// 查询任务状态列表
export function listStatus(query) {
  return request({
    url: '/config/status/list',
    method: 'get',
    params: query
  })
}

// 查询任务状态详细
export function getStatus(statusId) {
  return request({
    url: '/config/status/' + statusId,
    method: 'get'
  })
}

// 新增任务状态
export function addStatus(data) {
  return request({
    url: '/config/status',
    method: 'post',
    data: data
  })
}

// 修改任务状态
export function updateStatus(data) {
  return request({
    url: '/config/status',
    method: 'put',
    data: data
  })
}

// 删除任务状态
export function delStatus(statusId) {
  return request({
    url: '/config/status/' + statusId,
    method: 'delete'
  })
}
