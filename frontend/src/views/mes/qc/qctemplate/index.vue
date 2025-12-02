<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="模板编号" prop="templateCode">
        <el-input
          v-model="queryParams.templateCode"
          placeholder="请输入模板编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="模板名称" prop="templateName">
        <el-input
          v-model="queryParams.templateName"
          placeholder="请输入模板名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="检测种类" prop="qcType">
        <el-select v-model="queryParams.qcType" placeholder="请选择检测种类" clearable>
          <el-option label="来料检验" value="IQC" />
          <el-option label="首检" value="FAI" />
          <el-option label="末检" value="FQC" />
          <el-option label="巡检" value="IPQC" />
          <el-option label="成品检验" value="FRI" />
          <el-option label="发货检验" value="OQC" />
        </el-select>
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

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['mes:qc:qctemplate:add']"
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
          v-hasPermi="['mes:qc:qctemplate:edit']"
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
          v-hasPermi="['mes:qc:qctemplate:remove']"
        >删除</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="qctemplateList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="模板编号" align="center" prop="templateCode" width="150" />
      <el-table-column label="模板名称" align="center" prop="templateName" width="180" />
      <el-table-column label="检测种类" align="center" prop="qcType" width="120">
        <template slot-scope="scope">
          <span v-if="scope.row.qcType === 'IQC'">来料检验</span>
          <span v-else-if="scope.row.qcType === 'FAI'">首检</span>
          <span v-else-if="scope.row.qcType === 'FQC'">末检</span>
          <span v-else-if="scope.row.qcType === 'IPQC'">巡检</span>
          <span v-else-if="scope.row.qcType === 'FRI'">成品检验</span>
          <span v-else-if="scope.row.qcType === 'OQC'">发货检验</span>
        </template>
      </el-table-column>
      <el-table-column label="是否启用" align="center" prop="enableFlag" width="100">
        <template slot-scope="scope">
          <span v-if="scope.row.enableFlag === 'Y'">是</span>
          <span v-else>否</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="180">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:qc:qctemplate:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:qc:qctemplate:remove']"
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

    <!-- 添加或修改检测模板对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="80%" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="模板编号" prop="templateCode">
              <el-input v-model="form.templateCode" placeholder="请输入模板编号" :disabled="autoGenFlag">
                <el-switch
                  slot="append"
                  v-model="autoGenFlag"
                  active-color="#13ce66"
                  active-text="自动生成"
                  @change="handleAutoGenChange">
                </el-switch>
              </el-input>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="模板名称" prop="templateName">
              <el-input v-model="form.templateName" placeholder="请输入模板名称" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="检测种类" prop="qcType">
              <el-select v-model="form.qcType" placeholder="请选择检测种类" style="width: 100%">
                <el-option label="来料检验" value="IQC" />
                <el-option label="首检" value="FAI" />
                <el-option label="末检" value="FQC" />
                <el-option label="巡检" value="IPQC" />
                <el-option label="成品检验" value="FRI" />
                <el-option label="发货检验" value="OQC" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="是否启用" prop="enableFlag">
              <el-radio-group v-model="form.enableFlag">
                <el-radio label="Y">是</el-radio>
                <el-radio label="N">否</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注" prop="remark">
              <el-input v-model="form.remark" type="textarea" placeholder="请输入备注" />
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 子表Tabs -->
        <el-tabs v-model="activeTab" type="border-card">
          <!-- 检测项子表 -->
          <el-tab-pane label="检测项" name="index">
            <el-row :gutter="10" class="mb8">
              <el-col :span="1.5">
                <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddIndex">添加检测项</el-button>
              </el-col>
              <el-col :span="1.5">
                <el-button type="danger" icon="el-icon-delete" size="mini" @click="handleDeleteIndex">删除</el-button>
              </el-col>
            </el-row>
            <el-table :data="indexList" @selection-change="handleIndexSelectionChange" max-height="300">
              <el-table-column type="selection" width="55" align="center" />
              <el-table-column label="序号" type="index" width="50" align="center" />
              <el-table-column label="检测项编码" align="center" prop="indexCode" width="150" />
              <el-table-column label="检测项名称" align="center" prop="indexName" width="150" />
              <el-table-column label="检测项类型" align="center" prop="indexType" width="120" />
              <el-table-column label="检测工具" align="center" prop="qcTool" width="120" />
              <el-table-column label="标准值" align="center" prop="standerVal" width="100">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.standerVal" placeholder="标准值" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="上限值" align="center" prop="crUpperLimit" width="100">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.crUpperLimit" placeholder="上限值" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="下限值" align="center" prop="crLowerLimit" width="100">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.crLowerLimit" placeholder="下限值" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="单位" align="center" prop="unitOfMeasure" width="80">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.unitOfMeasure" placeholder="单位" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="备注" align="center" prop="remark">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.remark" placeholder="备注" size="small" />
                </template>
              </el-table-column>
            </el-table>
          </el-tab-pane>

          <!-- 产品子表 -->
          <el-tab-pane label="产品" name="product">
            <el-row :gutter="10" class="mb8">
              <el-col :span="1.5">
                <el-button type="primary" icon="el-icon-plus" size="mini" @click="handleAddProduct">添加产品</el-button>
              </el-col>
              <el-col :span="1.5">
                <el-button type="danger" icon="el-icon-delete" size="mini" @click="handleDeleteProduct">删除</el-button>
              </el-col>
            </el-row>
            <el-table :data="productList" @selection-change="handleProductSelectionChange" max-height="300">
              <el-table-column type="selection" width="55" align="center" />
              <el-table-column label="序号" type="index" width="50" align="center" />
              <el-table-column label="产品编码" align="center" prop="itemCode" width="150" />
              <el-table-column label="产品名称" align="center" prop="itemName" width="150" />
              <el-table-column label="规格型号" align="center" prop="specification" width="120" />
              <el-table-column label="单位" align="center" prop="unitOfMeasure" width="80" />
              <el-table-column label="产品批次" align="center" prop="batchCode" width="120">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.batchCode" placeholder="产品批次" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="数量" align="center" prop="quantity" width="100">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.quantity" placeholder="数量" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="抽检数" align="center" prop="checkNum" width="100">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.checkNum" placeholder="抽检数" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="合格数" align="center" prop="qualifiedNum" width="100">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.qualifiedNum" placeholder="合格数" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="不合格数" align="center" prop="unqualifiedNum" width="100">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.unqualifiedNum" placeholder="不合格数" size="small" />
                </template>
              </el-table-column>
              <el-table-column label="备注" align="center" prop="remark">
                <template slot-scope="scope">
                  <el-input v-model="scope.row.remark" placeholder="备注" size="small" />
                </template>
              </el-table-column>
            </el-table>
          </el-tab-pane>
        </el-tabs>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 添加检测项对话框 -->
    <el-dialog title="添加检测项" :visible.sync="indexAddOpen" width="600px" append-to-body>
      <el-form ref="indexForm" :model="indexForm" :rules="indexRules" label-width="100px">
        <el-form-item label="检测项" prop="indexId">
          <el-input v-model="indexForm.indexName" placeholder="请选择检测项" readonly>
            <el-button slot="append" icon="el-icon-search" @click="handleSelectIndex" />
          </el-input>
        </el-form-item>
        <el-form-item label="检测工具" prop="qcTool">
          <el-input v-model="indexForm.qcTool" placeholder="请输入检测工具" />
        </el-form-item>
        <el-form-item label="检测要求" prop="checkType">
          <el-input v-model="indexForm.checkType" type="textarea" placeholder="请输入检测要求" />
        </el-form-item>
        <el-form-item label="标准值" prop="standerVal">
          <el-input v-model="indexForm.standerVal" placeholder="请输入标准值" />
        </el-form-item>
        <el-form-item label="单位" prop="unitOfMeasure">
          <el-select v-model="indexForm.unitOfMeasure" placeholder="请选择单位" filterable style="width: 100%">
            <el-option label="mm" value="mm" />
            <el-option label="cm" value="cm" />
            <el-option label="m" value="m" />
            <el-option label="kg" value="kg" />
            <el-option label="g" value="g" />
            <el-option label="个" value="个" />
            <el-option label="件" value="件" />
            <el-option label="台" value="台" />
            <el-option label="%" value="%" />
          </el-select>
        </el-form-item>
        <el-form-item label="误差上限" prop="crMax">
          <el-input-number v-model="indexForm.crMax" :precision="2" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="误差下限" prop="crMin">
          <el-input-number v-model="indexForm.crMin" :precision="2" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="说明图" prop="docUrl">
          <el-input v-model="indexForm.docUrl" placeholder="请输入说明图URL" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="indexForm.remark" type="textarea" placeholder="请输入备注" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitIndexForm">确 定</el-button>
        <el-button @click="cancelIndexForm">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 检测项选择对话框 -->
    <el-dialog title="选择检测项" :visible.sync="indexSelectOpen" width="70%" append-to-body>
      <el-form :model="indexQueryParams" ref="indexQueryForm" size="small" :inline="true" label-width="100px">
        <el-form-item label="检测项编码" prop="indexCode">
          <el-input
            v-model="indexQueryParams.indexCode"
            placeholder="请输入检测项编码"
            clearable
            @keyup.enter.native="getIndexList"
          />
        </el-form-item>
        <el-form-item label="检测项名称" prop="indexName">
          <el-input
            v-model="indexQueryParams.indexName"
            placeholder="请输入检测项名称"
            clearable
            @keyup.enter.native="getIndexList"
          />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="getIndexList">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetIndexQuery">重置</el-button>
        </el-form-item>
      </el-form>
      <el-table :data="indexSelectList" @row-click="handleIndexRowClick" @row-dblclick="handleIndexRowDbClick" highlight-current-row max-height="400">
        <el-table-column width="50" align="center">
          <template slot-scope="scope">
            <el-radio v-model="selectedIndexId" :label="scope.row.indexId" @change="handleIndexRowChange(scope.row)">{{""}}</el-radio>
          </template>
        </el-table-column>
        <el-table-column label="检测项编码" align="center" prop="indexCode" width="150" />
        <el-table-column label="检测项名称" align="center" prop="indexName" width="150" />
        <el-table-column label="检测项类型" align="center" prop="indexType" width="120" />
        <el-table-column label="检测工具" align="center" prop="qcTool" width="120" />
        <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
      </el-table>
      <pagination
        v-show="indexSelectTotal>0"
        :total="indexSelectTotal"
        :page.sync="indexQueryParams.pageNum"
        :limit.sync="indexQueryParams.pageSize"
        @pagination="getIndexList"
      />
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="confirmIndexSelect">确 定</el-button>
        <el-button @click="indexSelectOpen = false">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 添加物料产品对话框 -->
    <el-dialog title="添加物料产品" :visible.sync="productAddOpen" width="600px" append-to-body>
      <el-form ref="productForm" :model="productForm" :rules="productRules" label-width="130px">
        <el-form-item label="产品物料编码" prop="itemId">
          <el-input v-model="productForm.itemCode" placeholder="请选择产品物料" readonly>
            <el-button slot="append" icon="el-icon-search" @click="handleSelectProduct"></el-button>
          </el-input>
        </el-form-item>
        <ItemSelect ref="itemSelect" @onSelected="onProductSelected"></ItemSelect>
        <el-form-item label="产品物料名称" prop="itemName">
          <el-input v-model="productForm.itemName" placeholder="产品物料名称" disabled />
        </el-form-item>
        <el-form-item label="规格型号" prop="specification">
          <el-input v-model="productForm.specification" placeholder="规格型号" disabled />
        </el-form-item>
        <el-form-item label="最低检测数" prop="minCheck">
          <el-input-number v-model="productForm.minCheck" :min="0" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="最大不合格数" prop="maxUnqualified">
          <el-input-number v-model="productForm.maxUnqualified" :min="0" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="单位" prop="unitOfMeasure">
          <el-select v-model="productForm.unitOfMeasure" placeholder="请选择单位" filterable style="width: 100%">
            <el-option label="mm" value="mm" />
            <el-option label="cm" value="cm" />
            <el-option label="m" value="m" />
            <el-option label="kg" value="kg" />
            <el-option label="g" value="g" />
            <el-option label="个" value="个" />
            <el-option label="件" value="件" />
            <el-option label="台" value="台" />
            <el-option label="%" value="%" />
          </el-select>
        </el-form-item>
        <el-form-item label="最大致命缺陷率" prop="crRate">
          <el-input-number v-model="productForm.crRate" :min="0" :max="100" :precision="2" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="最大严重缺陷率" prop="majRate">
          <el-input-number v-model="productForm.majRate" :min="0" :max="100" :precision="2" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="最大轻微缺陷率" prop="minRate">
          <el-input-number v-model="productForm.minRate" :min="0" :max="100" :precision="2" controls-position="right" style="width: 100%" />
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="productForm.remark" type="textarea" placeholder="请输入备注" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitProductForm">确 定</el-button>
        <el-button @click="cancelProductForm">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listQctemplate, getQctemplate, delQctemplate, addQctemplate, updateQctemplate } from '@/api/mes/qc/qctemplate'
