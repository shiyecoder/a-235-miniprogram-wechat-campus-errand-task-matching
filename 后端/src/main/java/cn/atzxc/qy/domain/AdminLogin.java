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
@TableName("admin_login")
public class AdminLogin {
  @TableId(value = "login_id", type = IdType.AUTO)
  private long loginId;
  @TableField("username")
  private String username;
  @TableField("password")
  private String password;
  @TableField("identity")
  private String identity;
  @TableField("phone")
  private String phone;
  @TableField("avaurl")
  private String avaurl;


}
