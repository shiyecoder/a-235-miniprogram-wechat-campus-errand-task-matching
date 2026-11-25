// pages/functionalColumns/publishTaskSend/publishTaskSend.js
Page({
  data: {
    index:1,
    showTooltip:false,
    upShow:false,
    downShow:false,
    selectedSize:"small",
    imageIndex:0,
    maxImageCount:5,
    showIndex: 10,
    addressList: [{
      getAddress: '取货地址',
      content: "A：这个是收货地址，送到这里面来",
      isShow:false,
    }, {
      getAddress: '送货地址',
      content: "A：送到这里来",
      isShow:false,
    }],
    up:"https://636c-cloud1-7g01br1f58442f50-1323588102.tcb.qcloud.la/functionIcon/up.png?sign=25cd97f92562e9a6675a258a73c67fb7&t=1705045183",
    down:"https://636c-cloud1-7g01br1f58442f50-1323588102.tcb.qcloud.la/functionIcon/down.png?sign=575dd246617a40a74e44e83fd96b4894&t=1705045165",

    imageList:[],
    imageUrlList:[],
    imageUrl:"https://636c-cloud1-7g01br1f58442f50-1323588102.tcb.qcloud.la/functionIcon/uploadFile.png?sign=45ad31030f0608480989c1c5600295ea&t=1705302883",
    // 用来设置快递数量
    DeliveryNum: [1,2,3,4,5,6,7,8,9],DeliveryNumIndex: 0,
    // 快递重量
    DeliveryWeight:["轻","一般","重"],DeliveryWeightIndex:0,
    // 性别限制
    sexDemand: ["不限","男","女"],sexDemandIndex:0,
    // 送达日期
    dateDay:["今天","明天","后天"],dateDayIndex:0,
    // 后期 通过接口，从后端获取到大学名称，然后赋值到这列表
    universityList:["桂林航天工业学院","桂林电子科技大学"],universityListIndex:0,
  },
  // 预估价格提示信息
  showTooltip: function () {
    this.setData({
      showTooltip: true,
    });
    // 3秒后隐藏提示信息
    setTimeout(() => {
      this.setData({
        showTooltip: false,
      });
    }, 3000);
  },



  // 地址的函数
  panel: function (e) {
      // 将指定标题取反
      console.log("获取索引为："+e.currentTarget.dataset.index)
      this.data.addressList[e.currentTarget.dataset.index].isShow = !this.data.addressList[e.currentTarget.dataset.index].isShow
      this.setData({
        addressList:this.data.addressList
      })
      if (e.currentTarget.dataset.index != this.data.showIndex) {
        this.setData({
          showIndex: e.currentTarget.dataset.index,
        })
      } 
      else {
        this.setData({
          showIndex: 10
        })
      }
  },
  // 快递 图片信息上传
  chooseImage: function () {
    if (this.data.imageList.length >= this.data.maxImageCount) {
      wx.showToast({
        title: '不能上传更多图片了',
        icon: 'none'
      });
      return;
    }
    wx.chooseMedia({
      count: 6,  // 选择图片的数量，这里设置为1
      mediaType:'mix',
      maxDuration: 30,
      sizeType: ['original', 'compressed'],  // 原图或压缩图
      sourceType: ['album', 'camera'],  // 从相册或相机选择
      camera:['camera','front'],
      success: (res) => {
        const newMedia = {
          tempFilePath: res.tempFiles[0].tempFilePath
        };
        // 此处可以获取到信息
        console.log("路径为:"+newMedia.tempFilePath);
        this.setData({
          imageUrlList:this.data.imageUrlList.concat(newMedia.tempFilePath),
          imageList: this.data.imageList.concat(newMedia),
          imageIndex: this.data.imageIndex +1
        });
        console.log("获取到的图片数组为:")
        console.log(this.data.imageList)
        console.log(this.data.imageList[0].tempFilePath)
        console.log("索引值为："+this.data.imageIndex)
        console.log("获取到的URL列表：")
        console.log(this.data.imageUrlList)
      }
    });
  },

  //底部弹出 快递数量 选择器
  bindDeliveryPickerChange: function (e) {
    console.log(e);
    console.log('picker发送选择改变，携带值为', e.detail.value)
    this.setData({
      DeliveryNumIndex: e.detail.value
    })
  },

  // 界面跳转提示
  changePage(){
    wx.showToast({
      title: '跳转界面',
      icon: 'success',
      duration: 2000
    }) 
  },

  // 系统函数
    /**
   * 生命周期函数--监听页面加载
   */
  onLoad(options) {
    // 获取到home界面传递过来的ID值
    const id = options.id;
    console.log(`接收到的 id 参数为: ${id}`);

    // 日期获取，进行显示
    const currentDate = new Date();
    const hours = currentDate.getHours();
    const minutes = currentDate.getMinutes();
    
    // 格式化成 HH:mm 格式
    const formattedTime = `${hours < 10 ? '0' : ''}${hours}:${minutes < 10 ? '0' : ''}${minutes}`;
    console.log(formattedTime);
    this.setData({
        "startTime":formattedTime
    })

  },

  /**
   * 生命周期函数--监听页面初次渲染完成
   */
  onReady() {

  },

  /**
   * 生命周期函数--监听页面显示
   */
  onShow() {

  },

  /**
   * 生命周期函数--监听页面隐藏
   */
  onHide() {

  },

  /**
   * 生命周期函数--监听页面卸载
   */
  onUnload() {

  },

  /**
   * 页面相关事件处理函数--监听用户下拉动作
   */
  onPullDownRefresh() {

  },

  /**
   * 页面上拉触底事件的处理函数
   */
  onReachBottom() {

  },

  /**
   * 用户点击右上角分享
   */
  onShareAppMessage() {

  }
})