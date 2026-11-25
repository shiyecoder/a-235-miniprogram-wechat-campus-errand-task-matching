Page({
  data: {
    list: []
  },

  //点击了学校列表的学校，更新学校选择
  click: function (e) { 
    console.log("按了：", e.currentTarget.id)
    const index = e.currentTarget.id
    const university = this.data.list[index];
    console.log("获取到的大学为：",university.universityName);

    // 获取小程序实例
    const app = getApp();
    // 获取全局变量
    const globalUrl = app.globalData.globalUrl;
    // const islogin = app.globalData.islogin;
    console.log(globalUrl)
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: globalUrl+'/user/updateCollege',
      method: 'POST',
      header: {
        "token": userInfo.token,
      },
      data:university.universityName,
      success: (response) => {
        if(response.data.code === 200){
          console.log("user:",university.universityName)
          wx.setStorageSync('university', university.universityName)
          //修改成功后跳转到上一界面
          wx.navigateBack({
            data:1
          })
          wx.showToast({
            title: '修改所在学校成功',
            icon: 'none'
          })
        }else{
          wx.showToast({
            title: '网络错误，请重试！',
            icon: 'none'
          })
        }
      },
    });





  },
  //获取到所有的学校的列表
  onReady(e){
    // 获取小程序实例
    const app = getApp();
    // 获取全局变量
    const globalUrl = app.globalData.globalUrl;
    const userInfo = wx.getStorageSync('UserData');
    console.log("获取到的token",userInfo.token);
    wx.request({
      url: globalUrl+'/user/college/getCollegeList',
      method: 'GET',
      // header: {
      //   "token": userInfo.token,
      // },
      success: (response) => {
        if(response.data.code === 200){ //成功请求到用户的数据

          console.log(response.data.data);
          //给list赋值
          this.setData({
            list:response.data.data
          })
        }else{
          wx.showToast({
            title: '修改失败',
            icon: 'none'
          })
        }
      },
    });
  }

})
