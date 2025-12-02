<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="100px">
      <el-form-item label="工单编号" prop="workorderCode">
        <el-input
          v-model="queryParams.workorderCode"
          placeholder="请输入工单编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>

      <el-form-item label="工单名称" prop="workorderName">
        <el-input
          v-model="queryParams.workorderName"
          placeholder="请输入工单名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>

      <el-form-item label="产品编号" prop="productCode">
        <el-input
          v-model="queryParams.productCode"
          placeholder="请输入产品编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>

      <el-form-item label="产品名称" prop="productName">
        <el-input
          v-model="queryParams.productName"
          placeholder="请输入产品名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>

      <el-form-item label="客户编号" prop="clientCode">
        <el-input
          v-model="queryParams.clientCode"
          placeholder="请输入客户编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>

      <el-form-item label="工单类型" prop="workorderType">
        <el-select v-model="queryParams.workorderType" placeholder="请选择工单类型" clearable>
          <el-option
            v-for="dict in dict.type.mes_workorder_type"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          ></el-option>
        </el-select>
      </el-form-item>

      <el-form-item label="单据状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择单据状态" clearable>
          <el-option
            v-for="dict in dict.type.mes_order_status"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          ></el-option>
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
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['mes:pro:workorder:add']"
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
          v-hasPermi="['mes:pro:workorder:edit']"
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
          v-hasPermi="['mes:pro:workorder:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['mes:pro:workorder:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="workorderList" row-key="workorderId" default-expand-all :tree-props="{children: 'children', hasChildren: 'hasChildren'}" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" reserve-selection />
      <el-table-column label="工单编号" prop="workorderCode" width="180">
        <template slot-scope="scope">
          <el-button
            type="text"
            @click="handleView(scope.row)"
            v-hasPermi="['mes:pro:workorder:query']"
          >{{scope.row.workorderCode}}</el-button>
        </template>
      </el-table-column>
      <el-table-column label="工单名称" align="center" prop="workorderName" width="150" :show-overflow-tooltip="true" />
      <el-table-column label="产品编号" align="center" prop="productCode" width="120" />
      <el-table-column label="产品名称" align="center" prop="productName" width="150" :show-overflow-tooltip="true" />
      <el-table-column label="规格型号" align="center" prop="productSpc" width="120" :show-overflow-tooltip="true" />
      <el-table-column label="单位" align="center" prop="unitOfMeasure" width="80" />
      <el-table-column label="工单数量" align="center" prop="quantity" width="100" />
      <el-table-column label="完成数量" align="center" prop="quantityChanged" width="100" />
      <el-table-column label="已生产数量" align="center" prop="quantityProduced" width="110" />
      <el-table-column label="批次号" align="center" prop="batchCode" width="100" />
      <el-table-column label="客户编号" align="center" prop="clientCode" width="120" />
      <el-table-column label="客户名称" align="center" prop="clientName" width="150" :show-overflow-tooltip="true" />
      <el-table-column label="需求日期" align="center" prop="requestDate" width="120">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.requestDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="单据状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.mes_order_status" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
      <el-table-column label="操作" align="center" width="300" class-name="small-padding fixed-width" fixed="right">
        <template slot-scope="scope">
          <el-button
            v-if="scope.row.status === 'PREPARE'"
            v-hasPermi="['mes:pro:workorder:add']"
            size="mini"
            type="text"
            icon="el-icon-plus"
            @click="handleAddSub(scope.row)"
          >新增</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            v-if="scope.row.status =='PREPARE'"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:pro:workorder:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            v-if="scope.row.status =='PREPARE'"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:pro:workorder:remove']"
          >删除</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-check"
            v-if="scope.row.status =='PREPARE'"
            @click="handleConfirm(scope.row)"
            v-hasPermi="['mes:pro:workorder:edit']"
          >确认</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-finished"
            v-if="scope.row.status =='CONFIRMED'"
            @click="handleFinish(scope.row)"
            v-hasPermi="['mes:pro:workorder:edit']"
          >完成</el-button>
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

    <!-- 添加或修改生产工单对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="1400px" append-to-body>
      <el-row :gutter="20">
        <el-col :span="18">
          <el-form ref="form" :model="form" :rules="rules" label-width="100px">
            <el-row>
              <el-col :span="12">
                <el-form-item label="工单编号" prop="workorderCode">
                  <el-input v-model="form.workorderCode" placeholder="请输入工单编号" :disabled="optType == 'view' || form.status !='PREPARE'">
                    <el-switch slot="append" v-model="autoGenFlag"
                      active-color="#13ce66"
                      active-text="自动生成"
                      @change="handleAutoGenChange(autoGenFlag)" v-if="optType != 'view' && form.status =='PREPARE'">
                    </el-switch>
                  </el-input>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="工单名称" prop="workorderName">
                  <el-input v-model="form.workorderName" placeholder="请输入工单名称" :disabled="optType == 'view' || form.status !='PREPARE'" />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="12">
                <el-form-item label="单源类型" prop="orderSource">
                  <el-radio-group v-model="form.orderSource" :disabled="optType == 'view' || form.status !='PREPARE'">
                    <el-radio label="客户订单">客户订单</el-radio>
                    <el-radio label="库存策略">库存策略</el-radio>
                  </el-radio-group>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="订单编号" prop="sourceCode">
                  <el-input v-model="form.sourceCode" placeholder="请输入订单编号" :disabled="optType == 'view' || form.status !='PREPARE'" />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="12">
                <el-form-item label="工单类型" prop="workorderType">
                  <el-select v-model="form.workorderType" placeholder="请选择工单类型" style="width:100%" :disabled="optType == 'view' || form.status !='PREPARE'">
                    <el-option
                      v-for="dict in dict.type.mes_workorder_type"
                      :key="dict.value"
                      :label="dict.label"
                      :value="dict.value"
                    ></el-option>
                  </el-select>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="工单数量" prop="quantity">
                  <el-input-number v-model="form.quantity" :min="1" style="width:100%" controls-position="right" :disabled="optType == 'view' || form.status !='PREPARE'" />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="12">
                <el-form-item label="产品编号" prop="productCode">
                  <el-input v-model="form.productCode" placeholder="请选择产品" readonly>
                    <el-button slot="append" icon="el-icon-search" @click="handleSelectProduct" v-if="optType != 'view' && form.status =='PREPARE'"></el-button>
                  </el-input>
                </el-form-item>
                <ItemSelect ref="itemSelect" @onSelected="onProductSelected"></ItemSelect>
              </el-col>
              <el-col :span="12">
                <el-form-item label="产品名称" prop="productName">
                  <el-input v-model="form.productName" placeholder="产品名称" disabled />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="12">
                <el-form-item label="规格型号" prop="productSpc">
                  <el-input v-model="form.productSpc" placeholder="规格型号" disabled />
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="单位" prop="unitOfMeasure">
                  <el-input v-model="form.unitOfMeasure" placeholder="单位" disabled />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="12">
                <el-form-item label="需求日期" prop="requestDate">
                  <el-date-picker
                    v-model="form.requestDate"
                    type="date"
                    value-format="yyyy-MM-dd"
                    placeholder="请选择需求日期"
                    style="width:100%"
                    :disabled="optType == 'view' || form.status !='PREPARE'">
                  </el-date-picker>
                </el-form-item>
              </el-col>
              <el-col :span="12">
                <el-form-item label="批次号" prop="batchCode">
                  <el-input v-model="form.batchCode" placeholder="请输入批次号" :disabled="optType == 'view' || form.status !='PREPARE'" />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="12">
                <el-form-item label="客户编号" prop="clientCode">
                  <el-input v-model="form.clientCode" placeholder="请选择客户" :disabled="optType == 'view' || form.status !='PREPARE'">
                    <el-button slot="append" icon="el-icon-search" @click="handleSelectClient" v-if="optType != 'view' && form.status =='PREPARE'"></el-button>
                  </el-input>
                </el-form-item>
                <ClientSelect ref="clientSelect" @onSelected="onClientSelected"></ClientSelect>
              </el-col>
              <el-col :span="12">
                <el-form-item label="客户名称" prop="clientName">
                  <el-input v-model="form.clientName" placeholder="客户名称" disabled />
                </el-form-item>
              </el-col>
            </el-row>
            <el-row v-if="optType == 'view'">
              <el-col :span="12">
                <el-form-item label="单据状态" prop="status">
                  <el-select v-model="form.status" disabled placeholder="请选择单据状态" style="width:100%">
                    <el-option
                      v-for="dict in dict.type.mes_order_status"
                      :key="dict.value"
                      :label="dict.label"
                      :value="dict.value"
                    ></el-option>
                  </el-select>
                </el-form-item>
              </el-col>
            </el-row>
            <el-row>
              <el-col :span="24">
                <el-form-item label="备注" prop="remark">
                  <el-input v-model="form.remark" type="textarea" :rows="2" placeholder="请输入内容" :disabled="optType == 'view' || form.status !='PREPARE'" />
                </el-form-item>
              </el-col>
            </el-row>
          </el-form>
        </el-col>
        <el-col :span="6">
          <el-form label-width="0px">
            <el-form-item>
              <div style="border: 1px dashed #d9d9d9; border-radius: 6px; cursor: pointer; position: relative; overflow: hidden; height: 300px; display: flex; align-items: center; justify-content: center;">
                <img v-if="form.imageUrl" :src="form.imageUrl" style="width: 100%; height: 100%; object-fit: contain;">
                <div v-else style="text-align: center; color: #8c939d;">
                  <i class="el-icon-picture" style="font-size: 50px;"></i>
                  <div>产品图片</div>
                  <div style="font-size: 12px;">暂无图片</div>
                </div>
              </div>
            </el-form-item>
          </el-form>
        </el-col>
      </el-row>
      <el-divider v-if="form.workorderId !=null" content-position="center">BOM明细</el-divider>
      <el-card shadow="always" v-if="form.workorderId !=null" class="box-card">
        <WorkorderBom ref="bomLine" :workorder="form" :optType="optType"></WorkorderBom>
      </el-card>
      <el-divider v-if="form.workorderId !=null" content-position="center">物料清单</el-divider>
      <el-card shadow="always" v-if="form.workorderId !=null" class="box-card">
        <WorkorderItem ref="itemLine" :workorder="form" :optType="optType"></WorkorderItem>
      </el-card>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm" v-if="(form.status =='PREPARE' || !form.workorderId) && optType !='view' ">保 存</el-button>
        <el-button type="success" @click="handleConfirmInDialog" v-if="form.status =='PREPARE' && (optType =='view' || optType =='edit')" v-hasPermi="['mes:pro:workorder:edit']">确 认</el-button>
        <el-button type="warning" @click="handleFinishInDialog" v-if="form.status =='CONFIRMED' && (optType =='view' || optType =='edit')" v-hasPermi="['mes:pro:workorder:edit']">完 成</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listWorkorder, getWorkorder, delWorkorder, addWorkorder, updateWorkorder, dofinish } from "@/api/mes/pro/workorder"
