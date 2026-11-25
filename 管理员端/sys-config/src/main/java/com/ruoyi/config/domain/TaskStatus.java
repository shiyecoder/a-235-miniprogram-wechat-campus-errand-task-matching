package com.ruoyi.config.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 任务状态对象 task_status
 * 
 * @author atzxc
 * @date 2024-04-20
 */
public class TaskStatus extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 序号 */
    private Long statusId;

    /** 任务状态 */
    @Excel(name = "任务状态")
    private String statusName;

    /** 备注 */
    @Excel(name = "备注")
    private String statusRemark;

    public void setStatusId(Long statusId) 
    {
        this.statusId = statusId;
    }

    public Long getStatusId() 
    {
        return statusId;
    }
    public void setStatusName(String statusName) 
    {
        this.statusName = statusName;
    }

    public String getStatusName() 
    {
        return statusName;
    }
    public void setStatusRemark(String statusRemark) 
    {
        this.statusRemark = statusRemark;
    }

    public String getStatusRemark() 
    {
        return statusRemark;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("statusId", getStatusId())
            .append("statusName", getStatusName())
            .append("statusRemark", getStatusRemark())
            .toString();
    }
}
