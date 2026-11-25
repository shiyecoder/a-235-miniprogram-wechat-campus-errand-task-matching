package cn.atzxc.qy.service;

import cn.atzxc.qy.domain.Task;
import cn.atzxc.qy.domain.vo.TaskVo;

import java.util.List;

public interface TaskService {

    List<TaskVo> getTaskList(String token, Long categoryId) throws Exception;

    //插入一个条数据
    String addTask(String token,Task task) throws Exception;


    List<TaskVo> getMyTaskList(String token) throws Exception;



    TaskVo getTaskById(String token, String taskCode) throws Exception;

    int upTaskPayStatus(String token, String taskCode);

    int upTaskPayStatusCancel(String token, String taskCode);
}