import { genCode } from "@/api/system/autocode/rule"
import ItemSelect from "@/components/itemSelect/single.vue"
import ClientSelect from "@/components/clientSelect/single.vue"
import WorkorderBom from "./bom/bom.vue"
import WorkorderItem from "./items/item.vue"

export default {
  name: "Workorder",
  dicts: ['mes_order_status', 'mes_workorder_type'],
  components: { ItemSelect, ClientSelect, WorkorderBom, WorkorderItem },
  data() {
    return {
      autoGenFlag: false,
      optType: undefined,
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      workorderList: [],
      title: "",
      open: false,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        workorderCode: null,
        workorderName: null,
        productCode: null,
        productName: null,
        clientCode: null,
        workorderType: null,
        status: null,
      },
      form: {},
      rules: {
        workorderCode: [
          { required: true, message: "工单编号不能为空", trigger: "blur" }
        ],
        workorderName: [
          { required: true, message: "工单名称不能为空", trigger: "blur" }
        ],
        productCode: [
          { required: true, message: "产品不能为空", trigger: "blur" }
        ],
        quantity: [
          { required: true, message: "工单数量不能为空", trigger: "blur" }
        ],
        requestDate: [
          { required: true, message: "需求日期不能为空", trigger: "blur" }
        ],
      }
    }
  },
  created() {
    this.getList()
  },
  methods: {
    getList() {
      this.loading = true
      listWorkorder(this.queryParams).then(response => {
        this.workorderList = this.handleTree(response.rows, 'workorderId', 'parentId')
        console.log('Tree data:', JSON.stringify(this.workorderList, null, 2))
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
        workorderId: null,
        workorderCode: null,
        workorderName: null,
        workorderType: null,
        orderSource: '客户订单',
        sourceCode: null,
        productId: null,
        productCode: null,
        productName: null,
        productSpc: null,
        unitOfMeasure: null,
        quantity: 1,
        requestDate: null,
        clientId: null,
        clientCode: null,
        clientName: null,
        batchCode: null,
        status: 'PREPARE',
        remark: null
      }
      this.autoGenFlag = false
      this.resetForm("form")
    },
    handleQuery() {
      this.queryParams.pageNum = 1
      this.getList()
    },
    resetQuery() {
      this.resetForm("queryForm")
      this.handleQuery()
    },
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.workorderId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset()
      this.optType = 'add'
      this.open = true
      this.title = "添加生产工单"
    },
    handleAddSub(row) {
      this.reset()
      this.optType = 'add'
      // 设置父工单ID和相关信息
      this.form.parentId = row.workorderId
      this.form.orderSource = row.orderSource
      this.form.sourceCode = row.sourceCode
      this.form.clientId = row.clientId
      this.form.clientCode = row.clientCode
      this.form.clientName = row.clientName
      this.form.workorderType = row.workorderType
      this.open = true
      this.title = '新增子工单 - 父工单: ' + row.workorderCode
    },
    handleUpdate(row) {
      this.reset()
      this.optType = 'edit'
      const workorderId = row.workorderId || this.ids
      getWorkorder(workorderId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "修改生产工单"
      })
    },
    handleView(row) {
      this.reset()
      this.optType = 'view'
      const workorderId = row.workorderId || this.ids
      getWorkorder(workorderId).then(response => {
        this.form = response.data
        this.open = true
        this.title = "查看生产工单"
      })
    },
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.workorderId != null) {
            updateWorkorder(this.form).then(response => {
              this.$modal.msgSuccess("修改成功")
              this.open = false
              this.getList()
            })
          } else {
            addWorkorder(this.form).then(response => {
              this.$modal.msgSuccess("新增成功")
              this.open = false
              this.getList()
            })
          }
        }
      })
    },
    handleDelete(row) {
      const workorderIds = row.workorderId || this.ids
      this.$modal.confirm('是否确认删除生产工单编号为"' + workorderIds + '"的数据项？').then(function() {
        return delWorkorder(workorderIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("删除成功")
      }).catch(() => {})
    },
    handleConfirm(row) {
      const workorder = Object.assign({}, row)
      workorder.status = 'CONFIRMED'
      this.$modal.confirm('是否确认该工单?确认后将无法修改。').then(() => {
        return updateWorkorder(workorder)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("确认成功")
      }).catch(() => {})
    },
    handleFinish(row) {
      const workorderId = row.workorderId
      this.$modal.confirm('是否确认完成该工单？').then(function() {
        return dofinish(workorderId)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess("操作成功")
      }).catch(() => {})
    },
    handleConfirmInDialog() {
      const workorder = Object.assign({}, this.form)
      workorder.status = 'CONFIRMED'
      this.$modal.confirm('是否确认该工单?确认后将无法修改。').then(() => {
        return updateWorkorder(workorder)
      }).then(() => {
        this.open = false
        this.getList()
        this.$modal.msgSuccess("确认成功")
      }).catch(() => {})
    },
    handleFinishInDialog() {
      const workorderId = this.form.workorderId
      this.$modal.confirm('是否确认完成该工单？').then(() => {
        return dofinish(workorderId)
      }).then(() => {
        this.open = false
        this.getList()
        this.$modal.msgSuccess("操作成功")
      }).catch(() => {})
    },
    handleExport() {
      this.download('mes/pro/workorder/export', {
        ...this.queryParams
      }, `workorder_${new Date().getTime()}.xlsx`)
    },
    handleAutoGenChange(autoGenFlag){
      if(autoGenFlag){
        genCode('WORKORDER_CODE').then(response =>{
          this.form.workorderCode = response
        })
      }else{
        this.form.workorderCode = null
      }
    },
    handleSelectProduct(){
      this.$refs.itemSelect.showFlag = true
    },
    onProductSelected(row){
      if(row){
        this.form.productId = row.itemId
        this.form.productCode = row.itemCode
        this.form.productName = row.itemName
        this.form.productSpc = row.specification
        this.form.unitOfMeasure = row.unitOfMeasure
      }
    },
    handleSelectClient(){
      this.$refs.clientSelect.showFlag = true
    },
    onClientSelected(row){
      if(row){
        this.form.clientId = row.clientId
        this.form.clientCode = row.clientCode
        this.form.clientName = row.clientName
      }
    },
  }
}
</script>

<style scoped>
/* 强制显示树形表格的缩进效果 - 增加缩进宽度 */
::v-deep .el-table__placeholder {
  display: inline-block !important;
  width: 20px !important;
  height: 1px;
}

/* 确保缩进元素可见 */
::v-deep .el-table__indent {
  padding-left: 0 !important;
}

/* 第一列选择框列也要显示缩进 */
::v-deep .el-table__body .el-table__row .el-table__cell:first-child .cell {
  display: flex !important;
  align-items: center !important;
  padding-left: 5px !important;
}

/* 确保展开图标可见 */
::v-deep .el-table__expand-icon {
  display: inline-block !important;
}
</style>
