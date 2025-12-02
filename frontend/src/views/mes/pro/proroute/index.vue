<template>
  <div class="app-container">
    <el-form ref="queryForm" :model="queryParams" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="路线编码" prop="routeCode">
        <el-input
          v-model="queryParams.routeCode"
          placeholder="请输入路线编码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="路线名称" prop="routeName">
        <el-input
          v-model="queryParams.routeName"
          placeholder="请输入路线名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="是否启用" prop="enableFlag">
        <el-select v-model="queryParams.enableFlag" placeholder="请选择" clearable>
          <el-option
            v-for="dict in dict.type.sys_yes_no"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          v-hasPermi="['mes:pro:proroute:add']"
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          v-hasPermi="['mes:pro:proroute:edit']"
          type="success"
          plain
          icon="el-icon-edit"
          size="mini"
          :disabled="single"
          @click="handleUpdate"
        >修改</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          v-hasPermi="['mes:pro:proroute:remove']"
          type="danger"
          plain
          icon="el-icon-delete"
          size="mini"
          :disabled="multiple"
          @click="handleDelete"
        >删除</el-button>
      </el-col>
      <right-toolbar :show-search.sync="showSearch" @queryTable="getList" />
    </el-row>

    <el-table v-loading="loading" :data="routeList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="路线编码" align="center" prop="routeCode" />
      <el-table-column label="路线名称" align="center" prop="routeName" />
      <el-table-column label="路线描述" align="center" prop="routeDesc" :show-overflow-tooltip="true" />
      <el-table-column label="是否启用" align="center" prop="enableFlag">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.sys_yes_no" :value="scope.row.enableFlag" />
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            v-hasPermi="['mes:pro:proroute:edit']"
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
          >修改</el-button>
          <el-button
            v-hasPermi="['mes:pro:proroute:remove']"
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
          >删除</el-button>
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

    <!-- 添加或修改工艺路线对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="1200px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="8">
            <el-form-item label="路线编码" prop="routeCode">
              <el-input v-model="form.routeCode" placeholder="请输入路线编码" :disabled="autoGenCode" />
            </el-form-item>
          </el-col>
          <el-col :span="4">
            <el-form-item label-width="10px">
              <el-switch
                v-if="!form.routeId"
                v-model="autoGenCode"
                active-color="#13ce66"
                active-text="自动生成"
                @change="handleAutoGenChange"
              />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="路线名称" prop="routeName">
              <el-input v-model="form.routeName" placeholder="请输入路线名称" />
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
            <el-form-item label="路线描述" prop="routeDesc">
              <el-input v-model="form.routeDesc" type="textarea" placeholder="请输入内容" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input v-model="form.remark" type="textarea" placeholder="请输入内容" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>

      <!-- 工序和产品tabs -->
      <el-tabs v-if="form.routeId" v-model="activeTab">
        <!-- 电阻工序tab -->
        <el-tab-pane label="组成工序" name="process">
          <el-row :gutter="10" class="mb8">
            <el-col :span="1.5">
              <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddProcess">新增工序</el-button>
            </el-col>
            <el-col :span="1.5">
              <el-button type="success" icon="el-icon-edit" size="mini" :disabled="singleProcess" @click="handleUpdateProcess">修改</el-button>
            </el-col>
            <el-col :span="1.5">
              <el-button type="danger" icon="el-icon-delete" size="mini" :disabled="multipleProcess" @click="handleDeleteProcess">删除</el-button>
            </el-col>
            <el-col :span="1.5">
              <el-button type="info" icon="el-icon-document-copy" size="mini" :disabled="singleProcess" @click="handleCopyProcess">复制</el-button>
            </el-col>
          </el-row>
          <el-table :data="processList" max-height="300" @selection-change="handleProcessSelectionChange">
            <el-table-column type="selection" width="55" align="center" />
            <el-table-column label="序号" align="center" prop="orderNum" width="80" />
            <el-table-column label="工序编码" align="center" prop="processCode" />
            <el-table-column label="工序名称" align="center" prop="processName" />
            <el-table-column label="下一道工序" align="center" prop="nextProcessName" />
            <el-table-column label="与下道工序关系" align="center" prop="linkType">
              <template slot-scope="scope">
                <dict-tag :options="dict.type.pro_link_type" :value="scope.row.linkType" />
              </template>
            </el-table-column>
            <el-table-column label="关键工序" align="center" prop="keyFlag">
              <template slot-scope="scope">
                <dict-tag :options="dict.type.sys_yes_no" :value="scope.row.keyFlag" />
              </template>
            </el-table-column>
            <el-table-column label="操作" align="center" width="150">
              <template slot-scope="scope">
                <el-button size="mini" type="text" icon="el-icon-edit" @click="handleUpdateProcess(scope.row)">修改</el-button>
                <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDeleteProcess(scope.row)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
          <pagination
            v-show="processTotal>0"
            :total="processTotal"
            :page.sync="processQueryParams.pageNum"
            :limit.sync="processQueryParams.pageSize"
            @pagination="getProcessList"
          />
        </el-tab-pane>

        <!-- 关联产品tab -->
        <el-tab-pane label="关联产品" name="product">
          <el-row :gutter="10" class="mb8">
            <el-col :span="1.5">
              <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddProduct">新增产品</el-button>
            </el-col>
            <el-col :span="1.5">
              <el-button type="success" icon="el-icon-edit" size="mini" :disabled="singleProduct" @click="handleUpdateProduct">修改</el-button>
            </el-col>
            <el-col :span="1.5">
              <el-button type="danger" icon="el-icon-delete" size="mini" :disabled="multipleProduct" @click="handleDeleteProduct">删除</el-button>
            </el-col>
            <el-col :span="1.5">
              <el-button type="info" icon="el-icon-document-copy" size="mini" :disabled="singleProduct" @click="handleCopyProduct">复制</el-button>
            </el-col>
          </el-row>
          <el-form :inline="true" size="small" class="mb8">
            <el-form-item label="产品编码">
              <el-input v-model="productQueryParams.itemCode" placeholder="请输入产品编码" clearable style="width: 200px" @keyup.enter.native="getProductList" />
            </el-form-item>
            <el-form-item label="产品名称">
              <el-input v-model="productQueryParams.itemName" placeholder="请输入产品名称" clearable style="width: 200px" @keyup.enter.native="getProductList" />
            </el-form-item>
            <el-form-item>
              <el-button type="primary" icon="el-icon-search" size="mini" @click="getProductList">搜索</el-button>
            </el-form-item>
          </el-form>
          <el-table :data="productList" max-height="300" @selection-change="handleProductSelectionChange">
            <el-table-column type="selection" width="55" align="center" />
            <el-table-column label="产品编码" align="center" prop="itemCode" />
            <el-table-column label="产品名称" align="center" prop="itemName" />
            <el-table-column label="默认路线" align="center" prop="isDefault">
              <template slot-scope="scope">
                <dict-tag :options="dict.type.sys_yes_no" :value="scope.row.isDefault" />
              </template>
            </el-table-column>
            <el-table-column label="单位" align="center" prop="unitOfMeasure" />
            <el-table-column label="操作" align="center" width="150">
              <template slot-scope="scope">
                <el-button size="mini" type="text" icon="el-icon-edit" @click="handleUpdateProduct(scope.row)">修改</el-button>
                <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDeleteProduct(scope.row)">删除</el-button>
              </template>
            </el-table-column>
          </el-table>
          <pagination
            v-show="productTotal>0"
            :total="productTotal"
            :page.sync="productQueryParams.pageNum"
            :limit.sync="productQueryParams.pageSize"
            @pagination="getProductList"
          />
        </el-tab-pane>
      </el-tabs>

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 添加或修改工序对话框 -->
    <el-dialog :title="processTitle" :visible.sync="processOpen" width="900px" append-to-body>
      <el-form ref="processForm" :model="processForm" :rules="processRules" label-width="130px">
        <!-- 工序基本信息 -->
        <el-divider content-position="left">工序基本信息</el-divider>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="序号" prop="orderNum">
              <el-input-number v-model="processForm.orderNum" controls-position="right" :min="1" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="工序" prop="processId">
              <el-select v-model="processForm.processId" placeholder="请选择工序" filterable style="width: 100%" @change="handleProcessChange">
                <el-option
                  v-for="item in allProcessList"
                  :key="item.processId"
                  :label="item.processName"
                  :value="item.processId"
                >
                  <span style="float: left">{{ item.processCode }}</span>
                  <span style="float: right; color: #8492a6; font-size: 13px">{{ item.processName }}</span>
                </el-option>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 工序流转设置 -->
        <el-divider content-position="left">工序流转设置</el-divider>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="下一道工序">
              <el-select v-model="processForm.nextProcessId" placeholder="请选择下一道工序(可选无)" filterable clearable style="width: 100%" @change="handleNextProcessChange">
                <el-option label="无" :value="null" />
                <el-option
                  v-for="item in allProcessList"
                  :key="item.processId"
                  :label="item.processName"
                  :value="item.processId"
                >
                  <span style="float: left">{{ item.processCode }}</span>
                  <span style="float: right; color: #8492a6; font-size: 13px">{{ item.processName }}</span>
                </el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="与下道工序关系">
              <el-select v-model="processForm.linkType" placeholder="请选择" clearable style="width: 100%">
                <el-option
                  v-for="dict in dict.type.pro_link_type"
                  :key="dict.value"
                  :label="dict.label"
                  :value="dict.value"
                />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 工序标识设置 -->
        <el-divider content-position="left">工序标识设置</el-divider>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="是否关键工序" prop="keyFlag">
              <el-radio-group v-model="processForm.keyFlag">
                <el-radio
                  v-for="dict in dict.type.sys_yes_no"
                  :key="dict.value"
                  :label="dict.value"
                >{{ dict.label }}</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="是否需要质检确认" prop="isCheck">
              <el-radio-group v-model="processForm.isCheck">
                <el-radio
                  v-for="dict in dict.type.sys_yes_no"
                  :key="dict.value"
                  :label="dict.value"
                >{{ dict.label }}</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 时间与显示设置 -->
        <el-divider content-position="left">时间与显示设置</el-divider>
        <el-row :gutter="20">
          <el-col :span="8">
            <el-form-item label="准备时间(分钟)">
              <el-input-number v-model="processForm.defaultPreTime" controls-position="right" :min="0" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="等待时间(分钟)">
              <el-input-number v-model="processForm.defaultSufTime" controls-position="right" :min="0" style="width: 100%" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="甘特图颜色">
              <el-color-picker v-model="processForm.colorCode" />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 备注信息 -->
        <el-divider content-position="left">备注信息</el-divider>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注">
              <el-input v-model="processForm.remark" type="textarea" :rows="3" placeholder="请输入备注信息" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitProcessForm">确 定</el-button>
        <el-button @click="cancelProcess">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 添加或修改产品对话框 -->
    <el-dialog :title="productTitle" :visible.sync="productOpen" width="600px" append-to-body>
      <el-form ref="productForm" :model="productForm" :rules="productRules" label-width="100px">
        <el-form-item label="产品" prop="itemId">
          <el-select
            v-model="productForm.itemId"
            placeholder="请选择产品"
            filterable
            remote
            :remote-method="remoteSearchItem"
            :loading="itemLoading"
            @change="handleItemChange"
          >
            <el-option
              v-for="item in itemList"
              :key="item.itemId"
              :label="item.itemName"
              :value="item.itemId"
            >
              <span style="float: left">{{ item.itemCode }}</span>
              <span style="float: right; color: #8492a6; font-size: 13px">{{ item.itemName }}</span>
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="默认路线" prop="isDefault">
          <el-radio-group v-model="productForm.isDefault">
            <el-radio
              v-for="dict in dict.type.sys_yes_no"
              :key="dict.value"
              :label="dict.value"
            >{{ dict.label }}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="是否启用" prop="enableFlag">
          <el-radio-group v-model="productForm.enableFlag">
            <el-radio
              v-for="dict in dict.type.sys_yes_no"
              :key="dict.value"
              :label="dict.value"
            >{{ dict.label }}</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="productForm.remark" type="textarea" placeholder="请输入内容" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitProductForm">确 定</el-button>
        <el-button @click="cancelProduct">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listProroute, getProroute, delProroute, addProroute, updateProroute } from '@/api/mes/pro/proroute'
