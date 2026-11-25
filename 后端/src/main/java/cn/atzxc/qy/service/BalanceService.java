package cn.atzxc.qy.service;

import cn.atzxc.qy.domain.BalanceRecord;

import java.util.List;

public interface BalanceService {

    /** 充值 */
    double recharge(Long userId, double amount);

    /** 余额支付（扣款），余额不足返回-1 */
    double deduct(Long userId, double amount, String orderCode, String remark);

    /** 退款（加回余额） */
    double refund(Long userId, double amount, String orderCode, String remark);

    /** 骑手收入（确认收货时） */
    double income(Long userId, double amount, String orderCode, String remark);

    /** 提现，余额不足返回-1 */
    double withdraw(Long userId, double amount);

    /** 查询余额流水 */
    List<BalanceRecord> getRecords(Long userId);

    /** 查询当前余额 */
    double getBalance(Long userId);
}
