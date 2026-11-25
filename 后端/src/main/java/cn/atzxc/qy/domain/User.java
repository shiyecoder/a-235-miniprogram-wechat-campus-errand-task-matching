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
@TableName("user")
public class User {
  @TableId(value = "user_id", type = IdType.AUTO)
  private long user_id;

  private long university_id;
  private long campus_id;
  private String openid;
  @TableField("phone_number")
  private long phoneNumber;
  private String username;
  private String password;
  @TableField("full_name")
  private String fullName;
  private long gender;
  @TableField("registration_time")
  private java.sql.Timestamp registrationTime;
  @TableField("last_login_time")
  private java.sql.Timestamp lastLoginTime;
  @TableField("avatar_image")
  private String avatarImage;
  @TableField("user_status")
  private long userStatus;
  private double balance;
  @TableField("pay_password")
  private String payPassword;
  @TableField("pay_password_set")
  private Integer payPasswordSet;
  @TableField("auth_status")
  private String authStatus;
  private String university;
  @TableField("login_method")
  private long loginMethod;
}