package cn.atzxc.qy.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.math.BigDecimal;
import java.util.Date;

/**
 * 校园公益对象 students_help
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class StudentsHelp
{
    private static final long serialVersionUID = 1L;

    /** $column.columnComment */
    @TableId(value = "shelp_id", type = IdType.AUTO)
    private Long shelpId;
    /** 发布者 */
    @TableField("user_id")
    private Long userId;
    /** 互助分类 */  @TableField("CategoryId")
    private Long CategoryId;
    /** 互助状态 */  @TableField("status_id")
    private Long statusId;
    /** 互助标题 */@TableField("title")
    private String title;
    /** 赏金 */@TableField("Price")
    private BigDecimal Price;
    /** 详情图片 */@TableField("imageURL")
    private String imageURL;
    /** 详情图片 */@TableField("remark")
    private String remark;
    /** 互助描述 */@TableField("Description")
    private String Description;
    /** 创建时间 */@TableField("CreateTime")
    private Date CreateTime;
    /** 创建时间 */@TableField("UpdateTime")
    private Date UpdateTime;

}