import { listRouteprocess, getRouteprocess, delRouteprocess, addRouteprocess, updateRouteprocess } from '@/api/mes/pro/routeprocess'
import { listRouteproduct, getRouteproduct, delRouteproduct, addRouteproduct, updateRouteproduct } from '@/api/mes/pro/routeproduct'
import { listProcess } from '@/api/mes/pro/process'
import { listItem } from '@/api/mes/md/mdItem'
import { genCode } from '@/api/system/autocode/rule'

export default {
  name: 'ProRoute',
  dicts: ['sys_yes_no', 'pro_link_type'],
  data() {
    return {
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      routeList: [],
      title: '',
      open: false,
      autoGenCode: false,
      activeTab: 'process',
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        routeCode: null,
        routeName: null,
        enableFlag: null
      },
      form: {},
      rules: {
        routeCode: [
          { required: true, message: '路线编码不能为空', trigger: 'blur' }
        ],
        routeName: [
          { required: true, message: '路线名称不能为空', trigger: 'blur' }
        ]
      },

      processList: [],
      processTotal: 0,
      processIds: [],
      singleProcess: true,
      multipleProcess: true,
      processOpen: false,
      processTitle: '',
      processForm: {},
      processQueryParams: {
        pageNum: 1,
        pageSize: 10,
        routeId: null
      },
      processRules: {
        processId: [
          { required: true, message: '请选择工序', trigger: 'change' }
        ],
        keyFlag: [
          { required: true, message: '请选择是否关键工序', trigger: 'change' }
        ],
        isCheck: [
          { required: true, message: '请选择是否需要质检确认', trigger: 'change' }
        ]
      },
      allProcessList: [],

      productList: [],
      productTotal: 0,
      productIds: [],
      singleProduct: true,
      multipleProduct: true,
      productOpen: false,
      productTitle: '',
      productForm: {},
      productQueryParams: {
        pageNum: 1,
        pageSize: 10,
        routeId: null,
        itemCode: null,
        itemName: null
      },
      productRules: {
        itemId: [
          { required: true, message: '请选择产品', trigger: 'change' }
        ],
        isDefault: [
          { required: true, message: '请选择是否默认路线', trigger: 'change' }
        ],
        enableFlag: [
          { required: true, message: '请选择是否启用', trigger: 'change' }
        ]
      },
      itemList: [],
      itemLoading: false
    }
  },
  created() {
    this.getList()
    this.getAllProcessList()
  },
  methods: {
    /** 查询工艺路线列表 */
    getList() {
      this.loading = true
      listProroute(this.queryParams).then(response => {
        this.routeList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    cancel() {
      this.open = false
      this.reset()
    },
    reset() {
      this.form = {
        routeId: null,
        routeCode: null,
        routeName: null,
        routeDesc: null,
        enableFlag: 'Y',
        remark: null
      }
      this.autoGenCode = false
      this.activeTab = 'process'
      this.processList = []
      this.productList = []
      this.resetForm('form')
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.resetForm('queryForm')
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.routeId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '添加工艺路线'
    },
    handleUpdate(row) {
      this.reset()
      const routeId = row.routeId || this.ids[0]
      getProroute(routeId).then(response => {
        this.form = response.data
        this.open = true
        this.title = '修改工艺路线'
        this.processQueryParams.routeId = routeId
        this.productQueryParams.routeId = routeId
        this.getProcessList()
        this.getProductList()
      })
    },
    submitForm() {
      this.$refs['form'].validate(valid => {
        if (valid) {
          if (this.form.routeId != null) {
            updateProroute(this.form).then(response => {
              this.$modal.msgSuccess('修改成功')
              this.open = false
              this.getList()
            })
          } else {
            addProroute(this.form).then(response => {
              this.$modal.msgSuccess('新增成功')
              this.open = false
              this.getList()
            })
          }
        }
      })
    },
    handleDelete(row) {
      const routeIds = row.routeId ? [row.routeId] : this.ids
      this.$modal.confirm('是否确认删除工艺路线编号为"' + routeIds + '"的数据项?').then(function() {
        return delProroute(routeIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    handleAutoGenChange(val) {
      if (val) {
        genCode('ROUTE_CODE').then(response => {
          this.form.routeCode = response
        })
      } else {
        this.form.routeCode = ''
      }
    },

    getProcessList() {
      listRouteprocess(this.processQueryParams).then(response => {
        this.processList = response.rows
        this.processTotal = response.total
      })
    },
    getAllProcessList() {
      listProcess({ pageNum: 1, pageSize: 1000, enableFlag: 'Y' }).then(response => {
        this.allProcessList = response.rows
      })
    },
    handleProcessSelectionChange(selection) {
      this.processIds = selection.map(item => item.recordId)
      this.singleProcess = selection.length !== 1
      this.multipleProcess = !selection.length
    },
    handleAddProcess() {
      this.processForm = {
        routeId: this.form.routeId,
        processId: null,
        processCode: null,
        processName: null,
        orderNum: this.processList.length + 1,
        nextProcessId: null,
        nextProcessCode: null,
        nextProcessName: null,
        linkType: null,
        keyFlag: 'N',
        isCheck: 'N',
        defaultPreTime: 0,
        defaultSufTime: 0,
        colorCode: '#409EFF',
        remark: null
      }
      this.processOpen = true
      this.processTitle = '添加工序'
    },
    handleUpdateProcess(row) {
      const recordId = row.recordId || this.processIds[0]
      getRouteprocess(recordId).then(response => {
        this.processForm = response.data
        this.processOpen = true
        this.processTitle = '修改工序'
      })
    },
    handleProcessChange(val) {
      const process = this.allProcessList.find(item => item.processId === val)
      if (process) {
        this.processForm.processCode = process.processCode
        this.processForm.processName = process.processName
      }
    },
    handleNextProcessChange(val) {
      if (val) {
        const nextProcess = this.allProcessList.find(item => item.processId === val)
        if (nextProcess) {
          this.processForm.nextProcessCode = nextProcess.processCode
          this.processForm.nextProcessName = nextProcess.processName
        }
      } else {
        this.processForm.nextProcessCode = null
        this.processForm.nextProcessName = null
      }
    },
    submitProcessForm() {
      this.$refs['processForm'].validate(valid => {
        if (valid) {
          if (this.processForm.recordId != null) {
            updateRouteprocess(this.processForm).then(response => {
              this.$modal.msgSuccess('修改成功')
              this.processOpen = false
              this.getProcessList()
            })
          } else {
            addRouteprocess(this.processForm).then(response => {
              this.$modal.msgSuccess('新增成功')
              this.processOpen = false
              this.getProcessList()
            })
          }
        }
      })
    },
    cancelProcess() {
      this.processOpen = false
      this.processForm = {}
    },
    handleDeleteProcess(row) {
      const recordIds = row.recordId ? [row.recordId] : this.processIds
      this.$modal.confirm('是否确认删除选中的工序数据项?').then(function() {
        return delRouteprocess(recordIds)
      }).then(() => {
        this.getProcessList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    handleCopyProcess() {
      const recordId = this.processIds[0]
      getRouteprocess(recordId).then(response => {
        this.processForm = response.data
        this.processForm.recordId = null
        this.processForm.orderNum = this.processList.length + 1
        this.processOpen = true
        this.processTitle = '复制工序'
      })
    },

    getProductList() {
      listRouteproduct(this.productQueryParams).then(response => {
        this.productList = response.rows
        this.productTotal = response.total
      })
    },
    handleProductSelectionChange(selection) {
      this.productIds = selection.map(item => item.recordId)
      this.singleProduct = selection.length !== 1
      this.multipleProduct = !selection.length
    },
    handleAddProduct() {
      this.productForm = {
        routeId: this.form.routeId,
        itemId: null,
        itemCode: null,
        itemName: null,
        specification: null,
        unitOfMeasure: null,
        isDefault: 'N',
        enableFlag: 'Y',
        remark: null
      }
      this.productOpen = true
      this.productTitle = '添加产品'
      this.remoteSearchItem('')
    },
    handleUpdateProduct(row) {
      const recordId = row.recordId || this.productIds[0]
      getRouteproduct(recordId).then(response => {
        this.productForm = response.data
        this.productOpen = true
        this.productTitle = '修改产品'
        this.remoteSearchItem('')
      })
    },
    remoteSearchItem(query) {
      this.itemLoading = true
      listItem({
        pageNum: 1,
        pageSize: 20,
        itemCode: query,
        itemName: query,
        enableFlag: 'Y'
      }).then(response => {
        this.itemList = response.rows
        this.itemLoading = false
      }).catch(() => {
        this.itemLoading = false
      })
    },
    handleItemChange(val) {
      const item = this.itemList.find(item => item.itemId === val)
      if (item) {
        this.productForm.itemCode = item.itemCode
        this.productForm.itemName = item.itemName
        this.productForm.specification = item.specification
        this.productForm.unitOfMeasure = item.unitOfMeasure
      }
    },
    submitProductForm() {
      this.$refs['productForm'].validate(valid => {
        if (valid) {
          if (this.productForm.recordId != null) {
            updateRouteproduct(this.productForm).then(response => {
              this.$modal.msgSuccess('修改成功')
              this.productOpen = false
              this.getProductList()
            })
          } else {
            addRouteproduct(this.productForm).then(response => {
              this.$modal.msgSuccess('新增成功')
              this.productOpen = false
              this.getProductList()
            })
          }
        }
      })
    },
    cancelProduct() {
      this.productOpen = false
      this.productForm = {}
    },
    handleDeleteProduct(row) {
      const recordIds = row.recordId ? [row.recordId] : this.productIds
      this.$modal.confirm('是否确认删除选中的产品数据项?').then(function() {
        return delRouteproduct(recordIds)
      }).then(() => {
        this.getProductList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    handleCopyProduct() {
      const recordId = this.productIds[0]
      getRouteproduct(recordId).then(response => {
        this.productForm = response.data
        this.productForm.recordId = null
        this.productOpen = true
        this.productTitle = '复制产品'
      })
    }
  }
}
</script>
