Page({
  data: {
    mode: 'set', // set | update
    step: 1,     // set: 1=输入, 2=确认; update: 1=旧密码, 2=新密码, 3=确认
    currentPwd: '',
    firstPwd: '',
    oldPwd: '',
    stepTitle: '',
    stepDesc: ''
  },

  onLoad(options) {
    const mode = options.mode || 'set';
    this.setData({ mode });
    this.updateStepInfo();
  },

  updateStepInfo() {
    const { mode, step } = this.data;
    let title = '', desc = '';
    if (mode === 'set') {
      if (step === 1) { title = '设置支付密码'; desc = '请输入6位数字支付密码'; }
      else { title = '确认支付密码'; desc = '请再次输入支付密码'; }
    } else {
      if (step === 1) { title = '验证原密码'; desc = '请输入原支付密码'; }
      else if (step === 2) { title = '设置新密码'; desc = '请输入6位数字新密码'; }
      else { title = '确认新密码'; desc = '请再次输入新密码'; }
    }
    this.setData({ stepTitle: title, stepDesc: desc });
  },

  onKeyTap(e) {
    if (this.data.currentPwd.length >= 6) return;
    const key = e.currentTarget.dataset.key;
    const pwd = this.data.currentPwd + key;
    this.setData({ currentPwd: pwd });
    if (pwd.length === 6) {
      setTimeout(() => this.handleStepComplete(pwd), 200);
    }
  },

  onDelete() {
    if (this.data.currentPwd.length === 0) return;
    this.setData({ currentPwd: this.data.currentPwd.slice(0, -1) });
  },

  handleStepComplete(pwd) {
    const { mode, step } = this.data;
    if (mode === 'set') {
      if (step === 1) {
        this.setData({ firstPwd: pwd, step: 2, currentPwd: '' });
        this.updateStepInfo();
      } else {
        if (pwd !== this.data.firstPwd) {
          wx.showToast({ title: '两次密码不一致', icon: 'none' });
          this.setData({ currentPwd: '' });
          return;
        }
        this.submitSetPassword(pwd);
      }
    } else {
      if (step === 1) {
        this.setData({ oldPwd: pwd, step: 2, currentPwd: '' });
        this.updateStepInfo();
      } else if (step === 2) {
        this.setData({ firstPwd: pwd, step: 3, currentPwd: '' });
        this.updateStepInfo();
      } else {
        if (pwd !== this.data.firstPwd) {
          wx.showToast({ title: '两次密码不一致', icon: 'none' });
          this.setData({ currentPwd: '' });
          return;
        }
        this.submitUpdatePassword(this.data.oldPwd, pwd);
      }
    }
  },

  submitSetPassword(password) {
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: globalUrl + '/user/payPassword/set',
      method: 'POST',
      header: { 'token': userInfo.token, 'content-type': 'application/json' },
      data: { password: password },
      success: (res) => {
        if (res.data.code === 200) {
          wx.showToast({ title: '设置成功', icon: 'success' });
          setTimeout(() => wx.navigateBack(), 1500);
        } else {
          wx.showToast({ title: res.data.msg || '设置失败', icon: 'none' });
          this.setData({ currentPwd: '', step: 1, firstPwd: '' });
          this.updateStepInfo();
        }
      }
    });
  },

  submitUpdatePassword(oldPassword, newPassword) {
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    const userInfo = wx.getStorageSync('UserData');
    wx.request({
      url: globalUrl + '/user/payPassword/update',
      method: 'POST',
      header: { 'token': userInfo.token, 'content-type': 'application/json' },
      data: { oldPassword: oldPassword, newPassword: newPassword },
      success: (res) => {
        if (res.data.code === 200) {
          wx.showToast({ title: '修改成功', icon: 'success' });
          setTimeout(() => wx.navigateBack(), 1500);
        } else {
          wx.showToast({ title: res.data.msg || '修改失败', icon: 'none' });
          this.setData({ currentPwd: '', step: 1, firstPwd: '', oldPwd: '' });
          this.updateStepInfo();
        }
      }
    });
  }
});
