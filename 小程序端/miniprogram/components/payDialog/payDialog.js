Component({
  properties: {
    show: { type: Boolean, value: false },
    amount: { type: String, value: '' },
    title: { type: String, value: '请输入支付密码' }
  },
  data: {
    password: '',
    status: 'input', // input | loading | success | fail
    failMsg: ''
  },
  observers: {
    'show': function(val) {
      if (val) {
        this.setData({ password: '', status: 'input', failMsg: '' });
      }
    }
  },
  methods: {
    onKeyTap(e) {
      if (this.data.password.length >= 6) return;
      const key = e.currentTarget.dataset.key;
      const pwd = this.data.password + key;
      this.setData({ password: pwd });
      if (pwd.length === 6) {
        this.setData({ status: 'loading' });
        this.triggerEvent('confirm', { password: pwd });
      }
    },
    onDelete() {
      if (this.data.password.length === 0) return;
      this.setData({
        password: this.data.password.slice(0, -1)
      });
    },
    onClose() {
      this.setData({ password: '', status: 'input' });
      this.triggerEvent('close');
    },
    onMaskTap() {
      // mask click does nothing to prevent accidental close
    },
    preventBubble() {},
    onForget() {
      this.triggerEvent('forget');
    },
    onRetry() {
      this.setData({ password: '', status: 'input', failMsg: '' });
    },
    // called by parent to show success
    showSuccess() {
      this.setData({ status: 'success' });
      setTimeout(() => {
        this.triggerEvent('success');
      }, 1500);
    },
    // called by parent to show fail
    showFail(msg) {
      this.setData({ status: 'fail', failMsg: msg || '支付失败' });
    },
    // called by parent to show loading
    showLoading() {
      this.setData({ status: 'loading' });
    }
  }
});
