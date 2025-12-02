<template>
  <div class="app-container">
    <!-- 查询表单 -->
    <el-form ref="queryForm" :model="queryParams" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="工序编码" prop="processCode">
        <el-input
          v-model="queryParams.processCode"
          placeholder="请输入工序编码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工序名称" prop="processName">
        <el-input
          v-model="queryParams.processName"
          placeholder="请输入工序名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否启用" prop="enableFlag">
        <el-select v-model="queryParams.enableFlag" placeholder="请选择是否启用" clearable>
          <el-option label="是" value="Y" />
          <el-option label="否" value="N" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 工具栏 -->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          v-hasPermi="['mes:pro:process:add']"
          @click="handleAdd"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          v-hasPermi="['mes:pro:process:edit']"
          @click="handleUpdate"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          v-hasPermi="['mes:pro:process:remove']"
          @click="handleDelete"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          v-hasPermi="['mes:pro:process:export']"
          @click="handleExport"
        >导出</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <!-- 数据表格 -->
    <el-table v-loading="loading" :data="processList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="工序编码" align="center" prop="processCode" width="180">
        <template slot-scope="scope">
          <el-link type="primary" @click="handleUpdate(scope.row)">{{ scope.row.processCode }}</el-link>
        </template>
      </el-table-column>
      <el-table-column label="工序名称" align="center" prop="processName" />
      <el-table-column label="是否启用" align="center" prop="enableFlag" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.sys_yes_no" :value="scope.row.enableFlag" />
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" show-overflow-tooltip />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            v-hasPermi="['mes:pro:process:edit']"
            @click="handleUpdate(scope.row)"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            v-hasPermi="['mes:pro:process:remove']"
            @click="handleDelete(scope.row)"
          >删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 分页组件 -->
    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改工序设置对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="900px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="8">
            <el-form-item label="工序编码" prop="processCode">
              <el-input v-model="form.processCode" placeholder="请输入工序编码" maxlength="64" :disabled="optType === 'edit'" />
            </el-form-item>
          </el-col>
          <el-col :span="4">
            <el-form-item label-width="10px">
              <el-switch
                v-if="optType === 'add'"
                v-model="autoGenFlag"
                active-color="#13ce66"
                active-text="自动生成"
                @change="handleAutoGenChange"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="工序名称" prop="processName">
              <el-input v-model="form.processName" placeholder="请输入工序名称" maxlength="64" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="工序说明" prop="attention">
              <el-input v-model="form.attention" type="textarea" :rows="3" placeholder="请输入工序说明" maxlength="500" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="是否启用" prop="enableFlag">
              <el-radio-group v-model="form.enableFlag">
                <el-radio
                  v-for="dict in dict.type.sys_yes_no"
                  :key="dict.value"
                  :label="dict.value"
                >{{ dict.label }}</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input v-model="form.remark" type="textarea" :rows="2" placeholder="请输入备注" maxlength="500" />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 操作步骤（提示语） -->
        <el-divider content-position="left">操作步骤（提示语）</el-divider>
        <el-row :gutter="10" class="mb8">
          <el-col :span="1.5">
            <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddContent">新增</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="success" icon="el-icon-edit" size="mini" :disabled="singleContent" @click="handleEditContent">修改</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="danger" icon="el-icon-delete" size="mini" :disabled="multipleContent" @click="handleDeleteContent">删除</el-button>
          </el-col>
          <el-col :span="1.5">
            <el-button type="warning" icon="el-icon-refresh" size="mini" @click="handleRefreshContent">刷新</el-button>
          </el-col>
        </el-row>

        <el-table :data="contentList" @selection-change="handleContentSelectionChange" max-height="300">
          <el-table-column type="selection" width="55" align="center" />
          <el-table-column label="顺序编号" align="center" prop="orderNum" width="100" />
          <el-table-column label="步骤说明" align="center" prop="contentText" show-overflow-tooltip />
          <el-table-column label="辅助设备" align="center" prop="device" show-overflow-tooltip />
          <el-table-column label="材料URL" align="center" prop="material" show-overflow-tooltip />
          <el-table-column label="辅助材料" align="center" prop="attr1" show-overflow-tooltip />
          <el-table-column label="备注" align="center" prop="remark" show-overflow-tooltip />
          <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="150">
            <template slot-scope="scope">
              <el-button
                size="mini"
                type="text"
                icon="el-icon-edit"
                @click="handleEditContent(scope.row)"
              >修改</el-button>
              <el-button
                size="mini"
                type="text"
                icon="el-icon-delete"
                @click="handleDeleteContent(scope.row)"
              >删除</el-button>
            </template>
          </el-table-column>
        </el-table>

        <pagination
          v-show="contentTotal>0"
          :total="contentTotal"
          :page.sync="contentQueryParams.pageNum"
          :limit.sync="contentQueryParams.pageSize"
          @pagination="getContentList"
          small
        />
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 添加或修改操作步骤对话框 -->
    <el-dialog :title="contentTitle" :visible.sync="contentOpen" width="700px" append-to-body>
      <el-form ref="contentForm" :model="contentForm" :rules="contentRules" label-width="80px">
        <el-row :gutter="15">
          <el-col :span="12">
            <el-form-item label="顺序编号" prop="orderNum">
              <el-input-number v-model="contentForm.orderNum" controls-position="right" :min="1" :max="9999" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="材料URL" prop="material">
              <el-input v-model="contentForm.material" placeholder="请输入材料URL" maxlength="200" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="15">
          <el-col :span="12">
            <el-form-item label="辅助设备" prop="device">
              <el-input v-model="contentForm.device" placeholder="请输入辅助设备" maxlength="200" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="辅助材料" prop="attr1">
              <el-input v-model="contentForm.attr1" placeholder="请输入辅助材料" maxlength="200" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="步骤说明" prop="contentText">
              <el-input v-model="contentForm.contentText" type="textarea" :rows="3" placeholder="请输入内容" maxlength="500" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input v-model="contentForm.remark" type="textarea" :rows="2" placeholder="请输入内容" maxlength="500" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitContentForm">确 定</el-button>
        <el-button @click="cancelContent">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listProcess, getProcess, delProcess, addProcess, updateProcess } from '@/api/mes/pro/process'
