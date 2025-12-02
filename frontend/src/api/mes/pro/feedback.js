import request from '@/utils/request'

// 查询生产报工记录列表
export function listFeedback(query) {
  return request({
    url: '/mes/pro/profeedback/list',
    method: 'get',
    params: query
  })
}

// 查询生产报工记录详细
export function getFeedback(recordId) {
  return request({
    url: '/mes/pro/profeedback/' + recordId,
    method: 'get'
  })
}

// 新增生产报工记录
export function addFeedback(data) {
  return request({
    url: '/mes/pro/profeedback',
    method: 'post',
    data: data
  })
}

// 修改生产报工记录
export function updateFeedback(data) {
  return request({
    url: '/mes/pro/profeedback',
    method: 'put',
    data: data
  })
}

// 删除生产报工记录
export function delFeedback(recordId) {
  return request({
    url: '/mes/pro/profeedback/' + recordId,
    method: 'delete'
  })
}

// 执行生产报工（对应后端的confirm接口）
export function execute(recordId){
  return request({
    url: '/mes/pro/profeedback/confirm/' + recordId,
    method: 'put'
  })
}
