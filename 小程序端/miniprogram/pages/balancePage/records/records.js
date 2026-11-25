Page({
  data: {
    balance: '0.00',
    records: []
  },

  onShow() {
    this.loadData();
  },

  loadData() {
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
    const globalUrl = app.globalData.globalUrl;

    wx.request({
      url: globalUrl + '/user/balance/info',
      method: 'GET',
      header: { 'token': userInfo.token },
      success: (res) => {
        if (res.data.code === 200) {
          this.setData({ balance: res.data.data.toFixed(2) });
        }
      }
    });

    wx.request({
      url: globalUrl + '/user/balance/records',
      method: 'GET',
      header: { 'token': userInfo.token },
      success: (res) => {
        if (res.data.code === 200) {
          const records = res.data.data.map(item => {
            item.amount = item.amount.toFixed(2);
            item.balanceAfter = item.balanceAfter.toFixed(2);
            return item;
          });
          this.setData({ records });
        }
      }
    });
  }
});
