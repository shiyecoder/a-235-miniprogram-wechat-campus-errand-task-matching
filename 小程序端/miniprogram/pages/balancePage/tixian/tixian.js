Page({
  data: {
    balance: '0.00',
    amount: '',
    showPayDialog: false
  },

  onShow() {
    this.loadBalance();
  },

  loadBalance() {
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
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

  onAmountInput(e) {
    this.setData({ amount: e.detail.value });
  },

  withdrawAll() {
    this.setData({ amount: this.data.balance });
  },

  onWithdraw() {
    const amount = parseFloat(this.data.amount);
    if (!amount || amount <= 0) {
      wx.showToast({ title: '请输入提现金额', icon: 'none' });
      return;
    }
    if (amount > parseFloat(this.data.balance)) {
      wx.showToast({ title: '提现金额不能超过余额', icon: 'none' });
      return;
    }

    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: app.globalData.globalUrl + '/user/payPassword/status',
      method: 'GET',
      header: { 'token': userInfo.token },
      success: (res) => {
        if (res.data.code === 200 && res.data.data === true) {
          this.setData({ showPayDialog: true });
        } else {
          wx.showModal({
            title: '提示',
            content: '您还未设置支付密码，是否前往设置？',
            success: (r) => {
              if (r.confirm) {
                wx.navigateTo({ url: '/pages/payPassword/setPassword/setPassword?mode=set' });
              }
            }
          });
        }
      }
    });
  },

  onPayConfirm(e) {
    const password = e.detail.password;
    const amount = parseFloat(this.data.amount);
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: app.globalData.globalUrl + '/user/balance/withdraw',
      method: 'POST',
      header: { 'token': userInfo.token, 'content-type': 'application/json' },
      data: { amount: amount.toString(), payPassword: password },
      success: (res) => {
        const dialog = this.selectComponent('#payDialog');
        if (res.data.code === 200) {
          dialog.showSuccess();
        } else if (res.data.code === 401) {
          dialog.showFail('支付密码错误');
        } else {
          dialog.showFail(res.data.msg || '提现失败');
        }
      }
    });
  },

  onPayClose() {
    this.setData({ showPayDialog: false });
  },

  onPaySuccess() {
    this.setData({ showPayDialog: false, amount: '' });
    this.loadBalance();
    wx.showToast({ title: '提现成功', icon: 'success' });
  }
});
