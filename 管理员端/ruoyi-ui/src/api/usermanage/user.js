import request from '@/utils/request'

// 查询学生用户管理列表
export function listUser(query) {
  return request({
    url: '/usermanage/user/list',
    method: 'get',
    params: query
  })
}

// 查询学生用户管理详细
export function getUser(userId) {
  return request({
    url: '/usermanage/user/' + userId,
    method: 'get'
  })
}

// 新增学生用户管理
export function addUser(data) {
  return request({
    url: '/usermanage/user',
    method: 'post',
    data: data
  })
}

// 修改学生用户管理
export function updateUser(data) {
  return request({
    url: '/usermanage/user',
    method: 'put',
    data: data
  })
}

// 删除学生用户管理
export function delUser(userId) {
  return request({
    url: '/usermanage/user/' + userId,
    method: 'delete'
  })
}
