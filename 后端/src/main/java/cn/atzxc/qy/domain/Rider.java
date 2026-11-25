package cn.atzxc.qy.domain;

import com.alibaba.fastjson.JSON;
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
@TableName("rider")
public class Rider {

  @TableId(value = "rider_id", type = IdType.AUTO)
  private long riderId;
  @TableField("user_id")
  private long userId;
  @TableField("name")
  private String name;
  @TableField("phone")
  private String phone;
  @TableField("email")
  private String email;
  @TableField("scores")
  private long scores;
  @TableField("registration_date")
  private java.sql.Timestamp registrationDate;
  @TableField("identification_stu_number")
  private String identificationStuNumber;
  @TableField("identification_stu_image_url")
  private String identificationStuImageUrl;//格式[url,url]
  @TableField("identification_card_number")
  private String identificationCardNumber;
  @TableField("identification_card_image_url")
  private String identificationCardImageUrl;
  @TableField("auth_status")
  private String authStatus;


}
