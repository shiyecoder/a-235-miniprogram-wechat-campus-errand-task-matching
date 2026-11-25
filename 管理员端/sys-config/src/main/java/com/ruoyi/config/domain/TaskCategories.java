package com.ruoyi.config.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 任务分类对象 task_categories
 * 
 * @author atzxc
 * @date 2024-04-16
 */
public class TaskCategories extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 序号 */
    private Long CategoryId;

    /** 分类名称 */
    @Excel(name = "分类名称")
    private String CategoryName;

    /** 备注 */
    @Excel(name = "备注")
    private String CategoryRemark;

    /** 颜色 */
    @Excel(name = "颜色")
    private String CategoryColor;

    public void setCategoryId(Long CategoryId) 
    {
        this.CategoryId = CategoryId;
    }

    public Long getCategoryId() 
    {
        return CategoryId;
    }
    public void setCategoryName(String CategoryName) 
    {
        this.CategoryName = CategoryName;
    }

    public String getCategoryName() 
    {
        return CategoryName;
    }
    public void setCategoryRemark(String CategoryRemark) 
    {
        this.CategoryRemark = CategoryRemark;
    }

    public String getCategoryRemark() 
    {
        return CategoryRemark;
    }
    public void setCategoryColor(String CategoryColor) 
    {
        this.CategoryColor = CategoryColor;
    }

    public String getCategoryColor() 
    {
        return CategoryColor;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("CategoryId", getCategoryId())
            .append("CategoryName", getCategoryName())
            .append("CategoryRemark", getCategoryRemark())
            .append("CategoryColor", getCategoryColor())
            .toString();
    }
}
