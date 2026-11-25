package com.ruoyi.task.service.impl;

import java.util.List;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ruoyi.task.mapper.TaskMapper;
import com.ruoyi.task.domain.Task;
import com.ruoyi.task.service.ITaskService;

/**
 * 任务管理Service业务层处理
 * 
 * @author atzxc
 * @date 2024-04-25
 */
@Service
public class TaskServiceImpl implements ITaskService 
{
    @Autowired
    private TaskMapper taskMapper;

    /**
     * 查询任务管理
     * 
     * @param taskId 任务管理主键
     * @return 任务管理
     */
    @Override
    public Task selectTaskByTaskId(Long taskId)
    {
        return taskMapper.selectTaskByTaskId(taskId);
    }
    //通过分类ID查询
    @Override
    public List<Task> selectTaskByCategoryId(Task task,String id)
    {

        Long categoryId = Long.parseLong(id);
        task.setTaskCategoryId(categoryId);
        List<Task> tasks = taskMapper.selectTaskList(task);
        for (Task task1 : tasks) {
            System.out.println("task1:"+task1);
        }
        return tasks;
    }
    /**
     * 查询任务管理列表
     * 
     * @param task 任务管理
     * @return 任务管理
     */
    @Override
    public List<Task> selectTaskList(Task task)
    {
        return taskMapper.selectTaskList(task);
    }

    /**
     * 新增任务管理
     * 
     * @param task 任务管理
     * @return 结果
     */
    @Override
    public int insertTask(Task task)
    {
        return taskMapper.insertTask(task);
    }

    /**
     * 修改任务管理
     * 
     * @param task 任务管理
     * @return 结果
     */
    @Override
    public int updateTask(Task task)
    {
        return taskMapper.updateTask(task);
    }

    /**
     * 批量删除任务管理
     * 
     * @param taskIds 需要删除的任务管理主键
     * @return 结果
     */
    @Override
    public int deleteTaskByTaskIds(Long[] taskIds)
    {
        return taskMapper.deleteTaskByTaskIds(taskIds);
    }

    /**
     * 删除任务管理信息
     * 
     * @param taskId 任务管理主键
     * @return 结果
     */
    @Override
    public int deleteTaskByTaskId(Long taskId)
    {
        return taskMapper.deleteTaskByTaskId(taskId);
    }
}
