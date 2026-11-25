Page({
  data: {
    globalUrl: "",
    agreePrivacyPolicy: false
  },

  togglePrivacyAgreement() {
    this.setData({ agreePrivacyPolicy: !this.data.agreePrivacyPolicy });
  },

  loginChoose(event) {
    if (!this.data.agreePrivacyPolicy) {
      wx.showToast({ title: '请先同意隐私协议', icon: 'none' });
      return;
    }

    const index = event.currentTarget.dataset.index;
    switch (index) {
      case "1":
        const app = getApp();
        const globalUrl = app.globalData.globalUrl;
        this.setData({ globalUrl: globalUrl })

        wx.login({
          success: (res) => {
            if (res.code) {
              wx.request({
                url: globalUrl + '/user/weixinLogin',
                method: 'GET',
                data: { code: res.code },
                success: (response) => {
                  if (response.data.code === 200) {
                    wx.setStorageSync('UserData', response.data.data);
                    wx.switchTab({ url: '/pages/mine/mine' });
                    wx.showToast({ title: '登录成功', icon: 'none' })
                  } else {
                    wx.showToast({ title: '登录失败', icon: 'none' })
                  }
                },
              });
            }
          },
        });
        break;
      case "2":
        wx.navigateTo({ url: '/pages/UserLogin/RegisteredLogin/RegisteredLogin' })
        break;
    }
  },
});