import { listProcesscontent, getProcesscontent, delProcesscontent, addProcesscontent, updateProcesscontent } from '@/api/mes/pro/processcontent'
import { genCode } from '@/api/system/autocode/rule'

export default {
  name: 'Process',
  dicts: ['sys_yes_no'],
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
      // 工序设置表格数据
      processList: [],
      // 弹出层标题
      title: '',
      // 是否显示弹出层
      open: false,
      // 操作类型（add-新增, edit-修改）
      optType: 'add',
      // 自动生成编码标志
      autoGenFlag: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        processCode: null,
        processName: null,
        enableFlag: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        processCode: [
          { required: true, message: '工序编码不能为空', trigger: 'blur' }
        ],
        processName: [
          { required: true, message: '工序名称不能为空', trigger: 'blur' }
        ],
        enableFlag: [
          { required: true, message: '是否启用不能为空', trigger: 'change' }
        ]
      },
      // 操作步骤相关
      contentList: [],
      contentTotal: 0,
      contentIds: [],
      singleContent: true,
      multipleContent: true,
      contentOpen: false,
      contentTitle: '',
      contentForm: {},
      contentQueryParams: {
        pageNum: 1,
        pageSize: 10,
        processId: null
      },
      contentRules: {
        orderNum: [
          { required: true, message: '序号编号不能为空', trigger: 'blur' }
        ],
        contentText: [
          { required: true, message: '步骤说明不能为空', trigger: 'blur' }
        ]
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询工序设置列表 */
    getList() {
      this.loading = true
      listProcess(this.queryParams).then(response => {
        this.processList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    /** 查询操作步骤列表 */
    getContentList() {
      if (this.form.processId) {
        this.contentQueryParams.processId = this.form.processId
        listProcesscontent(this.contentQueryParams).then(response => {
          this.contentList = response.rows
          this.contentTotal = response.total
        })
      } else {
        this.contentList = []
        this.contentTotal = 0
      }
    },
    // 取消按钮
    cancel() {
      this.open = false
      this.reset()
    },
    // 表单重置
    reset() {
      this.form = {
        processId: null,
        processCode: null,
        processName: null,
        attention: null,
        enableFlag: 'Y',
        remark: null,
        attr1: null,
        attr2: null,
        attr3: null,
        attr4: null
      }
      this.contentList = []
      this.contentTotal = 0
      this.resetForm('form')
    },
    // 操作步骤表单重置
    resetContent() {
      this.contentForm = {
        contentId: null,
        processId: this.form.processId,
        orderNum: null,
        contentText: null,
        device: null,
        material: null,
        attr1: null,
        remark: null
      }
      this.resetForm('contentForm')
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm('queryForm')
      this.handleQuery()
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.processId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    // 操作步骤多选框选中数据
    handleContentSelectionChange(selection) {
      this.contentIds = selection.map(item => item.contentId)
      this.singleContent = selection.length !== 1
      this.multipleContent = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.optType = 'add'
      this.autoGenFlag = false
      this.open = true
      this.title = '添加工序设置'
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      this.optType = 'edit'
      this.autoGenFlag = false
      const processId = row.processId || this.ids
      getProcess(processId).then(response => {
        this.form = response.data
        this.open = true
        this.title = '修改工序设置'
        this.getContentList()
      })
    },
    /** 自动生成编码开关改变 */
    handleAutoGenChange(value) {
      if (value) {
        genCode('PROCESS_CODE').then(response => {
          this.form.processCode = response
        })
      } else {
        this.form.processCode = ''
      }
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs['form'].validate(valid => {
        if (valid) {
          if (this.form.processId != null) {
            updateProcess(this.form).then(() => {
              this.$modal.msgSuccess('修改成功')
              this.open = false
              this.getList()
            })
          } else {
            addProcess(this.form).then(() => {
              this.$modal.msgSuccess('新增成功')
              this.open = false
              this.getList()
            })
          }
        }
      })
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const processIds = row.processId || this.ids
      this.$modal.confirm('是否确认删除工序设置编号为"' + processIds + '"的数据项？').then(function() {
        return delProcess(processIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('mes/pro/process/export', {
        ...this.queryParams
      }, `process_${new Date().getTime()}.xlsx`)
    },
    /** 新增操作步骤 */
    handleAddContent() {
      if (!this.form.processId) {
        this.$modal.msgWarning('请先保存工序信息后再添加操作步骤')
        return
      }
      this.resetContent()
      this.contentOpen = true
      this.contentTitle = '添加操作步骤'
    },
    /** 修改操作步骤 */
    handleEditContent(row) {
      this.resetContent()
      const contentId = row.contentId || this.contentIds
      getProcesscontent(contentId).then(response => {
        this.contentForm = response.data
        this.contentOpen = true
        this.contentTitle = '修改操作步骤'
      })
    },
    /** 删除操作步骤 */
    handleDeleteContent(row) {
      const contentIds = row.contentId || this.contentIds
      this.$modal.confirm('是否确认删除选中的操作步骤？').then(function() {
        return delProcesscontent(contentIds)
      }).then(() => {
        this.getContentList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    /** 刷新操作步骤列表 */
    handleRefreshContent() {
      this.getContentList()
    },
    /** 取消操作步骤 */
    cancelContent() {
      this.contentOpen = false
      this.resetContent()
    },
    /** 提交操作步骤 */
    submitContentForm() {
      this.$refs['contentForm'].validate(valid => {
        if (valid) {
          this.contentForm.processId = this.form.processId
          if (this.contentForm.contentId != null) {
            updateProcesscontent(this.contentForm).then(() => {
              this.$modal.msgSuccess('修改成功')
              this.contentOpen = false
              this.getContentList()
            })
          } else {
            addProcesscontent(this.contentForm).then(() => {
              this.$modal.msgSuccess('新增成功')
              this.contentOpen = false
              this.getContentList()
            })
          }
        }
      })
    }
  }
}
</script>
