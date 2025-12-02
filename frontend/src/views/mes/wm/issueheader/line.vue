<template>
  <div class="app-container">
    <el-row v-if="optType !='view'" :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button type="primary" plain icon="el-icon-plus" size="mini" @click="handleAdd" v-hasPermi="['mes:wm:issueheader:add']">°ž</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" plain icon="el-icon-edit" size="mini" :disabled="single" @click="handleUpdate" v-hasPermi="['mes:wm:issueheader:edit']">î9</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" plain icon="el-icon-delete" size="mini" :disabled="multiple" @click="handleDelete" v-hasPermi="['mes:wm:issueheader:remove']"> d</el-button>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="issuelineList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="i™" width="120" align="center" prop="itemCode" />
      <el-table-column label="i™ð" width="150" align="center" prop="itemName" />
      <el-table-column label="Ä<‹÷" align="center" prop="specification" />
      <el-table-column label="UM" align="center" prop="unitOfMeasure" />
      <el-table-column label="†™pÏ" align="center" prop="quantityIssued" />
      <el-table-column label="y!÷" width="100" align="center" prop="batchCode" />
      <el-table-column label="Ó“" width="100" align="center" prop="warehouseName" />
      <el-table-column label="“:" width="100" align="center" prop="locationName" />
      <el-table-column label="“M" align="center" prop="areaName" />
      <el-table-column label="è" align="center" prop="remark" :show-overflow-tooltip="true" />
      <el-table-column label="Í\" width="150" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)" v-hasPermi="['mes:wm:issueheader:edit']">î9</el-button>
          <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)" v-hasPermi="['mes:wm:issueheader:remove']"> d</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination v-show="total>0" :total="total" :page.sync="queryParams.pageNum" :limit.sync="queryParams.pageSize" @pagination="getList" />

    <el-dialog :title="title" :visible.sync="open" width="960px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="8">
            <el-form-item label="i™"  prop="itemCode">
              <el-input v-model="form.itemCode" readonly="readonly" placeholder="Please select item">
                <el-button slot="append" @click="handleSelectItem" icon="el-icon-search"></el-button>
              </el-input>
            </el-form-item>
            <ItemSelect ref="itemSelect" @onSelected="onItemSelected"></ItemSelect>
          </el-col>
          <el-col :span="8">
            <el-form-item label="i™ð" prop="itemName">
              <el-input v-model="form.itemName" readonly="readonly" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="UM" prop="unitOfMeasure">
              <el-input v-model="form.unitOfMeasure" readonly="readonly" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="8">
            <el-form-item label="Ä<‹÷" prop="specification">
              <el-input v-model="form.specification" readonly="readonly" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="†™pÏ" prop="quantityIssued">
              <el-input-number :min="0.01" v-model="form.quantityIssued" placeholder="Enter quantity" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="y!÷" prop="batchCode">
              <el-input v-model="form.batchCode" placeholder="Enter batch code" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="ú“Ó“" prop="warehouseId">
              <el-cascader v-model="warehouseInfo" :options="warehouseOptions" :props="warehouseProps" @change="handleWarehouseChanged"></el-cascader>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="è" prop="remark">
              <el-input v-model="form.remark" type="textarea" placeholder="Enter remarks" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">OK</el-button>
        <el-button @click="cancel">Cancel</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listIssueline, getIssueline, delIssueline, addIssueline, updateIssueline } from "@/api/mes/wm/issueline";
import ItemSelect  from "@/components/itemSelect/single.vue";
import { getTreeList } from "@/api/mes/wm/warehouse";

