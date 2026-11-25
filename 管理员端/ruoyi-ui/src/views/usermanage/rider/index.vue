<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="姓名" prop="name">
        <el-input v-model="queryParams.name" placeholder="请输入姓名" clearable @keyup.enter.native="handleQuery"/>
      </el-form-item>
      <el-form-item label="手机号码" prop="phone">
        <el-input v-model="queryParams.phone" placeholder="请输入手机号码" clearable @keyup.enter.native="handleQuery"/>
      </el-form-item>
      <el-form-item label="学号" prop="identificationStuNumber">
        <el-input v-model="queryParams.identificationStuNumber" placeholder="请输入学号" clearable @keyup.enter.native="handleQuery"/>
      </el-form-item>
      <el-form-item label="认证状态" prop="authStatus">
        <el-select v-model="queryParams.authStatus" placeholder="请选择" clearable>
          <el-option label="待审核" value="审核中"></el-option>
          <el-option label="已通过" value="已认证"></el-option>
          <el-option label="已拒绝" value="审核失败"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="warning" plain icon="el-icon-download" size="mini" @click="handleExport" v-hasPermi="['usermanage:rider:export']">导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="riderList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center"/>
      <el-table-column label="骑手ID" align="center" prop="riderId" width="70"/>
      <el-table-column label="用户名" align="center" prop="username" show-overflow-tooltip/>
      <el-table-column label="姓名" align="center" prop="name" show-overflow-tooltip/>
      <el-table-column label="手机号码" align="center" prop="phone" width="120" show-overflow-tooltip/>
      <el-table-column label="信用分" align="center" prop="scores" width="70"/>
      <el-table-column label="学号" align="center" prop="identificationStuNumber" show-overflow-tooltip/>
      <el-table-column label="学生证" align="center" width="80">
        <template slot-scope="scope">
          <div v-for="(url, i) in parseImageArray(scope.row.identificationStuImageUrl)" :key="i">
            <image-preview :src="url" :width="40" :height="40"/>
          </div>
        </template>
      </el-table-column>
      <el-table-column label="身份证号" align="center" prop="identificationCardNumber" show-overflow-tooltip/>
      <el-table-column label="身份证" align="center" width="80">
        <template slot-scope="scope">
          <div v-for="(url, i) in parseImageArray(scope.row.identificationCardImageUrl)" :key="i">
            <image-preview :src="url" :width="40" :height="40"/>
          </div>
        </template>
      </el-table-column>
      <el-table-column label="申请时间" align="center" prop="registrationDate" width="110">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.registrationDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="认证状态" align="center" prop="authStatus" width="90">
        <template slot-scope="scope">
          <el-tag :type="getStatusTagType(scope.row.authStatus)" size="small">{{ getStatusLabel(scope.row.authStatus) }}</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" width="180" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button size="mini" type="text" icon="el-icon-view" @click="handleAudit(scope.row)">查看</el-button>
          <template v-if="scope.row.authStatus === '审核中'">
            <el-button size="mini" type="text" icon="el-icon-check" style="color:#67C23A" @click="handlePass(scope.row)">通过</el-button>
            <el-button size="mini" type="text" icon="el-icon-close" style="color:#F56C6C" @click="handleReject(scope.row)">拒绝</el-button>
          </template>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total>0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList"/>

    <!-- 骑手审核详情弹框 -->
    <el-dialog :visible.sync="auditOpen" width="700px" :show-close="true" custom-class="audit-dialog" append-to-body>
      <div slot="title" class="audit-dialog-title">
        <i class="el-icon-user-solid"></i>
        <span>骑手认证详情</span>
        <el-tag :type="getStatusTagType(auditForm.authStatus)" size="small" style="margin-left:12px">{{ getStatusLabel(auditForm.authStatus) }}</el-tag>
      </div>

      <div class="audit-content">
        <!-- 基本信息卡片 -->
        <div class="info-card">
          <div class="info-card-title"><i class="el-icon-postcard"></i> 基本信息</div>
          <el-row :gutter="20" class="info-row">
            <el-col :span="8"><div class="info-item"><span class="info-label">姓名</span><span class="info-value">{{ auditForm.name || '-' }}</span></div></el-col>
            <el-col :span="8"><div class="info-item"><span class="info-label">手机号码</span><span class="info-value">{{ auditForm.phone || '-' }}</span></div></el-col>
            <el-col :span="8"><div class="info-item"><span class="info-label">信用分</span><span class="info-value">{{ auditForm.scores || '-' }}</span></div></el-col>
          </el-row>
          <el-row :gutter="20" class="info-row">
            <el-col :span="8"><div class="info-item"><span class="info-label">用户名</span><span class="info-value">{{ auditForm.username || '-' }}</span></div></el-col>
            <el-col :span="8"><div class="info-item"><span class="info-label">学号</span><span class="info-value">{{ auditForm.identificationStuNumber || '-' }}</span></div></el-col>
            <el-col :span="8"><div class="info-item"><span class="info-label">申请时间</span><span class="info-value">{{ parseTime(auditForm.registrationDate, '{y}-{m}-{d}') || '-' }}</span></div></el-col>
          </el-row>
          <el-row :gutter="20" class="info-row">
            <el-col :span="12"><div class="info-item"><span class="info-label">身份证号</span><span class="info-value">{{ auditForm.identificationCardNumber || '-' }}</span></div></el-col>
            <el-col :span="12"><div class="info-item"><span class="info-label">电子邮件</span><span class="info-value">{{ auditForm.email || '-' }}</span></div></el-col>
          </el-row>
        </div>

        <!-- 证件照片卡片 -->
        <div class="info-card">
          <div class="info-card-title"><i class="el-icon-picture-outline"></i> 证件材料</div>
          <el-row :gutter="24">
            <el-col :span="12">
              <div class="cert-section">
                <div class="cert-label">学生证</div>
                <div class="cert-images" v-if="parseImageArray(auditForm.identificationStuImageUrl).length">
                  <div class="cert-img-wrapper" v-for="(url, i) in parseImageArray(auditForm.identificationStuImageUrl)" :key="'stu'+i">
                    <el-image :src="url" :preview-src-list="parseImageArray(auditForm.identificationStuImageUrl)" fit="cover" class="cert-img"/>
                  </div>
                </div>
                <div class="cert-empty" v-else>暂无图片</div>
              </div>
            </el-col>
            <el-col :span="12">
              <div class="cert-section">
                <div class="cert-label">身份证</div>
                <div class="cert-images" v-if="parseImageArray(auditForm.identificationCardImageUrl).length">
                  <div class="cert-img-wrapper" v-for="(url, i) in parseImageArray(auditForm.identificationCardImageUrl)" :key="'card'+i">
                    <el-image :src="url" :preview-src-list="parseImageArray(auditForm.identificationCardImageUrl)" fit="cover" class="cert-img"/>
                  </div>
                </div>
                <div class="cert-empty" v-else>暂无图片</div>
              </div>
            </el-col>
          </el-row>
        </div>
      </div>

      <div slot="footer" class="audit-footer" v-if="auditForm.authStatus === '审核中'">
        <el-button @click="auditOpen = false">取消</el-button>
        <el-button type="danger" icon="el-icon-close" @click="handleReject(auditForm)">拒绝申请</el-button>
        <el-button type="success" icon="el-icon-check" @click="handlePass(auditForm)">通过认证</el-button>
      </div>
      <div slot="footer" v-else>
        <el-button @click="auditOpen = false">关闭</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listRider, getRider, delRider, updateRider } from "@/api/usermanage/rider";

