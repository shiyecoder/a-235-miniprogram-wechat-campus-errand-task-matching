import request from '@/utils/request'

// 查询校区列表
export function listCampus(query) {
  return request({
    url: '/university/campus/list',
    method: 'get',
    params: query
  })
}

// 查询校区详细
export function getCampus(campusId) {
  return request({
    url: '/university/campus/' + campusId,
    method: 'get'
  })
}

// 新增校区
export function addCampus(data) {
  return request({
    url: '/university/campus',
    method: 'post',
    data: data
  })
}

// 修改校区
export function updateCampus(data) {
  return request({
    url: '/university/campus',
    method: 'put',
    data: data
  })
}

// 删除校区
export function delCampus(campusId) {
  return request({
    url: '/university/campus/' + campusId,
    method: 'delete'
  })
}
