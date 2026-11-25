package com.ruoyi.config.mapper;

import java.util.List;
import com.ruoyi.config.domain.TaskStatus;

/**
 * 任务状态Mapper接口
 * 
 * @author atzxc
 * @date 2024-04-20
 */
public interface TaskStatusMapper 
{
    /**
     * 查询任务状态
     * 
     * @param statusId 任务状态主键
     * @return 任务状态
     */
    public TaskStatus selectTaskStatusByStatusId(Long statusId);

    /**
     * 查询任务状态列表
     * 
     * @param taskStatus 任务状态
     * @return 任务状态集合
     */
    public List<TaskStatus> selectTaskStatusList(TaskStatus taskStatus);

    /**
     * 新增任务状态
     * 
     * @param taskStatus 任务状态
     * @return 结果
     */
    public int insertTaskStatus(TaskStatus taskStatus);

    /**
     * 修改任务状态
     * 
     * @param taskStatus 任务状态
     * @return 结果
     */
    public int updateTaskStatus(TaskStatus taskStatus);

    /**
     * 删除任务状态
     * 
     * @param statusId 任务状态主键
     * @return 结果
     */
    public int deleteTaskStatusByStatusId(Long statusId);

    /**
     * 批量删除任务状态
     * 
     * @param statusIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteTaskStatusByStatusIds(Long[] statusIds);
}