import { listTemplateindex, addTemplateindex, updateTemplateindex, delTemplateindex } from '@/api/mes/qc/templateindex'
import { listTemplateproduct, addTemplateproduct, updateTemplateproduct, delTemplateproduct } from '@/api/mes/qc/templateproduct'
import { listQcindex } from '@/api/mes/qc/qcindex'
import { genCode } from '@/api/system/autocode/rule'
import ItemSelect from '@/components/itemSelect/single.vue'

export default {
  name: "Qctemplate",
  components: { ItemSelect },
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
      // 检测模板表格数据
      qctemplateList: [],
      // 检测项列表
      indexList: [],
      // 产品列表
      productList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 是否显示添加检测项对话框
      indexAddOpen: false,
      // 是否显示添加产品对话框
      productAddOpen: false,
      // 是否显示检测项选择对话框
      indexSelectOpen: false,
      // 检测项选择列表
      indexSelectList: [],
      // 检测项选择总数
      indexSelectTotal: 0,
      // 选中的检测项ID
      selectedIndexId: null,
      // 选中的检测项行
      selectedIndexRow: null,
      // 检测项查询参数
      indexQueryParams: {
        pageNum: 1,
        pageSize: 10,
        indexCode: null,
        indexName: null
      },
      // 自动生成标识
      autoGenFlag: false,
      // 当前激活的Tab
      activeTab: 'index',
      // 检测项选中数组
      indexSelection: [],
      // 产品选中数组
      productSelection: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        templateCode: null,
        templateName: null,
        qcType: null,
        enableFlag: null
      },
      // 检测项表单参数
      indexForm: {},
      // 产品表单参数
      productForm: {},
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        templateCode: [
          { required: true, message: '模板编号不能为空', trigger: 'blur' }
        ],
        templateName: [
          { required: true, message: '模板名称不能为空', trigger: 'blur' }
        ]
      },
      // 检测项表单校验
      indexRules: {
        indexId: [
          { required: true, message: '检测项不能为空', trigger: 'change' }
        ]
      },
      // 产品表单校验
      productRules: {
        itemId: [
          { required: true, message: '产品物料不能为空', trigger: 'change' }
        ]
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询检测模板列表 */
    getList() {
      this.loading = true;
      listQctemplate(this.queryParams).then(response => {
        this.qctemplateList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 自动生成开关变化 */
    handleAutoGenChange(autoGenFlag) {
      if (autoGenFlag) {
        genCode('QC_TEMPLATE_CODE').then(response => {
          this.form.templateCode = response;
        });
      } else {
        this.form.templateCode = null;
      }
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        templateId: null,
        templateCode: null,
        templateName: null,
        qcType: null,
        enableFlag: "Y",
        remark: null
      };
      this.indexList = [];
      this.productList = [];
      this.autoGenFlag = false;
      this.activeTab = 'index';
      this.resetForm("form");
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.templateId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加检测模板";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const templateId = row.templateId || this.ids[0];
      getQctemplate(templateId).then(response => {
        this.form = response.data
        this.form.qcType = response.data.qcTypes
        // 加载检测项列表
        listTemplateindex({ templateId: templateId }).then(res => {
          this.indexList = res.rows;
        });
        // 加载产品列表
        listTemplateproduct({ templateId: templateId }).then(res => {
          this.productList = res.rows;
        });
        this.open = true;
        this.title = "修改检测模板";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          const submitData = {
            ...this.form,
            qcTypes: this.form.qcType || '',
            indexList: this.indexList,
            productList: this.productList
          };
          if (this.form.templateId != null) {
            updateQctemplate(submitData).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addQctemplate(submitData).then(response => {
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
      const templateIds = row.templateId || this.ids.join(",");
      this.$modal.confirm('是否确认删除检测模板编号为"' + templateIds + '"的数据项？').then(function() {
        return delQctemplate(templateIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 检测项选择变化 */
    handleIndexSelectionChange(selection) {
      this.indexSelection = selection;
    },
    /** 产品选择变化 */
    handleProductSelectionChange(selection) {
      this.productSelection = selection;
    },
    /** 添加检测项 */
    handleAddIndex() {
      this.resetIndexForm()
      this.indexAddOpen = true
    },
    /** 删除检测项 */
    handleDeleteIndex() {
      if (this.indexSelection.length === 0) {
        this.$modal.msgWarning('请选择要删除的检测项');
        return;
      }
      this.indexSelection.forEach(item => {
        const index = this.indexList.indexOf(item);
        if (index > -1) {
          this.indexList.splice(index, 1);
        }
      });
      this.$modal.msgSuccess('删除成功');
    },
    /** 添加产品 */
    handleAddProduct() {
      this.resetProductForm()
      this.productAddOpen = true
    },
    /** 删除产品 */
    handleDeleteProduct() {
      if (this.productSelection.length === 0) {
        this.$modal.msgWarning('请选择要删除的产品');
        return;
      }
      this.productSelection.forEach(item => {
        const index = this.productList.indexOf(item);
        if (index > -1) {
          this.productList.splice(index, 1);
        }
      });
      this.$modal.msgSuccess('删除成功');
    },
    /** 打开检测项选择 */
    handleSelectIndex() {
      this.indexSelectOpen = true
      this.getIndexList()
    },
    /** 获取检测项列表 */
    getIndexList() {
      listQcindex(this.indexQueryParams).then(response => {
        this.indexSelectList = response.rows
        this.indexSelectTotal = response.total
      })
    },
    /** 重置检测项查询 */
    resetIndexQuery() {
      this.resetForm('indexQueryForm')
      this.getIndexList()
    },
    /** 检测项行点击 */
    handleIndexRowClick(row) {
      this.selectedIndexId = row.indexId
      this.selectedIndexRow = row
    },
    /** 检测项行双击 */
    handleIndexRowDbClick(row) {
      if (row) {
        this.selectedIndexRow = row
        this.confirmIndexSelect()
      }
    },
    /** 检测项单选变化 */
    handleIndexRowChange(row) {
      if (row) {
        this.selectedIndexRow = row
      }
    },
    /** 确认选择检测项 */
    confirmIndexSelect() {
      if (!this.selectedIndexId || !this.selectedIndexRow) {
        this.$modal.msgWarning('请选择检测项')
        return
      }
      // 填充到表单
      this.indexForm.indexId = this.selectedIndexRow.indexId
      this.indexForm.indexCode = this.selectedIndexRow.indexCode
      this.indexForm.indexName = this.selectedIndexRow.indexName
      this.indexForm.indexType = this.selectedIndexRow.indexType
      this.indexForm.qcTool = this.selectedIndexRow.qcTool
      this.indexSelectOpen = false
    },
    /** 打开产品选择 */
    handleSelectProduct() {
      this.$refs.itemSelect.showFlag = true
    },
    /** 产品选择回调 */
    onProductSelected(row) {
      if (row) {
        this.productForm.itemId = row.itemId
        this.productForm.itemCode = row.itemCode
        this.productForm.itemName = row.itemName
        this.productForm.specification = row.specification
        this.productForm.unitOfMeasure = row.unitOfMeasure
      }
    },
    /** 重置检测项表单 */
    resetIndexForm() {
      this.indexForm = {
        indexId: null,
        indexCode: null,
        indexName: null,
        indexType: null,
        qcTool: null,
        checkType: null,
        standerVal: null,
        unitOfMeasure: null,
        crMax: 0,
        crMin: 0,
        docUrl: null,
        remark: null
      }
      this.resetForm('indexForm')
    },
    /** 重置产品表单 */
    resetProductForm() {
      this.productForm = {
        itemId: null,
        itemCode: null,
        itemName: null,
        specification: null,
        unitOfMeasure: null,
        minCheck: 0,
        maxUnqualified: 0,
        crRate: 0,
        majRate: 0,
        minRate: 0,
        remark: null
      }
      this.resetForm('productForm')
    },
    /** 取消检测项表单 */
    cancelIndexForm() {
      this.indexAddOpen = false
      this.resetIndexForm()
    },
    /** 取消产品表单 */
    cancelProductForm() {
      this.productAddOpen = false
      this.resetProductForm()
    },
    /** 提交检测项表单 */
    submitIndexForm() {
      this.$refs.indexForm.validate(valid => {
        if (valid) {
          // 检查是否已存在
          const exists = this.indexList.some(item => item.indexId === this.indexForm.indexId)
          if (exists) {
            this.$modal.msgWarning('该检测项已添加')
            return
          }
          // 添加到检测项列表
          this.indexList.push({
            indexId: this.indexForm.indexId,
            indexCode: this.indexForm.indexCode,
            indexName: this.indexForm.indexName,
            indexType: this.indexForm.indexType,
            qcTool: this.indexForm.qcTool,
            checkType: this.indexForm.checkType,
            standerVal: this.indexForm.standerVal,
            unitOfMeasure: this.indexForm.unitOfMeasure,
            crMax: this.indexForm.crMax,
            crMin: this.indexForm.crMin,
            docUrl: this.indexForm.docUrl,
            remark: this.indexForm.remark
          })
          this.indexAddOpen = false
          this.resetIndexForm()
          this.$modal.msgSuccess('添加成功')
        }
      })
    },
    /** 提交产品表单 */
    submitProductForm() {
      this.$refs.productForm.validate(valid => {
        if (valid) {
          // 检查是否已存在
          const exists = this.productList.some(item => item.itemId === this.productForm.itemId)
          if (exists) {
            this.$modal.msgWarning('该产品已添加')
            return
          }
          // 添加到产品列表
          this.productList.push({
            itemId: this.productForm.itemId,
            itemCode: this.productForm.itemCode,
            itemName: this.productForm.itemName,
            specification: this.productForm.specification,
            unitOfMeasure: this.productForm.unitOfMeasure,
            minCheck: this.productForm.minCheck,
            maxUnqualified: this.productForm.maxUnqualified,
            crRate: this.productForm.crRate,
            majRate: this.productForm.majRate,
            minRate: this.productForm.minRate,
            remark: this.productForm.remark
          })
          this.productAddOpen = false
          this.resetProductForm()
          this.$modal.msgSuccess('添加成功')
        }
      })
    }
  }
};
</script>