export default {
  name: "Rider",
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      riderList: [],
      auditOpen: false,
      auditForm: {},
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        name: null,
        phone: null,
        identificationStuNumber: null,
        identificationCardNumber: null,
        authStatus: null
      },
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getStatusTagType(status) {
      switch (status) {
        case "审核失败": return 'danger';
        case "已认证": return 'success';
        case "审核中": return 'warning';
        default: return 'info';
      }
    },
    getStatusLabel(status) {
      switch (status) {
        case "审核中": return '待审核';
        case "审核失败": return '已拒绝';
        case "已认证": return '已通过';
        default: return status || '-';
      }
    },
    getList() {
      this.loading = true;
      listRider(this.queryParams).then(response => {
        this.riderList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    parseImageArray(imageString) {
      if (!imageString) return [];
      try { return JSON.parse(imageString); } catch (e) { return []; }
    },
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.riderId);
      this.single = selection.length !== 1;
      this.multiple = !selection.length;
    },
    /** 查看审核详情 */
    handleAudit(row) {
      getRider(row.riderId).then(response => {
        this.auditForm = response.data;
        this.auditOpen = true;
      });
    },
    /** 通过认证 */
    handlePass(row) {
      this.$modal.confirm('确认通过骑手"' + row.name + '"的认证申请？').then(() => {
        return updateRider({ riderId: row.riderId, authStatus: '已认证' });
      }).then(() => {
        this.$modal.msgSuccess("已通过认证");
        this.auditOpen = false;
        this.getList();
      }).catch(() => {});
    },
    /** 拒绝认证 */
    handleReject(row) {
      this.$modal.confirm('确认拒绝骑手"' + row.name + '"的认证申请？').then(() => {
        return updateRider({ riderId: row.riderId, authStatus: '审核失败' });
      }).then(() => {
        this.$modal.msgSuccess("已拒绝");
        this.auditOpen = false;
        this.getList();
      }).catch(() => {});
    },
    handleExport() {
      this.download('usermanage/rider/export', { ...this.queryParams }, `rider_${new Date().getTime()}.xlsx`);
    }
  }
};
</script>

