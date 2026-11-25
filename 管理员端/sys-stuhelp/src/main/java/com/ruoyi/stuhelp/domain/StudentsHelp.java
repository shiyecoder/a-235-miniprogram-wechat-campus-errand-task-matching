package com.ruoyi.stuhelp.domain;

import java.math.BigDecimal;
import java.util.Date;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ruoyi.common.annotation.Excel;
import com.ruoyi.common.core.domain.BaseEntity;

/**
 * 校园公益对象 students_help
 * 
 * @author atzxc
 * @date 2024-04-16
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class StudentsHelp
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long shelpId;

    /** 发布者 */
    @Excel(name = "发布者")
    private Long userId;

    /** 互助分类 */
    @Excel(name = "互助分类")
    private Long CategoryId;

    /** 互助状态 */
    @Excel(name = "互助状态")
    private Long statusId;

    /** 互助标题 */
    @Excel(name = "互助标题")
    private String title;

    /** 赏金 */
    @Excel(name = "赏金")
    private BigDecimal Price;

    /** 详情图片 */
    @Excel(name = "详情图片")
    private String imageURL;
    /** 详情图片 */
    @Excel(name = "备注")
    private String remark;

    /** 互助描述 */
    @Excel(name = "互助描述")
    private String Description;
    /** 创建时间 */
    @Excel(name = "创建时间")
    private Date CreateTime;
    /** 创建时间 */
    @Excel(name = "更新时间")
    private Date UpdateTime;

}
