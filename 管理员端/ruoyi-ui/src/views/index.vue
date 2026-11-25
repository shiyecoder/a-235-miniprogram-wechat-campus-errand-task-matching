<template>
  <div class="dashboard-container">
    <!-- 顶部统计卡片 -->
    <el-row :gutter="16" class="panel-group">
      <el-col :xs="12" :sm="6" :lg="6" v-for="(item, index) in statCards" :key="index">
        <el-card class="stat-card" :body-style="{ padding: '20px' }" shadow="hover">
          <div class="stat-card-inner">
            <div class="stat-info">
              <div class="stat-value" :style="{ color: item.color }">{{ item.value }}</div>
              <div class="stat-label">{{ item.label }}</div>
            </div>
            <div class="stat-icon" :style="{ backgroundColor: item.bgColor }">
              <i :class="item.icon" :style="{ color: item.color }"></i>
            </div>
          </div>
          <div class="stat-footer">
            <span class="stat-trend" :style="{ color: item.trendColor }">
              <i :class="item.trendIcon"></i> {{ item.trend }}
            </span>
            <span class="stat-desc">较上月</span>
          </div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 第二行：订单趋势 + 任务分类饼图 -->
    <el-row :gutter="16" class="chart-row">
      <el-col :xs="24" :sm="24" :lg="16">
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span class="chart-title">近7日订单趋势</span>
            <div class="chart-legend">
              <span class="legend-item"><i class="legend-dot" style="background:#409EFF"></i>新增订单</span>
              <span class="legend-item"><i class="legend-dot" style="background:#67C23A"></i>完成订单</span>
            </div>
          </div>
          <div ref="orderTrendChart" class="chart-container" style="height: 320px"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="8">
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span class="chart-title">任务分类占比</span>
          </div>
          <div ref="taskCategoryChart" class="chart-container" style="height: 320px"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 第三行：各校任务量 + 订单状态分布 -->
    <el-row :gutter="16" class="chart-row">
      <el-col :xs="24" :sm="24" :lg="12">
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span class="chart-title">各高校任务发布量</span>
          </div>
          <div ref="universityTaskChart" class="chart-container" style="height: 300px"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="12">
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span class="chart-title">订单状态分布</span>
          </div>
          <div ref="orderStatusChart" class="chart-container" style="height: 300px"></div>
        </el-card>
      </el-col>
    </el-row>

    <!-- 第四行：骑手评分 + 用户注册趋势 -->
    <el-row :gutter="16" class="chart-row">
      <el-col :xs="24" :sm="24" :lg="10">
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span class="chart-title">骑手评分分布</span>
          </div>
          <div ref="riderScoreChart" class="chart-container" style="height: 300px"></div>
        </el-card>
      </el-col>
      <el-col :xs="24" :sm="24" :lg="14">
        <el-card class="chart-card" shadow="hover">
          <div slot="header" class="chart-header">
            <span class="chart-title">近6个月用户增长趋势</span>
          </div>
          <div ref="userGrowthChart" class="chart-container" style="height: 300px"></div>
        </el-card>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import * as echarts from 'echarts'
require('echarts/theme/macarons')

