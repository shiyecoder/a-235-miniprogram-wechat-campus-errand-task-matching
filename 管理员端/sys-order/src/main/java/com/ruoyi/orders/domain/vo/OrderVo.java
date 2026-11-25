package com.ruoyi.orders.domain.vo;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.ToString;

import java.util.Date;

@Data
@AllArgsConstructor
@NoArgsConstructor
@ToString
public class OrderVo
{
    private static final long serialVersionUID = 1L;

    private Long orderId;
    private Long userId;
    private Long courierId;
    private Long taskId;
    private Long categoryId;
    private Long refundId;
    private Long orderAddressHome;
    private Long orderAddressGo;
    private String orderCode;
    private Double orderReward;
    private Date orderPublishTime;
    private Date orderDeadlineTime;
    private String orderStatus;
    private int isdelete;
    private String orderRemark;
    private Date orderCreateTime;
    private String publisherUsername;
    private Long publisherPhoneNumber;
    private String publisherAvatar;
    private String courierUsername;
    private Long courierPhoneNumber;
    private String courierAvatar;
    private String taskTitle;
    private String taskDescription;
    private Double taskReward;
    private String taskStatus;
    private Date taskStartTime;
    private Date taskDeadlineTime;
    private String taskUniversity;
    private String taskSexDemand;
    private String taskFileUrl;
    private String taskImageUrl;
    private String taskGoodsNum;
    private String taskSize;
    private String categoryName;
    private Long orderAddressHomeId;
    private String orderAddressHomeRecipientName;
    private Long orderAddressHomePhoneNumber;
    private String orderAddressHomeProvince;
    private String orderAddressHomeCity;
    private String orderAddressHomeDistrict;
    private String orderAddressHomeUniversity;
    private String orderAddressHomeCampus;
    private String orderAddressHomeDetail;
    private Long orderAddressGoId;
    private String orderAddressGoRecipientName;
    private Long orderAddressGoPhoneNumber;
    private String orderAddressGoProvince;
    private String orderAddressGoCity;
    private String orderAddressGoDistrict;
    private String orderAddressGoUniversity;
    private String orderAddressGoCampus;
    private String orderAddressGoDetail;



}

