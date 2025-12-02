<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" size="small" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="班组编号" prop="teamCode">
        <el-input
          v-model="queryParams.teamCode"
          placeholder="请输入班组编号"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="班组名称" prop="teamName">
        <el-input
          v-model="queryParams.teamName"
          placeholder="请输入班组名称"
          clearable
          @keyup.enter.native="handleQuery"
        />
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
          v-hasPermi="['mes:cal:team:add']"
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
          v-hasPermi="['mes:cal:team:edit']"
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
          v-hasPermi="['mes:cal:team:remove']"
        >删除</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="teamList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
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
            v-hasPermi="['mes:cal:team:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:cal:team:remove']"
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

    <!-- 添加或修改班组对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="70%" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="班组编号" prop="teamCode">
              <el-input v-model="form.teamCode" placeholder="请输入班组编号" maxlength="64" :disabled="autoGenFlag" />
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
            <el-form-item label="班组名称" prop="teamName">
              <el-input v-model="form.teamName" placeholder="请输入班组名称" maxlength="200" />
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
          <el-col :span="24">
            <el-form-item label="备注">
              <el-input v-model="form.remark" type="textarea" placeholder="请输入备注" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>

      <!-- 项目组成员列表 -->
      <el-divider content-position="left">项目组成员</el-divider>
      <el-row :gutter="10" class="mb8">
        <el-col :span="1.5">
          <el-button
            type="primary"
            icon="el-icon-plus"
            size="mini"
            @click="handleAddMember"
          >新增</el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="danger"
            icon="el-icon-delete"
            size="mini"
            :disabled="memberMultiple"
            @click="handleDeleteMembers"
          >删除</el-button>
        </el-col>
        <el-col :span="1.5">
          <el-button
            type="warning"
            icon="el-icon-download"
            size="mini"
            @click="handleExportMembers"
          >导出</el-button>
        </el-col>
      </el-row>
      <el-table :data="memberList" style="width: 100%" @selection-change="handleMemberSelectionChange">
        <el-table-column type="selection" width="55" align="center" />
        <el-table-column label="用户名" align="center" prop="userName" width="150" />
        <el-table-column label="用户昵称" align="center" prop="nickName" width="150" />
        <el-table-column label="手机号码" align="center" prop="tel" width="150" />
        <el-table-column label="部门" align="center" prop="deptName" />
        <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
        <el-table-column label="操作" align="center" width="100">
          <template slot-scope="scope">
            <el-button
              size="mini"
              type="text"
              icon="el-icon-delete"
              @click="handleDeleteMember(scope.$index)"
            >删除</el-button>
          </template>
        </el-table-column>
      </el-table>

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

    <!-- 人员选择对话框 -->
    <el-dialog title="人员选择" :visible.sync="userSelectOpen" width="75%" append-to-body>
      <el-row :gutter="20">
        <!-- 部门数据 -->
        <el-col :span="4" :xs="24">
          <div class="head-container">
            <el-input
              v-model="deptName"
              placeholder="请输入部门名称"
              clearable
              size="small"
              prefix-icon="el-icon-search"
              style="margin-bottom: 20px"
            />
          </div>
          <div class="head-container">
            <el-tree
              :data="deptOptions"
              :props="deptProps"
              :expand-on-click-node="false"
              :filter-node-method="filterNode"
              ref="tree"
              node-key="id"
              default-expand-all
              highlight-current
              @node-click="handleNodeClick"
            />
          </div>
        </el-col>
        <!-- 用户数据 -->
        <el-col :span="20" :xs="24">
          <el-form :model="userQueryParams" ref="userQueryForm" size="small" :inline="true" label-width="68px">
            <el-form-item label="用户名称" prop="userName">
              <el-input
                v-model="userQueryParams.userName"
                placeholder="请输入用户名称"
                clearable
                style="width: 240px"
                @keyup.enter.native="getUserList"
              />
            </el-form-item>
            <el-form-item label="手机号码" prop="phonenumber">
              <el-input
                v-model="userQueryParams.phonenumber"
                placeholder="请输入手机号码"
                clearable
                style="width: 240px"
                @keyup.enter.native="getUserList"
              />
            </el-form-item>
            <el-form-item>
              <el-button type="primary" icon="el-icon-search" size="mini" @click="getUserList">搜索</el-button>
              <el-button icon="el-icon-refresh" size="mini" @click="resetUserQuery">重置</el-button>
            </el-form-item>
          </el-form>

          <el-table v-loading="userLoading" :data="userList" @selection-change="handleUserSelectionChange">
            <el-table-column type="selection" width="50" align="center" />
            <el-table-column label="用户名" align="center" prop="userName" width="120" />
            <el-table-column label="用户昵称" align="center" prop="nickName" width="120" />
            <el-table-column label="部门" align="center" prop="dept.deptName" :show-overflow-tooltip="true" />
            <el-table-column label="手机号码" align="center" prop="phonenumber" width="120" />
            <el-table-column label="状态" align="center" width="100">
              <template slot-scope="scope">
                <el-switch
                  v-model="scope.row.status"
                  active-value="0"
                  inactive-value="1"
                  disabled
                ></el-switch>
              </template>
            </el-table-column>
            <el-table-column label="创建时间" align="center" prop="createTime" width="160">
              <template slot-scope="scope">
                <span>{{ parseTime(scope.row.createTime) }}</span>
              </template>
            </el-table-column>
          </el-table>

          <pagination
            v-show="userTotal>0"
            :total="userTotal"
            :page.sync="userQueryParams.pageNum"
            :limit.sync="userQueryParams.pageSize"
            @pagination="getUserList"
          />
        </el-col>
      </el-row>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="confirmSelectUser">确 定</el-button>
        <el-button @click="userSelectOpen = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listTeam, getTeam, addTeam, updateTeam, delTeam } from '@/api/mes/cal/team'
