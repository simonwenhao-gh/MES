<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="计划编号" prop="planCode">
        <el-input
          v-model="queryParams.planCode"
          placeholder="请输入计划编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="计划名称" prop="planName">
        <el-input
          v-model="queryParams.planName"
          placeholder="请输入计划名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="班组类型" prop="calendarType">
        <el-select v-model="queryParams.calendarType" placeholder="请选择班组类型" clearable style="width: 100%">
          <el-option label="注塑" value="INJECTION" />
          <el-option label="机加工" value="MACHINING" />
          <el-option label="组装" value="ASSEMBLY" />
          <el-option label="仓库" value="WAREHOUSE" />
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
          v-hasPermi="['mes:cal:plan:add']"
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
          v-hasPermi="['mes:cal:plan:edit']"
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
          v-hasPermi="['mes:cal:plan:remove']"
        >删除</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="planList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="计划编号" align="center" prop="planCode" width="150" />
      <el-table-column label="计划名称" align="center" prop="planName" width="180" />
      <el-table-column label="开始日期" align="center" prop="startDate" width="120">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.startDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="结束日期" align="center" prop="endDate" width="120">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.endDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="班组类型" align="center" prop="calendarType" width="120">
        <template slot-scope="scope">
          <span v-if="scope.row.calendarType === 'INJECTION'">注塑</span>
          <span v-else-if="scope.row.calendarType === 'MACHINING'">机加工</span>
          <span v-else-if="scope.row.calendarType === 'ASSEMBLY'">组装</span>
          <span v-else-if="scope.row.calendarType === 'WAREHOUSE'">仓库</span>
          <span v-else>{{ scope.row.calendarType }}</span>
        </template>
      </el-table-column>
      <el-table-column label="轮班方式" align="center" prop="shiftType" width="120">
        <template slot-scope="scope">
          <span v-if="scope.row.shiftType === 'DAY_SHIFT'">白班</span>
          <span v-else-if="scope.row.shiftType === 'TWO_SHIFT'">两班倒</span>
          <span v-else-if="scope.row.shiftType === 'THREE_SHIFT'">三班倒</span>
          <span v-else>{{ scope.row.shiftType }}</span>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
      <el-table-column label="创建时间" align="center" prop="createTime" width="160">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.createTime) }}</span>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="180">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:cal:plan:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:cal:plan:remove']"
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

    <!-- 添加或修改排班计划对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="80%" append-to-body @close="cancel">
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="计划编号" prop="planCode">
              <el-input v-model="form.planCode" placeholder="请输入计划编号" maxlength="64" :disabled="autoGenFlag" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="自动生成">
              <el-switch
                v-model="autoGenFlag"
                active-color="#13ce66"
                active-text="自动生成"
                @change="handleAutoGenChange">
              </el-switch>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="计划名称" prop="planName">
              <el-input v-model="form.planName" placeholder="请输入计划名称" maxlength="200" />
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="班组类型" prop="calendarType">
              <el-select v-model="form.calendarType" placeholder="请选择班组类型" style="width: 100%">
                <el-option label="注塑" value="INJECTION" />
                <el-option label="机加工" value="MACHINING" />
                <el-option label="组装" value="ASSEMBLY" />
                <el-option label="仓库" value="WAREHOUSE" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="开始日期" prop="startDate">
              <el-date-picker
                v-model="form.startDate"
                type="date"
                value-format="yyyy-MM-dd"
                placeholder="请选择开始日期"
                style="width: 100%">
              </el-date-picker>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="结束日期" prop="endDate">
              <el-date-picker
                v-model="form.endDate"
                type="date"
                value-format="yyyy-MM-dd"
                placeholder="请选择结束日期"
                style="width: 100%">
              </el-date-picker>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="轮班方式" prop="shiftType">
              <el-radio-group v-model="form.shiftType">
                <el-radio label="DAY_SHIFT">白班</el-radio>
                <el-radio label="TWO_SHIFT">两班倒</el-radio>
                <el-radio label="THREE_SHIFT">三班倒</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="倒班方式" prop="shiftMethod">
              <el-select v-model="form.shiftMethod" placeholder="请选择倒班方式" style="width: 100%">
                <el-option label="每周" value="WEEKLY" />
                <el-option label="每半月" value="BIWEEKLY" />
                <el-option label="每月" value="MONTHLY" />
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="24">
            <el-form-item label="备注">
              <el-input v-model="form.remark" type="textarea" placeholder="请输入备注" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>

      <!-- Tab切换 -->
      <el-tabs v-model="activeTab" type="border-card">
        <!-- 班次标签页 -->
        <el-tab-pane label="班次" name="shift">
          <el-row :gutter="10" class="mb8">
            <el-col :span="1.5">
              <el-button
                type="primary"
                icon="el-icon-plus"
                size="mini"
                @click="handleAddShift"
              >新增班次</el-button>
            </el-col>
          </el-row>
          <el-table :data="shiftList" style="width: 100%" max-height="400">
            <el-table-column label="序号" type="index" width="60" align="center" />
            <el-table-column label="班次名称" align="center" prop="shiftName" width="150">
              <template slot-scope="scope">
                <el-input v-model="scope.row.shiftName" placeholder="请输入班次名称" size="small" />
              </template>
            </el-table-column>
            <el-table-column label="开始时间" align="center" prop="startTime" width="180">
              <template slot-scope="scope">
                <el-time-picker
                  v-model="scope.row.startTime"
                  value-format="HH:mm:ss"
                  format="HH:mm:ss"
                  placeholder="请选择开始时间"
                  size="small"
                  style="width: 100%">
                </el-time-picker>
              </template>
            </el-table-column>
            <el-table-column label="结束时间" align="center" prop="endTime" width="180">
              <template slot-scope="scope">
                <el-time-picker
                  v-model="scope.row.endTime"
                  value-format="HH:mm:ss"
                  format="HH:mm:ss"
                  placeholder="请选择结束时间"
                  size="small"
                  style="width: 100%">
                </el-time-picker>
              </template>
            </el-table-column>
            <el-table-column label="备注" align="center" prop="remark">
              <template slot-scope="scope">
                <el-input v-model="scope.row.remark" placeholder="请输入备注" size="small" />
              </template>
            </el-table-column>
            <el-table-column label="操作" align="center" width="100">
              <template slot-scope="scope">
                <el-button
                  size="mini"
                  type="text"
                  icon="el-icon-delete"
                  @click="handleDeleteShift(scope.$index)"
                >删除</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>

        <!-- 班组标签页 -->
        <el-tab-pane label="班组" name="team">
          <el-row :gutter="10" class="mb8">
            <el-col :span="1.5">
              <el-button
                type="primary"
                icon="el-icon-plus"
                size="mini"
                @click="handleAddTeam"
              >添加班组</el-button>
            </el-col>
          </el-row>
          <el-table :data="teamList" style="width: 100%" max-height="400">
            <el-table-column label="班组编号" align="center" prop="teamCode" width="150" />
            <el-table-column label="班组名称" align="center" prop="teamName" width="180" />
            <el-table-column label="成员" align="center" prop="members">
              <template slot-scope="scope">
                <span v-if="scope.row.members && scope.row.members.length > 0">
                  {{ scope.row.members.join(', ') }}
                </span>
                <span v-else style="color: #999">暂无数据</span>
              </template>
            </el-table-column>
            <el-table-column label="操作" align="center" width="100">
              <template slot-scope="scope">
                <el-button
                  size="mini"
                  type="text"
                  icon="el-icon-delete"
                  @click="handleDeleteTeam(scope.$index)"
                >删除</el-button>
              </template>
            </el-table-column>
          </el-table>
        </el-tab-pane>
      </el-tabs>

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 选择班组对话框 -->
    <el-dialog title="选择班组" :visible.sync="teamSelectOpen" width="70%" append-to-body>
      <el-form :model="teamQueryParams" ref="teamQueryForm" size="small" :inline="true" label-width="80px">
        <el-form-item label="班组编号" prop="teamCode">
          <el-input
            v-model="teamQueryParams.teamCode"
            placeholder="请输入班组编号"
            clearable
            style="width: 200px"
            @keyup.enter.native="getTeamList"
          />
        </el-form-item>
        <el-form-item label="班组名称" prop="teamName">
          <el-input
            v-model="teamQueryParams.teamName"
            placeholder="请输入班组名称"
            clearable
            style="width: 200px"
            @keyup.enter.native="getTeamList"
          />
        </el-form-item>
        <el-form-item>
          <el-button type="primary" icon="el-icon-search" size="mini" @click="getTeamList">搜索</el-button>
          <el-button icon="el-icon-refresh" size="mini" @click="resetTeamQuery">重置</el-button>
        </el-form-item>
      </el-form>

      <el-table
        v-loading="teamLoading"
        :data="allTeamList"
        @selection-change="handleTeamSelectionChange"
        max-height="400">
        <el-table-column type="selection" width="50" align="center" />
        <el-table-column label="班组编号" align="center" prop="teamCode" width="150" />
        <el-table-column label="班组名称" align="center" prop="teamName" width="180" />
        <el-table-column label="班组类型" align="center" prop="calendarType" width="120">
          <template slot-scope="scope">
            <span v-if="scope.row.calendarType === 'INJECTION'">注塑</span>
            <span v-else-if="scope.row.calendarType === 'MACHINING'">机加工</span>
            <span v-else-if="scope.row.calendarType === 'ASSEMBLY'">组装</span>
            <span v-else-if="scope.row.calendarType === 'WAREHOUSE'">仓库</span>
            <span v-else>{{ scope.row.calendarType }}</span>
          </template>
        </el-table-column>
        <el-table-column label="成员数" align="center" width="100">
          <template slot-scope="scope">
            {{ scope.row.members ? scope.row.members.length : 0 }}
          </template>
        </el-table-column>
        <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
      </el-table>

      <pagination
        v-show="teamTotal>0"
        :total="teamTotal"
        :page.sync="teamQueryParams.pageNum"
        :limit.sync="teamQueryParams.pageSize"
        @pagination="getTeamList"
      />

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="confirmSelectTeam">确 定</el-button>
        <el-button @click="teamSelectOpen = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listPlan, getPlan, delPlan, addPlan, updatePlan } from '@/api/mes/cal/plan'
