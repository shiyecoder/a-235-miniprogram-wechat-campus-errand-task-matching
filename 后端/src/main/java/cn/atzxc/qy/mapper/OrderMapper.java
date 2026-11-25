package cn.atzxc.qy.mapper;

import cn.atzxc.qy.domain.Order;
import cn.atzxc.qy.domain.vo.OrderVo;
import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface OrderMapper extends BaseMapper<Order> {

    OrderVo selectOneByTaskId(Long taskid);
    OrderVo selectOneByUserId(Long orderid);

    List<OrderVo> selectOrderInfoByUserId(Long userid);
    List<OrderVo> selectOrderInfoByQiId(Long userid);
    List<OrderVo> selectOrderInfoByWanCheng(Long userid);
    List<OrderVo> selectAllOrderInfo(Long userid);
    List<OrderVo> selectOrderInfoByShouHou(Long userid);

    List<Map<String, Object>> selectCourierCategoryPreference(@Param("courierId") Long courierId);

}
