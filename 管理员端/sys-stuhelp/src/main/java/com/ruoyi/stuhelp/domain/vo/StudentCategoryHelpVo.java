package com.ruoyi.stuhelp.domain.vo;

import com.ruoyi.common.annotation.Excel;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.math.BigDecimal;
import java.util.Date;
/**
 * 校园公益返回的对象 students_help
 *
 * @author atzxc
 * @date 2024-04-17
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class StudentCategoryHelpVo {

    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    private Long shelpId;

    /** 发布者 */
    @Excel(name = "发布者")
    private Long userId;
    /** 发布者用户名 */
    @Excel(name = "发布者用户名")
    private String username;
    /** 互助分类 */
    @Excel(name = "互助分类ID")
    private Long CategoryId;
    /** 互助分类 */
    @Excel(name = "互助分类")
    private String categoryName;

    /** 互助状态 */
    @Excel(name = "互助状态ID")
    private Long status_id;
    /** 互助状态 */
    @Excel(name = "互助状态")
    private String statusName;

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

}
