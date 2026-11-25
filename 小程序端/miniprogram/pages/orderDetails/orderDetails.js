// pages/orderDetails/orderDetails.js
Page({

  /**
   * 页面的初始数据
   */
  data: {
    isFinsh:true,//判断骑手是否已经点击了送达
    ordervo:{
    },
    taskImageurl:"",
    
  },
  // 执行打开地图函数
  openMap(){
    wx.showToast({
      title: '打开地图',
      icon: 'success',
      duration: 2000
    }) 
  },
  // 点击了联系用户后，直接弹出用户电话，调用骑手通讯录
  openPhoneNumber(){
    wx.showToast({
      title: '给客户打电话',
      icon: 'success',
      duration: 2000
    }) 
  },

  /**
   * 生命周期函数--监听页面加载
   */
  onLoad(options) {
    const taskid = options.taskid;
    console.log("前端接收到的taskid为：",taskid)
    // 获取小程序实例
    const app = getApp();
    // 获取全局变量
    const globalUrl = app.globalData.globalUrl;
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: globalUrl+'/user/order/selectOneByTaskId',
      method: 'GET',
      header: {
        "token": userInfo.token,
      },
      data: {
        taskid:taskid
      },
      success: (response) => {
        if(response.data.code === 200){ 
          console.log(response.data.data)
          let imgArr = [];
          try {
            if (response.data.data.taskImageUrl) {
              imgArr = JSON.parse(response.data.data.taskImageUrl);
            }
          } catch (e) {
            console.error("解析taskImageUrl失败:", e);
          }
          this.setData({
            ordervo: response.data.data,
            taskImageurl: imgArr
          })
          const data = response.data.data;
          this.setData({
            "ordervo.taskStartTime": data.taskStartTime ? this.formatDate(data.taskStartTime) : '-',
            "ordervo.orderCreateTime": data.orderCreateTime ? this.formatDate(data.orderCreateTime) : '-',
          })

          console.log("获取到的数据为1：",this.data.ordervo);
          console.log("获取到的数据为2：",this.data.ordervo);

          wx.showToast({
            title: '接单成功，请尽快送达给客户',
            icon: 'none',
          })       
        }else if(response.data.code === 401){
          wx.showToast({
            title: '您还没有登录，请先登录',
            icon: 'none'
          })
        }else{
          wx.showToast({
            title: '您的网络有差异请稍后尝试！',
            icon: 'none'
          })
        }
      },
    });

  },

  //点击了送达按钮
  servedBut(){
    // 获取小程序实例
    const app = getApp();
    // 获取全局变量
    const globalUrl = app.globalData.globalUrl;
    const userInfo = wx.getStorageSync('UserData');
    console.log("订单ID为：",this.data.ordervo.orderId)
    console.log("任务ID为：",this.data.ordervo.taskId)
    wx.request({
      url: globalUrl+'/user/order/served',
      method: 'POST',
      header: {
        "token": userInfo.token,
      },
      data: {
        orderid:this.data.ordervo.orderId,
        taskid:this.data.ordervo.taskId
      },
      success: (response) => {
        if(response.data.code === 200){ 
          console.log(response.data.data)
          console.log("获取到的数据为：",this.data.ordervo);
          this.setData({
            isFinsh:false
          })
          wx.showToast({
            title: '已经送达，请等待用户确认收货',
            icon: 'none',
            success: function() {
              // 在成功回调函数中执行返回操作
              setTimeout(function() {
                wx.navigateBack({
                  delta: 2 // 返回两级页面
                });
              }, 1000);
            }
          })       
        }else if(response.data.code === 401){
          wx.showToast({
            title: '您还没有登录，请先登录',
            icon: 'none'
          })
        }else{
          wx.showToast({
            title: '您的网络有差异请稍后尝试！',
            icon: 'none'
          })
        }
      },
    });

  },
  cancelBut(){
    wx.showModal({
      title: '确认取消',
      content: '取消订单后，已支付的金额将退回到发布者的余额中，确定取消吗？',
      success: (res) => {
        if (res.confirm) {
          const app = getApp();
          const globalUrl = app.globalData.globalUrl;
          const userInfo = wx.getStorageSync('UserData');
          wx.request({
            url: globalUrl + '/user/order/cancel',
            method: 'POST',
            header: { 'token': userInfo.token, 'content-type': 'application/json' },
            data: {
              orderid: this.data.ordervo.orderId,
              taskid: this.data.ordervo.taskId
            },
            success: (response) => {
              if (response.data.code === 200) {
                wx.showToast({
                  title: '订单已取消，已退款',
                  icon: 'none',
                  success: function() {
                    setTimeout(function() {
                      wx.navigateBack({ delta: 2 });
                    }, 1500);
                  }
                });
              } else {
                wx.showToast({ title: response.data.msg || '取消失败', icon: 'none' });
              }
            }
          });
        }
      }
    });
  },


  // 点击指定图片 完成预览
  previewImage: function (e) {
    // 自定义元素获取信息,获取当前点击的位置的控件的src的路径值
    const currentImage = e.currentTarget.dataset.src;
    //通过获取到的路径值,实现图片预览
    wx.previewImage({
      current: currentImage,
      urls: this.data.taskImageurl
    });
  },
  formatDate: function(dateString) {
    const date = new Date(dateString);
    const year = date.getFullYear();
    const month = (date.getMonth() + 1).toString().padStart(2, '0');
    const day = date.getDate().toString().padStart(2, '0');
    const hours = date.getHours().toString().padStart(2, '0');
    const minutes = date.getMinutes().toString().padStart(2, '0');
    const seconds = date.getSeconds().toString().padStart(2, '0');
    return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
  }


})