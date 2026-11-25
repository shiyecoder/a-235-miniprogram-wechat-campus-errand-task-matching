// index/details.js
Page({
 
  /**
   * 页面的初始数据
   */
  data: {
    is_shoucang:0,
    helps_info: { 
    },
    helps_img: [],
    indicatorDots: true,
    autoplay: true,
    interval: 5000,
    duration: 1000,

  },
 
 
  previewImage: function (e) {
    var current = e.target.dataset.src;
    var href = this.data.imghref;
    var goodsimg = this.data.goods_img;
    var imglist = [];
    for (var i = 0; i < goodsimg.length; i++) {
      imglist[i] = href + goodsimg[i].img
    }
    wx.previewImage({
      current: current, // 当前显示图片的http链接  
      urls: imglist// 需要预览的图片http链接列表  
    })
  },
 
  /**
   * 生命周期函数--监听页面加载
   */
  onLoad: function (options) {
    //获取到商品展示界面的商品ID
    console.log(options.id);
    var id=options.id;
    console.log("获取到的商品ID为：",id)
    wx.setStorageSync('shelpid', id)
    // 获取小程序实例
    const app = getApp();
    // 获取全局变量
    const globalUrl = app.globalData.globalUrl;
    console.log(globalUrl)
    //获取商品详情
    wx.request({
      url: globalUrl+'/user/getStudentHelp/getStudentHelpById?id='+options.id,
      method: 'GET',
      success: (response) => {
        //来到此处，说明请求发送成功
        if(response.data.code === 200){ //成功请求到指定用户的地址列表
          console.log("校园互助：",response.data.data)
          this.setData({
            'helps_info': response.data.data,
            'helps_img':JSON.parse(response.data.data.imageURL)
          })
          console.log("URL：",this.data.helps_img)
          console.log("信息",this.data.helps_info)
        }else{
          console.log("错误码：",response.data.code)
          wx.showToast({
            title: '当前网络繁忙，稍后再试！',
            icon: 'none'
          })
        }
      },
    });
  

  },
  //删除按钮
  buy(){
    
    // 获取小程序实例
    const app = getApp();
    // 获取全局变量
    const globalUrl = app.globalData.globalUrl;
    console.log(globalUrl)
    var shelpid = wx.getStorageSync('shelpid');
    const userInfo = wx.getStorageSync('UserData');
    //获取商品详情
    wx.request({
      url: globalUrl+'/user/getStudentHelp/delete',
      method: 'POST',
      header: {
        "token": userInfo.token,
      },
      data:shelpid,
      success: (response) => {
        //来到此处，说明请求发送成功
        if(response.data.code === 200){ //成功请求到指定用户的地址列表
          console.log("校园互助：",response.data.data)
          wx.showToast({
            title: '删除成功！',
            icon: 'none',
            success: function() {
              // 在成功回调函数中执行返回操作
              setTimeout(function() {
                wx.navigateBack({
                  delta: 1 // 返回两级页面
                });
              }, 100);
            }
          })
        }else{
          console.log("错误码：",response.data.code)
          wx.showToast({
            title: '当前网络繁忙，稍后再试！',
            icon: 'none'
          })
        }
      },
    });
  
  }
})