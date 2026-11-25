package cn.atzxc.qy.domain;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.util.Date;

@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
@TableName("balance_record")
public class BalanceRecord {

    @TableId(value = "record_id", type = IdType.AUTO)
    private Long recordId;

    @TableField("user_id")
    private Long userId;

    /** 类型：充值/支付/退款/收入/提现 */
    private String type;

    /** 金额（正数） */
    private Double amount;

    /** 方向：1收入 -1支出 */
    private Integer direction;

    /** 变动后余额 */
    @TableField("balance_after")
    private Double balanceAfter;

    /** 关联订单/任务编号 */
    @TableField("order_code")
    private String orderCode;

    private String remark;

    @TableField("create_time")
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;
}
