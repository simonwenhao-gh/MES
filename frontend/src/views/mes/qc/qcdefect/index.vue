<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="缺陷编码" prop="defectCode">
        <el-input
          v-model="queryParams.defectCode"
          placeholder="请输入缺陷编码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="检测类型" prop="indexType">
        <el-select v-model="queryParams.indexType" placeholder="请选择检测类型" clearable>
          <el-option label="外观" value="外观"></el-option>
          <el-option label="尺寸" value="尺寸"></el-option>
          <el-option label="重量" value="重量"></el-option>
          <el-option label="性能" value="性能"></el-option>
          <el-option label="成分" value="成分"></el-option>
        </el-select>
      </el-form-item>
      <el-form-item label="缺陷等级" prop="defectLevel">
        <el-select v-model="queryParams.defectLevel" placeholder="请选择缺陷等级" clearable>
          <el-option label="致命缺陷" value="致命缺陷"></el-option>
          <el-option label="严重缺陷" value="严重缺陷"></el-option>
          <el-option label="轻微缺陷" value="轻微缺陷"></el-option>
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
          v-hasPermi="['mes:qc:qcdefect:add']"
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
          v-hasPermi="['mes:qc:qcdefect:edit']"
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
          v-hasPermi="['mes:qc:qcdefect:remove']"
        >删除</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          plain
          icon="el-icon-download"
          size="mini"
          @click="handleExport"
          v-hasPermi="['mes:qc:qcdefect:export']"
        >导出</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="defectList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="缺陷编码" align="center" prop="defectCode" width="120" :show-overflow-tooltip="true"/>
      <el-table-column label="缺陷描述" align="center" prop="defectName" width="200" :show-overflow-tooltip="true"/>
      <el-table-column label="检测类型" align="center" prop="indexType" width="120"/>
      <el-table-column label="缺陷等级" align="center" prop="defectLevel" width="120"/>
      <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true"/>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="180">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:qc:qcdefect:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:qc:qcdefect:remove']"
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

    <!-- 添加或修改常见缺陷对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="600px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="16">
            <el-form-item label="缺陷编码" prop="defectCode">
              <el-input v-model="form.defectCode" placeholder="请输入缺陷编码" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label-width="10px">
              <el-switch
                v-model="autoGenFlag"
                active-color="#13ce66"
                active-text="自动生成"
                @change="handleAutoGenChange">
              </el-switch>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="12">
            <el-form-item label="检测类型" prop="indexType">
              <el-select v-model="form.indexType" placeholder="请选择检测类型" style="width: 100%">
                <el-option label="外观" value="外观"></el-option>
                <el-option label="尺寸" value="尺寸"></el-option>
                <el-option label="重量" value="重量"></el-option>
                <el-option label="性能" value="性能"></el-option>
                <el-option label="成分" value="成分"></el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="缺陷等级" prop="defectLevel">
              <el-select v-model="form.defectLevel" placeholder="请选择缺陷等级" style="width: 100%">
                <el-option label="致命缺陷" value="致命缺陷"></el-option>
                <el-option label="严重缺陷" value="严重缺陷"></el-option>
                <el-option label="轻微缺陷" value="轻微缺陷"></el-option>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="24">
            <el-form-item label="缺陷描述" prop="defectName">
              <el-input v-model="form.defectName" type="textarea" :rows="3" placeholder="请输入缺陷描述" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row :gutter="20">
          <el-col :span="24">
            <el-form-item label="备注">
              <el-input v-model="form.remark" type="textarea" :rows="3" placeholder="请输入备注" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listQcdefect, getQcdefect, delQcdefect, addQcdefect, updateQcdefect } from "@/api/mes/qc/qcdefect";
import { genCode } from "@/api/system/autocode/rule";

export default {
  name: "QcDefect",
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
      // 常见缺陷表格数据
      defectList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 自动生成编码标识
      autoGenFlag: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        defectCode: null,
        indexType: null,
        defectLevel: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        indexType: [
          { required: true, message: "检测类型不能为空", trigger: "change" }
        ],
        defectLevel: [
          { required: true, message: "缺陷等级不能为空", trigger: "change" }
        ],
        defectName: [
          { required: true, message: "缺陷描述不能为空", trigger: "blur" }
        ]
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询常见缺陷列表 */
    getList() {
      this.loading = true;
      listQcdefect(this.queryParams).then(response => {
        this.defectList = response.rows;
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
        defectId: null,
        defectCode: null,
        defectName: null,
        indexType: null,
        defectLevel: null,
        remark: null
      };
      this.autoGenFlag = false;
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
      this.ids = selection.map(item => item.defectId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加常见缺陷";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const defectId = row.defectId || this.ids[0]
      if (!defectId) {
        this.$modal.msgError("请选择要修改的缺陷记录");
        return;
      }
      getQcdefect(defectId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改常见缺陷";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.defectId != null) {
            updateQcdefect(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addQcdefect(this.form).then(response => {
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
      const defectIds = row.defectId ? [row.defectId] : this.ids;
      if (!defectIds || defectIds.length === 0) {
        this.$modal.msgError("请选择要删除的缺陷记录");
        return;
      }
      this.$modal.confirm('是否确认删除选中的常见缺陷记录？').then(function() {
        return delQcdefect(defectIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('mes/qc/qcdefect/export', {
        ...this.queryParams
      }, `qcdefect_${new Date().getTime()}.xlsx`)
    },
    /** 自动生成编码 */
    handleAutoGenChange(autoGenFlag) {
      if (autoGenFlag) {
        genCode('QC_DEFECT_CODE').then(response => {
          this.form.defectCode = response;
        });
      } else {
        this.form.defectCode = null;
      }
    }
  }
};
</script>
