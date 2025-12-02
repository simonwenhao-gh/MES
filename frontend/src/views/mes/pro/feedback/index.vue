<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="工单编号" prop="workorderCode">
        <el-input
          v-model="queryParams.workorderCode"
          placeholder="请输入工单编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="报工人" prop="userName">
        <el-input
          v-model="queryParams.userName"
          placeholder="请输入报工人"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="报工时间">
        <el-date-picker
          v-model="dateRange"
          style="width: 240px"
          value-format="yyyy-MM-dd"
          type="daterange"
          range-separator="-"
          start-placeholder="开始日期"
          end-placeholder="结束日期"
        ></el-date-picker>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['mes:pro:profeedback:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
          v-hasPermi="['mes:pro:profeedback:edit']"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['mes:pro:profeedback:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['mes:pro:profeedback:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="feedbackList" row-key="recordId" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="报工单编号" align="center" prop="feedbackCode" width="150" :show-overflow-tooltip="true"/>
      <el-table-column label="工单编号" align="center" prop="workorderCode" width="150" :show-overflow-tooltip="true"/>
      <el-table-column label="工序名称" align="center" prop="processName" width="120" :show-overflow-tooltip="true"/>
      <el-table-column label="产品编码" align="center" prop="itemCode" width="120" :show-overflow-tooltip="true"/>
      <el-table-column label="产品名称" align="center" prop="itemName" width="150" :show-overflow-tooltip="true"/>
      <el-table-column label="报工数量" align="center" prop="quantityFeedback" width="100"/>
      <el-table-column label="合格数量" align="center" prop="quantityQualified" width="100"/>
      <el-table-column label="不合格数量" align="center" prop="quantityUnquanlified" width="100"/>
      <el-table-column label="待检数量" align="center" prop="quantityUncheck" width="100"/>
      <el-table-column label="报工人" align="center" prop="nickName" width="100"/>
      <el-table-column label="报工时间" align="center" prop="feedbackTime" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.feedbackTime, '{y}-{m}-{d} {h}:{i}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.mes_order_status" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="180">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:pro:profeedback:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:pro:profeedback:remove']"
          >删除</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-finished"
            @click="handleConfirm(scope.row)"
            v-hasPermi="['mes:pro:profeedback:edit']"
            v-if="scope.row.status !== 'CONFIRMED'"
          >确认</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改生产报工记录对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <!-- 第一行：报工类型 + 生产工单 -->
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="报工类型" prop="feedbackType">
              <el-select v-model="form.feedbackType" placeholder="请选择报工类型" style="width: 100%">
                <el-option label="入库报工" value="STORAGE"></el-option>
                <el-option label="生产报工" value="PRODUCTION"></el-option>
                <el-option label="返工报工" value="REWORK"></el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="生产工单" prop="workorderCode">
              <el-input v-model="form.workorderCode" placeholder="请选择生产工单" readonly>
                <el-button slot="append" icon="el-icon-search" @click="handleWorkorderSelect"></el-button>
              </el-input>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第二行：生产任务 -->
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="生产任务" prop="taskCode">
              <el-input v-model="form.taskCode" placeholder="请选择生产任务" readonly>
                <el-button slot="append" icon="el-icon-search" @click="handleTaskSelect"></el-button>
              </el-input>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第三行：产品编码 + 产品名称 + 单位 -->
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="产品编码">
              <el-input :value="form.itemCode || '无'" readonly />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="产品名称">
              <el-input :value="form.itemName || '无'" readonly />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="单位">
              <el-input :value="form.unitOfMeasure || '无'" readonly />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第四行：规格型号 -->
        <el-row :gutter="20">
          <el-col :span="24">
            <el-form-item label="规格型号">
              <el-input :value="form.specification || '无'" type="textarea" :rows="2" readonly />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第五行：报工数量（新增时）或 报工数量+合格品数量+不良品数量（修改时） -->
        <el-row :gutter="20">
          <el-col :span="form.recordId != null ? 8 : 12">
            <el-form-item label="报工数量">
              <el-input-number
                v-model="form.quantityFeedback"
                :min="0"
                :precision="0"
                controls-position="right"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <!-- 仅修改时显示合格品数量和不良品数量 -->
          <el-col :span="8" v-if="form.recordId != null">
            <el-form-item label="合格品数量">
              <el-input-number
                v-model="form.quantityQualified"
                :min="0"
                :precision="0"
                controls-position="right"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
          <el-col :span="8" v-if="form.recordId != null">
            <el-form-item label="不良品数量">
              <el-input-number
                v-model="form.quantityUnquanlified"
                :min="0"
                :precision="0"
                controls-position="right"
                style="width: 100%"
              />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第六行：报工人 + 报工时间 -->
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="报工人" prop="nickName">
              <el-input v-model="form.nickName" placeholder="请选择报工人员" readonly>
                <el-button slot="append" icon="el-icon-search" @click="handleUserSelect"></el-button>
              </el-input>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="报工时间" prop="feedbackTime">
              <el-date-picker
                clearable
                v-model="form.feedbackTime"
                type="datetime"
                value-format="yyyy-MM-dd HH:mm:ss"
                placeholder="请选择报工时间"
                style="width: 100%">
              </el-date-picker>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第七行：审核人 -->
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="审核人">
              <el-input v-model="form.recordNick" placeholder="请选择审核人员" readonly>
                <el-button slot="append" icon="el-icon-search" @click="handleAuditorSelect"></el-button>
              </el-input>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 第八行：备注 -->
        <el-row :gutter="20">
          <el-col :span="24">
            <el-form-item label="备注">
              <el-input v-model="form.remark" type="textarea" :rows="3" placeholder="请输入内容" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">
          {{ form.recordId != null ? '修改完成' : '保存' }}
        </el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 生产工单选择对话框 -->
    <el-dialog title="选择生产工单" :visible.sync="workorderSelectOpen" width="1000px" append-to-body>
      <el-table :data="workorderList" @row-click="handleWorkorderRowClick" highlight-current-row>
        <el-table-column type="radio" width="55" align="center">
          <template slot-scope="scope">
            <el-radio :label="scope.row.workorderId" v-model="selectedWorkorderId">&nbsp;</el-radio>
          </template>
        </el-table-column>
        <el-table-column label="工单编号" prop="workorderCode" width="150" />
        <el-table-column label="工单名称" prop="workorderName" width="200" />
        <el-table-column label="产品编码" prop="itemCode" width="150" />
        <el-table-column label="产品名称" prop="itemName" width="200" />
        <el-table-column label="数量" prop="quantity" width="100" />
      </el-table>
      <pagination
        v-show="workorderTotal>0"
        :total="workorderTotal"
        :page.sync="workorderQueryParams.pageNum"
        :limit.sync="workorderQueryParams.pageSize"
        @pagination="getWorkorderList"
      />
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="confirmWorkorderSelection">确 定</el-button>
        <el-button @click="workorderSelectOpen = false">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 生产工序选择对话框 -->
    <el-dialog title="选择生产工序" :visible.sync="processSelectOpen" width="800px" append-to-body>
      <el-table :data="processList" @row-click="handleProcessRowClick" highlight-current-row>
        <el-table-column label="工序编码" prop="processCode" width="150" />
        <el-table-column label="工序名称" prop="processName" width="200" />
        <el-table-column label="工作站编号" prop="workstationCode" width="150" />
        <el-table-column label="工作站名称" prop="workstationName" width="200" />
      </el-table>
    </el-dialog>

    <!-- 生产任务选择对话框 -->
    <el-dialog title="选择生产任务" :visible.sync="taskSelectOpen" width="1000px" append-to-body>
      <el-table :data="taskList" @row-click="handleTaskRowClick" highlight-current-row>
        <el-table-column type="radio" width="55" align="center">
          <template slot-scope="scope">
            <el-radio :label="scope.row.id || scope.row.taskId" v-model="selectedTaskId">&nbsp;</el-radio>
          </template>
        </el-table-column>
        <el-table-column label="任务编号" prop="taskCode" width="150" />
        <el-table-column label="任务名称" prop="taskName" width="200" />
        <el-table-column label="工作站" prop="workstationName" width="150" />
        <el-table-column label="排产数量" prop="quantity" width="100" />
        <el-table-column label="已生产" prop="quantityProduced" width="100" />
      </el-table>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="confirmTaskSelection">确 定</el-button>
        <el-button @click="taskSelectOpen = false">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 报工人/审核人选择对话框 -->
    <el-dialog :title="isSelectingAuditor ? '选择审核人' : '选择报工人'" :visible.sync="userSelectOpen" width="800px" append-to-body>
      <el-form :model="userQueryParams" :inline="true">
        <el-form-item label="用户名">
          <el-input v-model="userQueryParams.userName" placeholder="请输入用户名" clearable style="width: 200px" />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" @click="getUserList">搜索</el-button>
        </el-form-item>
      </el-form>
      <el-table :data="userList" @row-click="isSelectingAuditor ? handleAuditorRowClick : handleUserRowClick" highlight-current-row>
        <el-table-column type="radio" width="55" align="center">
          <template slot-scope="scope">
            <el-radio :label="scope.row.userId" v-model="selectedUserId">&nbsp;</el-radio>
          </template>
        </el-table-column>
        <el-table-column label="用户名" prop="userName" width="150" />
        <el-table-column label="昵称" prop="nickName" width="150" />
        <el-table-column label="部门" prop="dept.deptName" width="200" />
      </el-table>
      <pagination
        v-show="userTotal>0"
        :total="userTotal"
        :page.sync="userQueryParams.pageNum"
        :limit.sync="userQueryParams.pageSize"
        @pagination="getUserList"
      />
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="confirmUserSelection">确 定</el-button>
        <el-button @click="userSelectOpen = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listFeedback, getFeedback, delFeedback, addFeedback, updateFeedback, execute } from "@/api/mes/pro/feedback";
import { listWorkorder } from "@/api/mes/pro/workorder";
import { listRouteProcess } from "@/api/mes/pro/proroute";
import { listProtask } from "@/api/mes/pro/protask";
import { listUser } from "@/api/system/user";

export default {
  name: "ProFeedback",
  dicts: ['mes_order_status'],
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      // 生产报工记录表格数据
      feedbackList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 日期范围
      dateRange: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        workorderCode: null,
        userName: null,
        feedbackTime: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        feedbackType: [
          { required: true, message: "报工类型不能为空", trigger: "change" }
        ],
        workorderCode: [
          { required: true, message: "生产工单不能为空", trigger: "blur" }
        ],
        taskCode: [
          { required: true, message: "生产任务不能为空", trigger: "blur" }
        ],
        nickName: [
          { required: true, message: "报工人不能为空", trigger: "blur" }
        ],
        feedbackTime: [
          { required: true, message: "报工时间不能为空", trigger: "blur" }
        ]
      },
      // 工单选择相关
      workorderSelectOpen: false,
      workorderList: [],
      workorderTotal: 0,
      workorderQueryParams: {
        pageNum: 1,
        pageSize: 10,
        status: 'CONFIRMED'
      },
      // 工序选择相关
      processSelectOpen: false,
      processList: [],
      // 任务选择相关
      taskSelectOpen: false,
      taskList: [],
      // 用户选择相关
      userSelectOpen: false,
      userList: [],
      userTotal: 0,
      userQueryParams: {
        pageNum: 1,
        pageSize: 10,
        userName: null
      },
      // 是否正在选择审核人
      isSelectingAuditor: false,
      // 选中的ID（用于单选框显示）
      selectedWorkorderId: null,
      selectedTaskId: null,
      selectedUserId: null
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询生产报工记录列表 */
    getList() {
      this.loading = true;
      listFeedback(this.addDateRange(this.queryParams, this.dateRange)).then(response => {
        this.feedbackList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        recordId: null,
        feedbackType: null,
        feedbackCode: null,
        workstationId: null,
        workstationCode: null,
        workstationName: null,
        workorderId: null,
        workorderCode: null,
        workorderName: null,
        routeId: null,
        routeCode: null,
        processId: null,
        processCode: null,
        processName: null,
        taskId: null,
        taskCode: null,
        itemId: null,
        itemCode: null,
        itemName: null,
        unitOfMeasure: null,
        specification: null,
        quantity: null,
        quantityFeedback: 0,
        quantityQualified: 0,
        quantityUnquanlified: 0,
        quantityUncheck: 0,
        userName: null,
        nickName: null,
        feedbackChannel: null,
        feedbackTime: null,
        recordUser: null,
        recordNick: null,
        status: null,
        remark: null
      };
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.dateRange = [];
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.recordId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加生产报工记录";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const recordId = row.recordId || this.ids[0]
      if (!recordId) {
        this.$modal.msgError("请选择要修改的报工记录");
        return;
      }
      getFeedback(recordId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改生产报工记录";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.recordId != null) {
            updateFeedback(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addFeedback(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const recordIds = row.recordId || this.ids
      if (!recordIds || (Array.isArray(recordIds) && recordIds.length === 0)) {
        this.$modal.msgError("请选择要删除的报工记录");
        return;
      }
      this.$modal.confirm('是否确认删除生产报工记录编号为"' + recordIds + '"的数据项？').then(function() {
        return delFeedback(recordIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 确认报工按钮操作 */
    handleConfirm(row) {
      this.$modal.confirm('是否确认该报工记录？').then(() => {
        return execute(row.recordId);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("确认成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('mes/pro/profeedback/export', {
        ...this.queryParams
      }, `profeedback_${new Date().getTime()}.xlsx`)
    },

    /** 选择生产工单 */
    handleWorkorderSelect() {
      this.workorderSelectOpen = true;
      this.getWorkorderList();
    },
    /** 查询生产工单列表 */
    getWorkorderList() {
      listWorkorder(this.workorderQueryParams).then(response => {
        this.workorderList = response.rows;
        this.workorderTotal = response.total;
      });
    },
    /** 工单行点击事件 */
    handleWorkorderRowClick(row) {
      this.selectedWorkorderId = row.workorderId;
    },
    /** 确认工单选择 */
    confirmWorkorderSelection() {
      if (!this.selectedWorkorderId) {
        this.$modal.msgWarning("请选择一个生产工单");
        return;
      }
      const selectedRow = this.workorderList.find(item => item.workorderId === this.selectedWorkorderId);
      if (selectedRow) {
        this.form.workorderId = selectedRow.workorderId;
        this.form.workorderCode = selectedRow.workorderCode;
        this.form.workorderName = selectedRow.workorderName;
        this.form.itemId = selectedRow.itemId;
        this.form.itemCode = selectedRow.itemCode;
        this.form.itemName = selectedRow.itemName;
        this.form.unitOfMeasure = selectedRow.unitOfMeasure;
        this.form.specification = selectedRow.specification;
        this.form.quantity = selectedRow.quantity;
        this.form.routeId = selectedRow.routeId;
        this.workorderSelectOpen = false;

        // 自动加载该工单的任务列表
        if (selectedRow.workorderId) {
          this.loadTaskListByWorkorder(selectedRow.workorderId);
        }
      }
    },

    /** 加载工序列表 */
    loadProcessList(routeId) {
      listRouteProcess({ routeId: routeId }).then(response => {
        this.processList = response.rows || response.data || [];
      });
    },

    /** 选择生产工序 */
    handleProcessSelect() {
      if (!this.form.routeId) {
        this.$modal.msgWarning("请先选择生产工单");
        return;
      }
      this.processSelectOpen = true;
    },
    /** 工序行点击事件 */
    handleProcessRowClick(row) {
      this.form.processId = row.processId;
      this.form.processCode = row.processCode;
      this.form.processName = row.processName;
      this.form.workstationId = row.workstationId;
      this.form.workstationCode = row.workstationCode;
      this.form.workstationName = row.workstationName;
      this.processSelectOpen = false;

      // 自动加载该工序的任务列表
      if (this.form.workorderId && this.form.processId) {
        this.loadTaskList(this.form.workorderId, this.form.processId);
      }
    },

    /** 加载任务列表（按工单+工序） */
    loadTaskList(workorderId, processId) {
      listProtask({ workorderId: workorderId, processId: processId }).then(response => {
        this.taskList = response.rows || response.data || [];
      });
    },

    /** 加载任务列表（仅按工单） */
    loadTaskListByWorkorder(workorderId) {
      listProtask({ workorderId: workorderId }).then(response => {
        this.taskList = response.rows || response.data || [];
      });
    },

    /** 选择生产任务 */
    handleTaskSelect() {
      if (!this.form.workorderId) {
        this.$modal.msgWarning("请先选择生产工单");
        return;
      }
      this.taskSelectOpen = true;
    },
    /** 任务行点击事件 */
    handleTaskRowClick(row) {
      this.selectedTaskId = row.id || row.taskId;
    },
    /** 确认任务选择 */
    confirmTaskSelection() {
      if (!this.selectedTaskId) {
        this.$modal.msgWarning("请选择一个生产任务");
        return;
      }
      const selectedRow = this.taskList.find(item => (item.id || item.taskId) === this.selectedTaskId);
      if (selectedRow) {
        this.form.taskId = selectedRow.id || selectedRow.taskId;
        this.form.taskCode = selectedRow.taskCode;
        // 自动填充工作站信息
        this.form.workstationId = selectedRow.workstationId;
        this.form.workstationCode = selectedRow.workstationCode;
        this.form.workstationName = selectedRow.workstationName;
        // 自动填充工序信息
        this.form.processId = selectedRow.processId;
        this.form.processCode = selectedRow.processCode;
        this.form.processName = selectedRow.processName;
        // 自动填充工艺路线信息
        this.form.routeId = selectedRow.routeId;
        this.form.routeCode = selectedRow.routeCode;
        // 自动填充产品信息
        this.form.itemId = selectedRow.itemId;
        this.form.itemCode = selectedRow.itemCode;
        this.form.itemName = selectedRow.itemName;
        this.form.specification = selectedRow.specification;
        this.form.unitOfMeasure = selectedRow.unitOfMeasure;
        this.taskSelectOpen = false;
      }
    },

    /** 选择报工人 */
    handleUserSelect() {
      this.isSelectingAuditor = false;
      this.userSelectOpen = true;
      this.getUserList();
    },
    /** 查询用户列表 */
    getUserList() {
      listUser(this.userQueryParams).then(response => {
        this.userList = response.rows;
        this.userTotal = response.total;
      });
    },
    /** 用户行点击事件 */
    handleUserRowClick(row) {
      this.selectedUserId = row.userId;
    },
    /** 确认用户选择 */
    confirmUserSelection() {
      if (!this.selectedUserId) {
        this.$modal.msgWarning("请选择一个用户");
        return;
      }
      const selectedRow = this.userList.find(item => item.userId === this.selectedUserId);
      if (selectedRow) {
        if (this.isSelectingAuditor) {
          this.form.recordUser = selectedRow.userName;
          this.form.recordNick = selectedRow.nickName;
          this.isSelectingAuditor = false;
        } else {
          this.form.userName = selectedRow.userName;
          this.form.nickName = selectedRow.nickName;
        }
        this.userSelectOpen = false;
      }
    },

    /** 选择审核人（复用用户选择对话框） */
    handleAuditorSelect() {
      this.userSelectOpen = true;
      this.isSelectingAuditor = true;
      this.getUserList();
    },
    /** 审核人行点击事件 */
    handleAuditorRowClick(row) {
      this.selectedUserId = row.userId;
    }
  }
};
</script>