import { listTeammember, addTeammember, delTeammember } from '@/api/mes/cal/teammember'
import { listUser } from '@/api/system/user'
import { treeselect } from '@/api/system/dept'
import { genCode } from '@/api/system/autocode/rule'

export default {
  name: 'Team',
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
      // 班组表格数据
      teamList: [],
      // 弹出层标题
      title: '',
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        teamCode: null,
        teamName: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        teamCode: [
          { required: true, message: '班组编号不能为空', trigger: 'blur' }
        ],
        teamName: [
          { required: true, message: '班组名称不能为空', trigger: 'blur' }
        ],
        calendarType: [
          { required: true, message: '班制类型不能为空', trigger: 'change' }
        ]
      },
      // 班组成员列表
      memberList: [],
      // 自动生成编号标识
      autoGenFlag: false,
      // 选中的成员
      selectedMembers: [],
      // 成员删除按钮禁用状态
      memberMultiple: true,
      // 用户选择对话框
      userSelectOpen: false,
      // 用户表格数据
      userList: [],
      // 用户查询参数
      userQueryParams: {
        pageNum: 1,
        pageSize: 10,
        userName: null,
        phonenumber: null,
        deptId: null
      },
      // 用户总条数
      userTotal: 0,
      // 用户加载状态
      userLoading: false,
      // 选中的用户
      selectedUsers: [],
      // 部门树选项
      deptOptions: [],
      // 部门名称
      deptName: '',
      // 部门树配置
      deptProps: {
        children: 'children',
        label: 'label'
      }
    }
  },
  watch: {
    // 根据名称筛选部门树
    deptName(val) {
      this.$refs.tree.filter(val)
    }
  },
  created() {
    this.getList()
    this.getDeptTree()
  },
  methods: {
    /** 查询班组列表 */
    getList() {
      this.loading = true
      listTeam(this.queryParams).then(response => {
        this.teamList = response.rows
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
        teamId: null,
        teamCode: null,
        teamName: null,
        calendarType: null,
        remark: null
      }
      this.memberList = []
      this.autoGenFlag = false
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
      this.ids = selection.map(item => item.teamId)
      this.single = selection.length !== 1
      this.multiple = !selection.length
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset()
      this.open = true
      this.title = '添加班组'
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset()
      const teamId = row.teamId || this.ids[0]
      getTeam(teamId).then(response => {
        this.form = response.data
        // 加载班组成员
        listTeammember({ teamId: teamId }).then(res => {
          this.memberList = res.rows
        })
        this.open = true
        this.title = '修改班组'
      })
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs['form'].validate(valid => {
        if (valid) {
          const submitData = {
            ...this.form,
            members: this.memberList
          }
          if (this.form.teamId != null) {
            updateTeam(submitData).then(response => {
              this.$modal.msgSuccess('修改成功')
              this.open = false
              this.getList()
            })
          } else {
            addTeam(submitData).then(response => {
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
      const teamIds = row.teamId || this.ids.join(',')
      this.$modal.confirm('是否确认删除班组编号为"' + teamIds + '"的数据项？').then(function() {
        return delTeam(teamIds)
      }).then(() => {
        this.getList()
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    /** 自动生成编号开关 */
    handleAutoGenChange(autoGenFlag) {
      if (autoGenFlag) {
        genCode('CAL_TEAM_CODE').then(response => {
          this.form.teamCode = response
        })
      } else {
        this.form.teamCode = null
      }
    },
    /** 新增成员按钮 */
    handleAddMember() {
      this.userSelectOpen = true
      this.getUserList()
    },
    /** 删除成员 */
    handleDeleteMember(index) {
      this.memberList.splice(index, 1)
    },
    /** 成员多选框选中数据 */
    handleMemberSelectionChange(selection) {
      this.selectedMembers = selection
      this.memberMultiple = !selection.length
    },
    /** 批量删除成员 */
    handleDeleteMembers() {
      if (this.selectedMembers.length === 0) {
        this.$modal.msgWarning('请至少选择一个成员')
        return
      }
      this.$modal.confirm('是否确认删除选中的成员?').then(() => {
        const selectedUserIds = this.selectedMembers.map(m => m.userId)
        this.memberList = this.memberList.filter(m => !selectedUserIds.includes(m.userId))
        this.$modal.msgSuccess('删除成功')
      }).catch(() => {})
    },
    /** 导出成员列表 */
    handleExportMembers() {
      if (this.memberList.length === 0) {
        this.$modal.msgWarning('暂无成员可导出')
        return
      }
      // 生成CSV格式数据
      const headers = ['用户名', '用户昵称', '手机号码', '部门', '备注']
      const fields = ['userName', 'nickName', 'tel', 'deptName', 'remark']

      let csvContent = '\uFEFF' + headers.join(',') + '\n'
      this.memberList.forEach(row => {
        const rowData = fields.map(field => {
          const value = row[field] || ''
          return `"${value}"`
        })
        csvContent += rowData.join(',') + '\n'
      })

      // 创建下载链接
      const blob = new Blob([csvContent], { type: 'text/csv;charset=utf-8;' })
      const link = document.createElement('a')
      const url = URL.createObjectURL(blob)
      link.setAttribute('href', url)
      link.setAttribute('download', `班组成员_${new Date().getTime()}.csv`)
      link.style.visibility = 'hidden'
      document.body.appendChild(link)
      link.click()
      document.body.removeChild(link)
    },
    /** 查询部门下拉树结构 */
    getDeptTree() {
      treeselect().then(response => {
        this.deptOptions = response.data
      })
    },
    // 筛选节点
    filterNode(value, data) {
      if (!value) return true
      return data.label.indexOf(value) !== -1
    },
    // 节点单击事件
    handleNodeClick(data) {
      this.userQueryParams.deptId = data.id
      this.getUserList()
    },
    /** 查询用户列表 */
    getUserList() {
      this.userLoading = true
      listUser(this.userQueryParams).then(response => {
        this.userList = response.rows
        this.userTotal = response.total
        this.userLoading = false
      })
    },
    /** 重置用户查询 */
    resetUserQuery() {
      this.userQueryParams.deptId = null
      this.resetForm('userQueryForm')
      this.getUserList()
    },
    /** 用户多选框选中数据 */
    handleUserSelectionChange(selection) {
      this.selectedUsers = selection
    },
    /** 确认选择用户 */
    confirmSelectUser() {
      if (this.selectedUsers.length === 0) {
        this.$modal.msgWarning('请至少选择一个用户')
        return
      }

      // 检查是否已经添加
      const existUserIds = this.memberList.map(m => m.userId)
      const newMembers = this.selectedUsers
        .filter(user => !existUserIds.includes(user.userId))
        .map(user => ({
          userId: user.userId,
          userName: user.userName,
          nickName: user.nickName,
          tel: user.phonenumber,
          deptName: user.dept ? user.dept.deptName : ''
        }))

      if (newMembers.length === 0) {
        this.$modal.msgWarning('选择的用户已存在')
        return
      }

      this.memberList.push(...newMembers)
      this.userSelectOpen = false
      this.$modal.msgSuccess(`成功添加${newMembers.length}个成员`)
    }
  }
}
</script>