export default {
  name: "Index",
  data() {
    return {
      charts: [],
      statCards: [
        {
          label: '用户总数', value: 128, icon: 'el-icon-user-solid',
          color: '#409EFF', bgColor: '#ecf5ff',
          trend: '+12%', trendColor: '#67C23A', trendIcon: 'el-icon-top'
        },
        {
          label: '任务总数', value: 356, icon: 'el-icon-s-order',
          color: '#67C23A', bgColor: '#f0f9eb',
          trend: '+8%', trendColor: '#67C23A', trendIcon: 'el-icon-top'
        },
        {
          label: '订单总数', value: 289, icon: 'el-icon-s-goods',
          color: '#E6A23C', bgColor: '#fdf6ec',
          trend: '+15%', trendColor: '#67C23A', trendIcon: 'el-icon-top'
        },
        {
          label: '骑手总数', value: 45, icon: 'el-icon-bicycle',
          color: '#F56C6C', bgColor: '#fef0f0',
          trend: '+5%', trendColor: '#67C23A', trendIcon: 'el-icon-top'
        }
      ]
    }
  },
  mounted() {
    this.$nextTick(() => {
      this.initAllCharts()
    })
    this.__resizeHandler = () => {
      this.charts.forEach(c => c && c.resize())
    }
    window.addEventListener('resize', this.__resizeHandler)
  },
  beforeDestroy() {
    window.removeEventListener('resize', this.__resizeHandler)
    this.charts.forEach(c => c && c.dispose())
  },
  methods: {
    initAllCharts() {
      this.initOrderTrend()
      this.initTaskCategory()
      this.initUniversityTask()
      this.initOrderStatus()
      this.initRiderScore()
      this.initUserGrowth()
    },

    initOrderTrend() {
      const chart = echarts.init(this.$refs.orderTrendChart, 'macarons')
      this.charts.push(chart)
      const days = ['4/13', '4/14', '4/15', '4/16', '4/17', '4/18', '4/19']
      chart.setOption({
        tooltip: { trigger: 'axis' },
        grid: { left: '3%', right: '4%', bottom: '3%', top: 30, containLabel: true },
        xAxis: { type: 'category', data: days, boundaryGap: false },
        yAxis: { type: 'value', minInterval: 1 },
        series: [
          {
            name: '新增订单', type: 'line', smooth: true,
            data: [5, 8, 12, 7, 10, 15, 9],
            itemStyle: { color: '#409EFF' },
            areaStyle: { color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: 'rgba(64,158,255,0.3)' },
              { offset: 1, color: 'rgba(64,158,255,0.05)' }
            ])}
          },
          {
            name: '完成订单', type: 'line', smooth: true,
            data: [3, 6, 9, 5, 8, 12, 7],
            itemStyle: { color: '#67C23A' },
            areaStyle: { color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: 'rgba(103,194,58,0.3)' },
              { offset: 1, color: 'rgba(103,194,58,0.05)' }
            ])}
          }
        ]
      })
    },

    initTaskCategory() {
      const chart = echarts.init(this.$refs.taskCategoryChart, 'macarons')
      this.charts.push(chart)
      chart.setOption({
        tooltip: { trigger: 'item', formatter: '{b}: {c} ({d}%)' },
        legend: { orient: 'horizontal', bottom: 0, itemWidth: 10, itemHeight: 10, textStyle: { fontSize: 12 } },
        color: ['#409EFF', '#67C23A', '#E6A23C', '#F56C6C', '#909399', '#5470c6', '#91cc75', '#fac858'],
        series: [{
          type: 'pie', radius: ['40%', '70%'],
          center: ['50%', '45%'],
          avoidLabelOverlap: true,
          label: { show: false },
          emphasis: { label: { show: true, fontSize: 14, fontWeight: 'bold' } },
          data: [
            { value: 68, name: '代拿' },
            { value: 45, name: '代送' },
            { value: 32, name: '打印' },
            { value: 56, name: '代购' },
            { value: 48, name: '跑腿' },
            { value: 38, name: '转卖' },
            { value: 25, name: '失物招领' },
            { value: 44, name: '万能帮助' }
          ]
        }]
      })
    },

    initUniversityTask() {
      const chart = echarts.init(this.$refs.universityTaskChart, 'macarons')
      this.charts.push(chart)
      chart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
        grid: { left: '3%', right: '4%', bottom: '3%', top: 20, containLabel: true },
        xAxis: { type: 'value', minInterval: 1 },
        yAxis: { type: 'category', data: ['武汉理工大学', '华中科技大学', '武汉大学'], axisLabel: { fontSize: 13 } },
        series: [{
          type: 'bar', barWidth: 24,
          data: [
            { value: 89, itemStyle: { color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
              { offset: 0, color: '#5470c6' }, { offset: 1, color: '#91c7f7' }
            ])}},
            { value: 112, itemStyle: { color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
              { offset: 0, color: '#67C23A' }, { offset: 1, color: '#b7eb8f' }
            ])}},
            { value: 155, itemStyle: { color: new echarts.graphic.LinearGradient(0, 0, 1, 0, [
              { offset: 0, color: '#409EFF' }, { offset: 1, color: '#a0d2ff' }
            ])}}
          ],
          label: { show: true, position: 'right', fontWeight: 'bold' }
        }]
      })
    },

    initOrderStatus() {
      const chart = echarts.init(this.$refs.orderStatusChart, 'macarons')
      this.charts.push(chart)
      chart.setOption({
        tooltip: { trigger: 'item', formatter: '{b}: {c}单 ({d}%)' },
        color: ['#E6A23C', '#409EFF', '#67C23A', '#F56C6C'],
        series: [{
          type: 'pie', radius: '65%',
          center: ['50%', '50%'],
          data: [
            { value: 42, name: '待收货' },
            { value: 35, name: '已送达' },
            { value: 168, name: '已完成' },
            { value: 12, name: '售后中' }
          ],
          label: { formatter: '{b}\n{c}单', lineHeight: 18 },
          emphasis: { itemStyle: { shadowBlur: 10, shadowOffsetX: 0, shadowColor: 'rgba(0,0,0,0.2)' } }
        }]
      })
    },

    initRiderScore() {
      const chart = echarts.init(this.$refs.riderScoreChart, 'macarons')
      this.charts.push(chart)
      chart.setOption({
        tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
        grid: { left: '3%', right: '4%', bottom: '3%', top: 20, containLabel: true },
        xAxis: { type: 'category', data: ['60-69', '70-79', '80-89', '90-100'], axisLabel: { fontSize: 12 } },
        yAxis: { type: 'value', minInterval: 1, name: '人数' },
        series: [{
          type: 'bar', barWidth: 36,
          data: [
            { value: 3, itemStyle: { color: '#F56C6C' } },
            { value: 8, itemStyle: { color: '#E6A23C' } },
            { value: 18, itemStyle: { color: '#409EFF' } },
            { value: 16, itemStyle: { color: '#67C23A' } }
          ],
          label: { show: true, position: 'top', fontWeight: 'bold' }
        }]
      })
    },

    initUserGrowth() {
      const chart = echarts.init(this.$refs.userGrowthChart, 'macarons')
      this.charts.push(chart)
      const months = ['2024-11', '2024-12', '2025-01', '2025-02', '2025-03', '2025-04']
      chart.setOption({
        tooltip: { trigger: 'axis' },
        grid: { left: '3%', right: '4%', bottom: '3%', top: 40, containLabel: true },
        legend: { data: ['新增用户', '累计用户'], top: 0 },
        xAxis: { type: 'category', data: months, boundaryGap: true },
        yAxis: [
          { type: 'value', name: '新增', minInterval: 1 },
          { type: 'value', name: '累计', minInterval: 1 }
        ],
        series: [
          {
            name: '新增用户', type: 'bar', barWidth: 20,
            data: [15, 22, 18, 25, 20, 28],
            itemStyle: { color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
              { offset: 0, color: '#409EFF' }, { offset: 1, color: '#a0d2ff' }
            ])}
          },
          {
            name: '累计用户', type: 'line', smooth: true, yAxisIndex: 1,
            data: [15, 37, 55, 80, 100, 128],
            itemStyle: { color: '#F56C6C' },
            lineStyle: { width: 2 }
          }
        ]
      })
    }
  }
}
</script>