<style scoped lang="scss">
/* 审核弹框 */
::v-deep .audit-dialog {
  border-radius: 8px;
  .el-dialog__header {
    padding: 16px 20px;
    border-bottom: 1px solid #f0f0f0;
    background: #fafafa;
    border-radius: 8px 8px 0 0;
  }
  .el-dialog__body {
    padding: 0;
  }
  .el-dialog__footer {
    border-top: 1px solid #f0f0f0;
    padding: 14px 20px;
  }
}

.audit-dialog-title {
  display: flex;
  align-items: center;
  font-size: 16px;
  font-weight: 600;
  color: #303133;
  i {
    font-size: 20px;
    color: #409EFF;
    margin-right: 8px;
  }
}

.audit-content {
  padding: 20px;
  max-height: 65vh;
  overflow-y: auto;
}

.info-card {
  background: #fff;
  border: 1px solid #ebeef5;
  border-radius: 6px;
  padding: 18px 20px;
  margin-bottom: 16px;

  &:last-child {
    margin-bottom: 0;
  }
}

.info-card-title {
  font-size: 15px;
  font-weight: 600;
  color: #303133;
  margin-bottom: 16px;
  padding-bottom: 10px;
  border-bottom: 1px solid #f0f2f5;
  i {
    margin-right: 6px;
    color: #409EFF;
  }
}

.info-row {
  margin-bottom: 12px;
  &:last-child {
    margin-bottom: 0;
  }
}

.info-item {
  display: flex;
  flex-direction: column;
}

.info-label {
  font-size: 12px;
  color: #909399;
  margin-bottom: 4px;
}

.info-value {
  font-size: 14px;
  color: #303133;
  font-weight: 500;
}

.cert-section {
  text-align: center;
}

.cert-label {
  font-size: 13px;
  color: #606266;
  font-weight: 500;
  margin-bottom: 10px;
}

.cert-images {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  justify-content: center;
}

.cert-img-wrapper {
  border-radius: 6px;
  overflow: hidden;
  border: 1px solid #ebeef5;
  transition: box-shadow .2s;
  &:hover {
    box-shadow: 0 2px 12px rgba(0,0,0,.12);
  }
}

.cert-img {
  width: 120px;
  height: 90px;
  display: block;
  cursor: pointer;
}

.cert-empty {
  color: #c0c4cc;
  font-size: 13px;
  padding: 30px 0;
  border: 1px dashed #dcdfe6;
  border-radius: 6px;
}

.audit-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}
</style>
