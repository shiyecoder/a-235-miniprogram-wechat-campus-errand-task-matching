Page({
  data: {
    statusBarHeight: 0,
    MenuButtonHeight: 0,
    sumHeight: 0,
    rowHeight: 0,
    activeTab: 'myCampus',
    university: '',

    // 我的校园 - 校园互助列表
    helpList: [],

    // 校园任务
    taskList: [],

    // 我的周边 - 高校校区
    collegeList: [],
  },

  switchTab(event) {
    const tab = event.currentTarget.dataset.tab;
    this.setData({ activeTab: tab });
    if (tab === 'myCampus' && this.data.helpList.length === 0) {
      this.loadHelpList();
    } else if (tab === 'campusTask' && this.data.taskList.length === 0) {
      this.loadTaskList();
    } else if (tab === 'mySurroundings' && this.data.collegeList.length === 0) {
      this.loadCollegeList();
    }
  },

  // ========== 我的校园：加载校园互助数据 ==========
  loadHelpList() {
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    wx.request({
      url: globalUrl + '/user/getStudentHelp/list',
      method: 'GET',
      success: (res) => {
        if (res.data.code === 200) {
          this.setData({ helpList: res.data.data || [] });
        }
      }
    });
  },

  // 点击互助卡片 → 跳到详情
  toHelpDetail(e) {
    const id = e.currentTarget.dataset.id;
    const userInfo = wx.getStorageSync('UserData');
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    if (!userInfo || !userInfo.token) {
      wx.navigateTo({ url: '/pages/allSquare/details/details?id=' + id });
      return;
    }
    wx.request({
      url: globalUrl + '/user/getStudentHelp/isMySelf?id=' + id,
      method: 'GET',
      header: { 'token': userInfo.token },
      success: (response) => {
        if (response.data.code === 200) {
          wx.navigateTo({ url: '/pages/allSquare/details/details?id=' + id });
        } else if (response.data.code === 201) {
          wx.navigateTo({ url: '/pages/myStudentHelpRoom/myStudenHelpDetails/MyTaskDetails?id=' + id });
        }
      }
    });
  },

  // 预览图片
  previewHelpImage(e) {
    const url = e.currentTarget.dataset.src;
    if (url) {
      wx.previewImage({ current: url, urls: [url] });
    }
  },

  // ========== 发布动态：跳转到已有的发布页面 ==========
  goPublish(e) {
    const type = e.currentTarget.dataset.type;
    const pages = {
      resell: '/pages/functionalColumns/publishTaskReSell/publishTaskReSell?id=6',
      lost: '/pages/functionalColumns/publishTaskLostFound/publishTaskLostFound?id=7',
      help: '/pages/functionalColumns/publishTaskAllHelp/publishTaskAllHelp?id=8',
    };
    wx.navigateTo({ url: pages[type] || pages.help });
  },

  // ========== 校园任务：加载任务列表 ==========
  loadTaskList() {
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    const userInfo = wx.getStorageSync('UserData');
    if (!userInfo || !userInfo.token) {
      wx.showToast({ title: '请先登录', icon: 'none' });
      return;
    }
    wx.request({
      url: globalUrl + '/user/task/list',
      method: 'GET',
      header: { 'token': userInfo.token },
      data: { categoryId: 2 },
      success: (res) => {
        if (res.data.code === 200) {
          this.setData({ taskList: res.data.data || [] });
        }
      }
    });
  },

  // 点击任务 → 跳到任务详情
  toTaskDetail(e) {
    const task = e.currentTarget.dataset.task;
    wx.setStorageSync('task', task);
    const userInfo = wx.getStorageSync('UserData');
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    wx.request({
      url: globalUrl + '/user/task/isCurrentUser',
      method: 'GET',
      header: { 'token': userInfo.token },
      data: { taskid: task.taskId },
      success: (response) => {
        if (response.data.code === 200) {
          wx.navigateTo({ url: '/pages/taskDetails/taskDetails' });
        } else if (response.data.code === 201) {
          wx.navigateTo({ url: '/pages/myTasksRoom/MyTaskDetails/MyTaskDetails' });
        }
      }
    });
  },

  // ========== 我的周边：加载高校校区数据 ==========
  loadCollegeList() {
    const app = getApp();
    const globalUrl = app.globalData.globalUrl;
    wx.request({
      url: globalUrl + '/user/college/getCollegeList',
      method: 'GET',
      success: (res) => {
        if (res.data.code === 200) {
          this.setData({ collegeList: res.data.data || [] });
        }
      }
    });
  },

  // ========== 生命周期 ==========
  onReady() {
    const rect = wx.getMenuButtonBoundingClientRect();
    const { top, height } = rect;
    wx.getSystemInfo({
      success: (res) => {
        this.setData({
          statusBarHeight: res.statusBarHeight,
          MenuButtonHeight: (top - res.statusBarHeight) * 2 + height,
          rowHeight: (res.statusBarHeight + (top - res.statusBarHeight) * 2 + height) / 3,
          sumHeight: (res.statusBarHeight + (top - res.statusBarHeight) * 2 + height) + (res.statusBarHeight + (top - res.statusBarHeight) * 2 + height) / 3
        });
      }
    });
  },

  onLoad() {
    this.loadHelpList();
  },

  onShow() {
    const university = wx.getStorageSync('university');
    this.setData({ university: university });
    // 每次显示时刷新当前tab数据
    if (this.data.activeTab === 'myCampus') {
      this.loadHelpList();
    } else if (this.data.activeTab === 'campusTask') {
      this.loadTaskList();
    }
  },

  selectCollegeLogin() {
    const app = getApp();
    const islogin = app.globalData.islogin;
    if (islogin) {
      this.chooseCollege();
    } else {
      wx.showToast({ title: '请先登录', icon: 'none' });
    }
  },

  chooseCollege() {
    wx.navigateTo({ url: '/pages/universitySelect/universitySelect' });
  },
});
