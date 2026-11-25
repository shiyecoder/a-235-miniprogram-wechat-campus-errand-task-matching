function getAllSquareData() {
    wx.request({
      url: globalUrl + '/user/getStudentHelp/list',
      method: 'GET',
      success: (response) => {
        //来到此处，说明请求发送成功
        if (response.data.code === 200) { //成功添加地址列表到数据库
          console.log("万能广场数据：");
          console.log(response.data.data)
          this.setData({
            'products': response.data.data
          })
        } else {
          wx.showToast({
            title: '当前网络繁忙，稍后再试！',
            icon: 'none'
          })
        }
        console.log("赋值后的数据为：", this.data.products)
      },
    });
  }
  