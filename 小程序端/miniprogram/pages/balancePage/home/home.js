Page({
  data: {
    balance: '0.00'
  },

  onShow() {
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
    if (!userInfo || !userInfo.token) return;
    wx.request({
      url: app.globalData.globalUrl + '/user/balance/info',
      method: 'GET',
      header: { 'token': userInfo.token },
      success: (res) => {
        if (res.data.code === 200) {
          this.setData({ balance: res.data.data.toFixed(2) });
        }
      }
    });
  },

  goRecharge() {
    wx.navigateTo({ url: '/pages/balancePage/recharge/recharge' });
  },

  goWithdraw() {
    wx.navigateTo({ url: '/pages/balancePage/tixian/tixian' });
  },

  goRecords() {
    wx.navigateTo({ url: '/pages/balancePage/records/records' });
  },

  goPayPassword() {
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: app.globalData.globalUrl + '/user/payPassword/status',
      method: 'GET',
      header: { 'token': userInfo.token },
      success: (res) => {
        if (res.data.code === 200 && res.data.data === true) {
          wx.showActionSheet({
            itemList: ['修改支付密码'],
            success: (r) => {
              if (r.tapIndex === 0) {
                wx.navigateTo({ url: '/pages/payPassword/setPassword/setPassword?mode=update' });
              }
            }
          });
        } else {
          wx.navigateTo({ url: '/pages/payPassword/setPassword/setPassword?mode=set' });
        }
      }
    });
  }
});
