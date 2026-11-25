Page({
  data: {
    globalUrl: "",
    current: 1,
    footer: "",
    username: '',
    password: '',
    mobile: '',
    regPassword: '',
    confirmPassword: ''
  },

  click(e) {
    let index = e.currentTarget.dataset.code;
    this.setData({ current: index })
  },

  onLoad(options) {
    const app = getApp();
    const footerData = app.globalData.footerData;
    this.setData({ footer: footerData })
  },

  onInputUsername(event) {
    this.setData({ username: event.detail.value });
  },

  onInputPassword(event) {
    this.setData({ password: event.detail.value });
  },

  onLogin() {
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    this.setData({ globalUrl: globalUrl })

    if (this.data.username.length !== 11) {
      wx.showToast({ title: '请输入11位手机号', icon: 'none', duration: 2000 });
      return;
    }
    if (!this.data.password) {
      wx.showToast({ title: '请输入密码', icon: 'none', duration: 2000 });
      return;
    }

    wx.request({
      url: globalUrl + '/user/login',
      method: 'POST',
      data: {
        phoneNumber: this.data.username,
        password: this.data.password,
      },
      success: (response) => {
        if (response.data.code === 200) {
          wx.setStorageSync('UserData', response.data.data);
          wx.switchTab({ url: '/pages/mine/mine' });
          wx.showToast({ title: '登录成功', icon: 'none' })
        } else {
          wx.showToast({ title: '登录失败，请检查账号和密码', icon: 'none', duration: 2000 });
        }
      },
    });
  },

  onRegisteredlogin() {
    if (this.data.mobile === '') {
      wx.showToast({ title: '手机号不能为空', icon: 'none' });
      return;
    }
    if (this.data.mobile.length !== 11) {
      wx.showToast({ title: '手机号必须为11位', icon: 'none' });
      return;
    }
    if (this.data.regPassword === '') {
      wx.showToast({ title: '密码不能为空', icon: 'none' });
      return;
    }
    if (this.data.regPassword.length < 5 || this.data.regPassword.length > 16) {
      wx.showToast({ title: '密码长度必须为5~16位', icon: 'none' });
      return;
    }
    if (this.data.confirmPassword === '') {
      wx.showToast({ title: '确认密码不能为空', icon: 'none' });
      return;
    }
    if (this.data.regPassword !== this.data.confirmPassword) {
      wx.showToast({ title: '两次密码输入不一致', icon: 'none' });
      return;
    }

    const app = getApp();
    const globalUrl = app.globalData.globalUrl;

    wx.request({
      url: globalUrl + '/user/register',
      method: 'POST',
      header: { 'content-type': 'application/json' },
      data: {
        phoneNumber: this.data.mobile,
        password: this.data.regPassword,
      },
      success: (response) => {
        if (response.data.code === 200) {
          wx.showToast({ title: '注册成功', icon: 'success', duration: 1500 });
          setTimeout(() => {
            this.setData({ current: 1 });
          }, 1500);
        } else if (response.data.code === 409) {
          wx.showToast({ title: '该手机号已注册', icon: 'none', duration: 2000 });
        } else {
          wx.showToast({ title: response.data.msg || '注册失败', icon: 'none', duration: 2000 });
        }
      },
      fail: () => {
        wx.showToast({ title: '网络错误，请稍后重试', icon: 'none' });
      }
    });
  },

  inputMobile(event) {
    this.setData({ mobile: event.detail.value });
  },
  inputPassword(event) {
    this.setData({ regPassword: event.detail.value });
  },
  inputConfirmPassword(event) {
    this.setData({ confirmPassword: event.detail.value });
  },
})