import { listTeam } from '@/api/mes/cal/team'
import { genCode } from '@/api/system/autocode/rule'

export default {
  name: 'Plan',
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
      // 排班计划表格数据
      planList: [],
      // 弹出层标题
      title: '',
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        planCode: null,
        planName: null,
        calendarType: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        planCode: [
          { required: true, message: '计划编号不能为空', trigger: 'blur' }
        ],
        planName: [
          { required: true, message: '计划名称不能为空', trigger: 'blur' }
        ],
        startDate: [
          { required: true, message: '开始日期不能为空', trigger: 'change' }
        ],
        endDate: [
          { required: true, message: '结束日期不能为空', trigger: 'change' }
        ],
        calendarType: [
          { required: true, message: '班组类型不能为空', trigger: 'change' }
        ]
      },
      // 自动生成编号标识
      autoGenFlag: false,
      // 当前激活的Tab
      activeTab: 'shift',
      // 班次列表
      shiftList: [],
      // 班组列表
      teamList: [],
      // 班组选择对话框
      teamSelectOpen: false,
      // 所有班组列表
      allTeamList: [],
      // 班组查询参数
      teamQueryParams: {
        pageNum: 1,
        pageSize: 10,
        teamCode: null,
        teamName: null
      },
      // 班组总条数
      teamTotal: 0,
      // 班组加载状态
      teamLoading: false,
      // 选中的班组
      selectedTeams: []
    }
  },
  created() {
    this.getList()
  },
  methods: {
    /** 查询排班计划列表 */
    getList() {
      this.loading = true
      listPlan(this.queryParams).then(response => {
        this.planList = response.rows
        this.total = response.total
        this.loading = false
      })
    },
    // 取消按钮
    cancel() {
      this.open = false
      this.reset()
    },
    // 表单重置
    reset() {
      this.form = {
        planId: null,
        planCode: null,
        planName: null,
        startDate: null,
        endDate: null,
        calendarType: null,
        shiftType: null,
        shiftMethod: null,
        status: 'PREPARE',
        remark: null
      }
      this.shiftList = []
      this.teamList = []
      this.autoGenFlag = false
      this.activeTab = 'shift'
      this.resetForm('form')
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
      this.ids = selection.map(item => item.planId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '添加排班计划'
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const planId = row.planId || this.ids[0]
      getPlan(planId).then(response => {
        this.form = response.data
        this.shiftList = response.data.shifts || []
        this.teamList = response.data.teams || []
        this.open = true
        this.title = '修改排班计划'
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs['form'].validate(valid => {
        if (valid) {
          // 验证开始日期和结束日期
          if (this.form.startDate && this.form.endDate) {
            const startDate = new Date(this.form.startDate)
            const endDate = new Date(this.form.endDate)
            if (startDate > endDate) {
              this.$modal.msgWarning('开始日期不能晚于结束日期')
              return
            }
          }

          const submitData = {
            ...this.form,
            shifts: this.shiftList,
            teams: this.teamList
          }

          if (this.form.planId != null) {
            updatePlan(submitData).then(response => {
              this.$modal.msgSuccess('修改成功')
              this.open = false
              this.getList()
            })
          } else {
            addPlan(submitData).then(response => {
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
      const planIds = row.planId || this.ids.join(',')
      this.$modal.confirm('是否确认删除排班计划编号为"' + planIds + '"的数据项？').then(function() {
        return delPlan(planIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    /** 自动生成编号开关 */
    handleAutoGenChange(autoGenFlag) {
      if (autoGenFlag) {
        genCode('CAL_PLAN_CODE').then(response => {
          this.form.planCode = response
        })
      } else {
        this.form.planCode = null
      }
    },
    /** 新增班次 */
    handleAddShift() {
      this.shiftList.push({
        shiftName: '',
        startTime: '',
        endTime: '',
        remark: ''
      })
    },
    /** 删除班次 */
    handleDeleteShift(index) {
      this.shiftList.splice(index, 1)
    },
    /** 添加班组 */
    handleAddTeam() {
      this.teamSelectOpen = true
      this.getTeamList()
    },
    /** 删除班组 */
    handleDeleteTeam(index) {
      this.teamList.splice(index, 1)
    },
    /** 查询班组列表 */
    getTeamList() {
      this.teamLoading = true
      listTeam(this.teamQueryParams).then(response => {
        this.allTeamList = response.rows
        this.teamTotal = response.total
        this.teamLoading = false
      })
    },
    /** 重置班组查询 */
    resetTeamQuery() {
      this.resetForm('teamQueryForm')
      this.getTeamList()
    },
    /** 班组多选框选中数据 */
    handleTeamSelectionChange(selection) {
      this.selectedTeams = selection
    },
    /** 确认选择班组 */
    confirmSelectTeam() {
      if (this.selectedTeams.length === 0) {
        this.$modal.msgWarning('请至少选择一个班组')
        return
      }

      // 检查是否已经添加
      const existTeamIds = this.teamList.map(t => t.teamId)
      const newTeams = this.selectedTeams
        .filter(team => !existTeamIds.includes(team.teamId))
        .map(team => ({
          teamId: team.teamId,
          teamCode: team.teamCode,
          teamName: team.teamName,
          calendarType: team.calendarType,
          members: team.members || []
        }))

      if (newTeams.length === 0) {
        this.$modal.msgWarning('选择的班组已存在')
        return
      }

      this.teamList.push(...newTeams)
      this.teamSelectOpen = false
      this.$modal.msgSuccess(`成功添加${newTeams.length}个班组`)
    }
  }
}
</script>

<style scoped>
.mb8 {
  margin-bottom: 8px;
}
</style>