export default {
  name: "IssueLine",
  components: { ItemSelect },
  props: {
    issueId: null,
    optType: null,
    warehouseId: null,
    locationId: null,
    areaId: null
  },
  data() {
    return {
      warehouseInfo: [],
      warehouseOptions: [],
      warehouseProps: {
        multiple: false,
        value: 'pId',
        label: 'pName',
      },
      loading: true,
      ids: [],
      single: true,
      multiple: true,
      showSearch: true,
      total: 0,
      issuelineList: [],
      title: "",
      open: false,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        issueId: this.issueId,
        itemId: null,
        itemCode: null,
        itemName: null,
        specification: null,
        unitOfMeasure: null,
        quantityIssued: null,
        batchCode: null,
        warehouseId: null,
        warehouseCode: null,
        warehouseName: null,
        locationId: null,
        locationCode: null,
        locationName: null,
        areaId: null,
        areaCode: null,
        areaName: null,
      },
      form: {},
      rules: {
        itemCode: [
          { required: true, message: "Item is required", trigger: "blur" }
        ],
        quantityIssued: [
          { required: true, message: "Quantity is required", trigger: "blur" }
        ],
        warehouseId: [
          { required: true, message: "Warehouse is required" }
        ]
      }
    };
  },
  created() {
    this.getList();
    this.getWarehouseList();
  },
  methods: {
    getList() {
      this.loading = true;
      listIssueline(this.queryParams).then(response => {
        this.issuelineList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    getWarehouseList() {
      getTreeList().then(response => {
        if (response.data) {
          this.warehouseOptions = response.data.filter((el) => {
            return el.warehouseCode.indexOf('VIR') == -1;
          });
        }
        this.warehouseOptions.map(w => {
          w.children.map(l => {
            let lstr = JSON.stringify(l.children).replace(/locationId/g, 'lId').replace(/areaId/g, 'pId').replace(/areaName/g, 'pName');
            l.children = JSON.parse(lstr);
          });
          let wstr = JSON.stringify(w.children).replace(/warehouseId/g, 'wId').replace(/locationId/g, 'pId').replace(/locationName/g, 'pName');
          w.children = JSON.parse(wstr);
        });
        let ostr = JSON.stringify(this.warehouseOptions).replace(/warehouseId/g, 'pId').replace(/warehouseName/g, 'pName');
        this.warehouseOptions = JSON.parse(ostr);
      });
    },
    handleWarehouseChanged(obj) {
      if (obj != null) {
        this.form.warehouseId = obj[0];
        this.form.locationId = obj[1];
        this.form.areaId = obj[2];
      }
    },
    cancel() {
      this.open = false;
      this.reset();
    },
    reset() {
      this.form = {
        lineId: null,
        issueId: this.issueId,
        itemId: null,
        itemCode: null,
        itemName: null,
        specification: null,
        unitOfMeasure: null,
        quantityIssued: null,
        batchCode: null,
        warehouseId: this.warehouseId,
        warehouseCode: null,
        warehouseName: null,
        locationId: this.locationId,
        locationCode: null,
        locationName: null,
        areaId: this.areaId,
        areaCode: null,
        areaName: null,
        remark: null
      };
      this.warehouseInfo = [];
      this.resetForm("form");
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
      this.ids = selection.map(item => item.lineId)
      this.single = selection.length!==1
      this.multiple = !selection.length
    },
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "Add Material Line";
    },
    handleUpdate(row) {
      this.reset();
      const lineId = row.lineId || this.ids
      getIssueline(lineId).then(response => {
        this.form = response.data;
        this.warehouseInfo = [this.form.warehouseId, this.form.locationId, this.form.areaId];
        this.open = true;
        this.title = "Edit Material Line";
      });
    },
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.lineId != null) {
            updateIssueline(this.form).then(response => {
              this.$modal.msgSuccess("Update successful");
              this.open = false;
              this.getList();
            });
          } else {
            addIssueline(this.form).then(response => {
              this.$modal.msgSuccess("Add successful");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    handleDelete(row) {
      const lineIds = row.lineId || this.ids;
      this.$modal.confirm('Confirm delete?').then(function() {
        return delIssueline(lineIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("Delete successful");
      }).catch(() => {});
    },
    handleSelectItem() {
      this.$refs.itemSelect.showFlag = true;
    },
    onItemSelected(row) {
      if (row) {
        this.form.itemId = row.itemId;
        this.form.itemCode = row.itemCode;
        this.form.itemName = row.itemName;
        this.form.specification = row.specification;
        this.form.unitOfMeasure = row.unitOfMeasure;
      }
    },
  }
};
</script>
