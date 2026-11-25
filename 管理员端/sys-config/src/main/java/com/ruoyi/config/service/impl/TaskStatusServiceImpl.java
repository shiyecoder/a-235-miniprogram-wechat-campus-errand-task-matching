package com.ruoyi.config.service.impl;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.config.mapper.TaskStatusMapper;
import com.ruoyi.config.domain.TaskStatus;
import com.ruoyi.config.service.ITaskStatusService;

/**
 * 任务状态Service业务层处理
 * 
 * @author atzxc
 * @date 2024-04-20
 */
@Service
public class TaskStatusServiceImpl implements ITaskStatusService 
{
    @Autowired
    private TaskStatusMapper taskStatusMapper;

    /**
     * 查询任务状态
     * 
     * @param statusId 任务状态主键
     * @return 任务状态
     */
    @Override
    public TaskStatus selectTaskStatusByStatusId(Long statusId)
    {
        return taskStatusMapper.selectTaskStatusByStatusId(statusId);
    }

    /**
     * 查询任务状态列表
     * 
     * @param taskStatus 任务状态
     * @return 任务状态
     */
    @Override
    public List<TaskStatus> selectTaskStatusList(TaskStatus taskStatus)
    {
        return taskStatusMapper.selectTaskStatusList(taskStatus);
    }

    /**
     * 新增任务状态
     * 
     * @param taskStatus 任务状态
     * @return 结果
     */
    @Override
    public int insertTaskStatus(TaskStatus taskStatus)
    {
        return taskStatusMapper.insertTaskStatus(taskStatus);
    }

    /**
     * 修改任务状态
     * 
     * @param taskStatus 任务状态
     * @return 结果
     */
    @Override
    public int updateTaskStatus(TaskStatus taskStatus)
    {
        return taskStatusMapper.updateTaskStatus(taskStatus);
    }

    /**
     * 批量删除任务状态
     * 
     * @param statusIds 需要删除的任务状态主键
     * @return 结果
     */
    @Override
    public int deleteTaskStatusByStatusIds(Long[] statusIds)
    {
        return taskStatusMapper.deleteTaskStatusByStatusIds(statusIds);
    }

    /**
     * 删除任务状态信息
     * 
     * @param statusId 任务状态主键
     * @return 结果
     */
    @Override
    public int deleteTaskStatusByStatusId(Long statusId)
    {
        return taskStatusMapper.deleteTaskStatusByStatusId(statusId);
    }
}
