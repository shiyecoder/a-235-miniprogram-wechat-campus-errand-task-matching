package com.ruoyi.web.controller.config;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ruoyi.common.annotation.Log;
import com.ruoyi.common.core.controller.BaseController;
import com.ruoyi.common.core.domain.AjaxResult;
import com.ruoyi.common.enums.BusinessType;
import com.ruoyi.config.domain.TaskStatus;
import com.ruoyi.config.service.ITaskStatusService;
import com.ruoyi.common.utils.poi.ExcelUtil;
import com.ruoyi.common.core.page.TableDataInfo;

/**
 * 任务状态Controller
 * 
 * @author atzxc
 * @date 2024-04-20
 */
@RestController
@RequestMapping("/config/status")
public class TaskStatusController extends BaseController
{
    @Autowired
    private ITaskStatusService taskStatusService;

    /**
     * 查询任务状态列表
     */
    @PreAuthorize("@ss.hasPermi('config:status:list')")
    @GetMapping("/list")
    public TableDataInfo list(TaskStatus taskStatus)
    {
        startPage();
        List<TaskStatus> list = taskStatusService.selectTaskStatusList(taskStatus);
        return getDataTable(list);
    }

    /**
     * 导出任务状态列表
     */
    @PreAuthorize("@ss.hasPermi('config:status:export')")
    @Log(title = "任务状态", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, TaskStatus taskStatus)
    {
        List<TaskStatus> list = taskStatusService.selectTaskStatusList(taskStatus);
        ExcelUtil<TaskStatus> util = new ExcelUtil<TaskStatus>(TaskStatus.class);
        util.exportExcel(response, list, "任务状态数据");
    }

    /**
     * 获取任务状态详细信息
     */
    @PreAuthorize("@ss.hasPermi('config:status:query')")
    @GetMapping(value = "/{statusId}")
    public AjaxResult getInfo(@PathVariable("statusId") Long statusId)
    {
        return success(taskStatusService.selectTaskStatusByStatusId(statusId));
    }

    /**
     * 新增任务状态
     */
    @PreAuthorize("@ss.hasPermi('config:status:add')")
    @Log(title = "任务状态", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody TaskStatus taskStatus)
    {
        return toAjax(taskStatusService.insertTaskStatus(taskStatus));
    }

    /**
     * 修改任务状态
     */
    @PreAuthorize("@ss.hasPermi('config:status:edit')")
    @Log(title = "任务状态", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody TaskStatus taskStatus)
    {
        return toAjax(taskStatusService.updateTaskStatus(taskStatus));
    }

    /**
     * 删除任务状态
     */
    @PreAuthorize("@ss.hasPermi('config:status:remove')")
    @Log(title = "任务状态", businessType = BusinessType.DELETE)
	@DeleteMapping("/{statusIds}")
    public AjaxResult remove(@PathVariable Long[] statusIds)
    {
        return toAjax(taskStatusService.deleteTaskStatusByStatusIds(statusIds));
    }
}