<style scoped lang="scss">
.dashboard-container {
  padding: 16px;
  background: #f0f2f5;
  min-height: calc(100vh - 84px);
}

.panel-group {
  margin-bottom: 16px;
}

.stat-card {
  border-radius: 8px;
  transition: transform 0.3s;
  &:hover { transform: translateY(-2px); }
  .stat-card-inner {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }
  .stat-value {
    font-size: 28px;
    font-weight: 700;
    line-height: 1;
  }
  .stat-label {
    font-size: 14px;
    color: #909399;
    margin-top: 8px;
  }
  .stat-icon {
    width: 52px;
    height: 52px;
    border-radius: 12px;
    display: flex;
    align-items: center;
    justify-content: center;
    i { font-size: 26px; }
  }
  .stat-footer {
    margin-top: 14px;
    padding-top: 12px;
    border-top: 1px solid #f0f0f0;
    font-size: 13px;
    color: #909399;
    .stat-trend {
      font-weight: 600;
      margin-right: 6px;
    }
  }
}

.chart-row { margin-bottom: 16px; }

.chart-card {
  border-radius: 8px;
  .chart-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
  }
  .chart-title {
    font-size: 16px;
    font-weight: 600;
    color: #303133;
  }
  .chart-legend {
    display: flex;
    gap: 16px;
    font-size: 13px;
    color: #606266;
    .legend-item {
      display: flex;
      align-items: center;
      gap: 4px;
    }
    .legend-dot {
      width: 8px;
      height: 8px;
      border-radius: 50%;
      display: inline-block;
    }
  }
}

.chart-container { width: 100%; }

@media (max-width: 768px) {
  .stat-card .stat-value { font-size: 22px; }
  .stat-card .stat-icon { width: 40px; height: 40px; i { font-size: 20px; } }
}
</style>
