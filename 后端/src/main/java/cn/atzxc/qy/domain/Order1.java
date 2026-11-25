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
@TableName("orders")
public class Order1 {
  @TableId(value = "order_id", type = IdType.AUTO)
  private long orderId;
  @TableField("order_code")
  private long orderCode;
  @TableField("user_id")
  private long userId;
  @TableField("orderCategoryId")
  private long orderCategoryId;
  @TableField("orderTitle")
  private String orderTitle;
  @TableField("orderDescription")
  private String orderDescription;
  @TableField("orderHomeAddress_id")
  private String orderHomeAddressId;
  @TableField("orderGoAddress_id")
  private String orderGoAddressId;
  @TableField("orderReward")
  private double orderReward;
  @TableField("orderStatus")
  private String orderStatus;
  @TableField("orderPublishTime")
  private java.sql.Timestamp orderPublishTime;
  @TableField("orderDeadlineTime")
  private java.sql.Timestamp orderDeadlineTime;
  @TableField("orderUniversity")
  private String orderUniversity;
  @TableField("orderSexDemand")
  private String orderSexDemand;
  @TableField("orderFileUrl")
  private String orderFileUrl;


}
