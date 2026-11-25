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
@TableName("university_campus")
public class UniversityCampus {


  @TableId(value = "campus_id", type = IdType.AUTO)
  private long campusId;
  @TableField("campus_name")
  private String campusName;
  @TableField("university_id")
  private long universityId;
  @TableField("description")
  private String description;
  @TableField("date_added")
  private java.sql.Date dateAdded;

}
