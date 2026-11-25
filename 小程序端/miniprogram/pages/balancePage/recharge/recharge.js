Page({
  data: {
    balance: '0.00',
    amountList: [10, 20, 50, 100, 200, 500],
    selectedAmount: 0,
    customAmount: '',
    finalAmount: '',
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

  selectAmount(e) {
    const amount = e.currentTarget.dataset.amount;
    this.setData({
      selectedAmount: amount,
      customAmount: '',
      finalAmount: amount.toFixed(2)
    });
  },

  onCustomInput(e) {
    const val = e.detail.value;
    this.setData({
      customAmount: val,
      selectedAmount: 0,
      finalAmount: val ? parseFloat(val).toFixed(2) : ''
    });
  },

  onRecharge() {
    const amount = parseFloat(this.data.finalAmount);
    if (!amount || amount <= 0) {
      wx.showToast({ title: '请选择或输入充值金额', icon: 'none' });
      return;
    }
    // 检查是否设置了支付密码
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
    const amount = parseFloat(this.data.finalAmount);
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: app.globalData.globalUrl + '/user/balance/recharge',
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
          dialog.showFail(res.data.msg || '充值失败');
        }
      }
    });
  },

  onPayClose() {
    this.setData({ showPayDialog: false });
  },

  onPaySuccess() {
    this.setData({ showPayDialog: false });
    this.loadBalance();
    // 更新本地缓存中的余额
    const user = wx.getStorageSync('user');
    if (user) {
      user.balance = parseFloat(this.data.balance);
      wx.setStorageSync('user', user);
    }
    wx.showToast({ title: '充值成功', icon: 'success' });
  }
});
