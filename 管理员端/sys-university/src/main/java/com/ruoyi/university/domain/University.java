package com.ruoyi.university.domain;

import java.util.Date;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 高校管理对象 university
 * 
 * @author atzxc
 * @date 2024-04-14
 */
public class University extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 序号 */
    private Long universityId;

    /** 大学名称 */
    @Excel(name = "大学名称")
    private String universityName;

    /** 大学图标 */
    @Excel(name = "大学图标")
    private String universityIconUrl;

    /** 描述信息 */
    @Excel(name = "描述信息")
    private String description;

    /** 添加日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "添加日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date dateAdded;

    /** 学校状态 */
    @Excel(name = "学校状态")
    private String useStatus;

    public void setUniversityId(Long universityId) 
    {
        this.universityId = universityId;
    }

    public Long getUniversityId() 
    {
        return universityId;
    }
    public void setUniversityName(String universityName) 
    {
        this.universityName = universityName;
    }

    public String getUniversityName() 
    {
        return universityName;
    }
    public void setUniversityIconUrl(String universityIconUrl) 
    {
        this.universityIconUrl = universityIconUrl;
    }

    public String getUniversityIconUrl() 
    {
        return universityIconUrl;
    }
    public void setDescription(String description) 
    {
        this.description = description;
    }

    public String getDescription() 
    {
        return description;
    }
    public void setDateAdded(Date dateAdded) 
    {
        this.dateAdded = dateAdded;
    }

    public Date getDateAdded() 
    {
        return dateAdded;
    }
    public void setUseStatus(String useStatus) 
    {
        this.useStatus = useStatus;
    }

    public String getUseStatus() 
    {
        return useStatus;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("universityId", getUniversityId())
            .append("universityName", getUniversityName())
            .append("universityIconUrl", getUniversityIconUrl())
            .append("description", getDescription())
            .append("dateAdded", getDateAdded())
            .append("useStatus", getUseStatus())
            .toString();
    }
}
