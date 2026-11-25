package cn.atzxc.qy.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
@TableName("university")
public class University {

  @TableId(value = "university_id", type = IdType.AUTO)
  private long universityId;
  @TableField("university_name")
  private String universityName;
  @TableField("university_icon_url")
  private String universityIconUrl;
  @TableField("description")
  private String description;
  @TableField("use_status")
  private String use_status;
  @TableField("date_added")
  private java.sql.Date dateAdded;


}
