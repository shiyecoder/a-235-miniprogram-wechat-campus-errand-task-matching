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
@TableName("loop_advertisement")
public class LoopAdvertisement {
  @TableId(value = "id", type = IdType.AUTO)
  private long id;
  //轮播图的备注
  @TableField("loopAdvertiseName")
  private String loopAdvertiseName;
  //轮播图的URL
  @TableField("loopAdvertiseUrl")
  private String loopAdvertiseUrl;
  //轮播图所属学校
  @TableField("loopUniversity")
  private String loopUniversity;
  //未登录时候的轮播图标志
  @TableField("commonLoop")
  private String commonLoop;


}
