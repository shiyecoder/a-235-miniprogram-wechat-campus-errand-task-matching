Page({
  data: {
    minutes: 0,
    seconds: 0,
    isPaid: false,
    task: {},
    task_img: [],
    showPayDialog: false,
    userBalance: '0.00',
    balanceNotEnough: false
  },

  onLoad: function(options) {
    const taskVo = wx.getStorageSync('taskCode');
    let taskImgs = [];
    try { taskImgs = JSON.parse(taskVo.taskImageurl); } catch(e) {}
    this.setData({
      task: taskVo,
      minutes: 15,
      seconds: 0,
      task_img: taskImgs
    });
    this.startTimer();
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
          const balance = res.data.data;
          const reward = this.data.task.taskReward || 0;
          this.setData({
            userBalance: balance.toFixed(2),
            balanceNotEnough: balance < reward
          });
        }
      }
    });
  },

  startTimer: function() {
    this.timer = setInterval(() => {
      if (this.data.minutes === 0 && this.data.seconds === 0) {
        clearInterval(this.timer);
        if (!this.data.isPaid) {
          this.cancelOrder();
        }
      } else {
        let seconds = this.data.seconds - 1;
        let minutes = this.data.minutes;
        if (seconds < 0) { minutes--; seconds = 59; }
        this.setData({ minutes, seconds });
      }
    }, 1000);
  },

  paymentSuccess: function() {
    if (this.data.balanceNotEnough) {
      wx.showModal({
        title: '余额不足',
        content: '当前余额不足以支付，是否前往充值？',
        success: (res) => {
          if (res.confirm) this.goRecharge();
        }
      });
      return;
    }

    // 检查支付密码状态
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
    const task = wx.getStorageSync('taskCode');
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');

    wx.request({
      url: app.globalData.globalUrl + '/user/pay/taskPay',
      method: 'POST',
      header: {
        'token': userInfo.token,
        'taskCode': task.taskCode,
        'content-type': 'application/json'
      },
      data: { payPassword: password },
      success: (response) => {
        const dialog = this.selectComponent('#payDialog');
        if (response.data.code === 200) {
          clearInterval(this.timer);
          this.setData({ isPaid: true });
          dialog.showSuccess();
        } else if (response.data.code === 401) {
          dialog.showFail('支付密码错误');
        } else if (response.data.code === 402) {
          dialog.showFail('请先设置支付密码');
        } else if (response.data.code === 403) {
          dialog.showFail('余额不足');
        } else {
          dialog.showFail(response.data.msg || '支付失败');
        }
      }
    });
  },

  onPayClose() {
    this.setData({ showPayDialog: false });
  },

  onPayDone() {
    this.setData({ showPayDialog: false });
    wx.showToast({
      title: '付款成功，返回首页',
      icon: 'success',
      success: function() {
        setTimeout(function() {
          wx.switchTab({ url: '/pages/home/home' });
        }, 500);
      }
    });
  },

  goRecharge() {
    wx.navigateTo({ url: '/pages/balancePage/recharge/recharge' });
  },

  cancelOrder: function() {
    const task = wx.getStorageSync('taskCode');
    const app = getApp();
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: app.globalData.globalUrl + '/user/pay/taskPayCancel',
      method: 'POST',
      header: {
        'token': userInfo.token,
        'taskCode': task.taskCode
      },
      success: (response) => {
        if (response.data.code === 200) {
          clearInterval(this.timer);
          wx.showToast({
            title: '订单已取消',
            icon: 'none',
            success: function() {
              setTimeout(function() {
                wx.switchTab({ url: '/pages/home/home' });
              }, 500);
            }
          });
        } else {
          wx.showToast({ title: response.data.msg || '取消失败', icon: 'none' });
        }
      }
    });
  },

  onUnload() {
    if (this.timer) clearInterval(this.timer);
  }
});
