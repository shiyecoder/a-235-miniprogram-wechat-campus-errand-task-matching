// pages/userinfo/editNickName/editNickName.js
Page({

  /**
   * 页面的初始数据
   */
  data: {
    nickName: '',
    count:0
  },

  /**
   * 生命周期函数--监听页面加载
   */
  onLoad(options) {
    this.setData({
      nickName: options.nickName,
      count: options.nickName.length
    })
  },
  onInput: function(e) {
    var value = e.detail.value;
    var wordLength = parseInt(value.length);
    this.setData({
      nickName: e.detail.value,
      count: wordLength
    });
  },


  saveUsername(){
    console.log("用户名未：",this.data.nickName)
    const pages = getCurrentPages();
    const prevPage = pages[pages.length - 2]; // 获取上一个页面

    // 调用上一个页面的方法并传递数据
    if (prevPage && typeof prevPage.handleReturnName === 'function') {
      prevPage.handleReturnName({
        nickName: this.data.nickName
      });
    }

    wx.navigateBack({
      delta: 1
    });
  },


})