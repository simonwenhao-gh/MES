<template>
  <div class="app-container calendar-container">
    <!-- 标签页 -->
    <el-tabs v-model="activeTab" @tab-click="handleTabChange">
      <el-tab-pane label="分类" name="category">
        <!-- 分类列表 -->
        <div class="category-list">
          <div
            v-for="category in categories"
            :key="category.value"
            :class="['category-item', { active: selectedCategory === category.value }]"
            @click="handleCategoryClick(category.value)"
          >
            <div class="category-icon">{{ category.icon }}</div>
            <div class="category-name">{{ category.label }}</div>
          </div>
        </div>
      </el-tab-pane>

      <el-tab-pane label="班组" name="team">
        <!-- 班组列表 -->
        <div class="team-list">
          <div
            v-for="team in teamList"
            :key="team.teamId"
            :class="['team-item', { active: selectedTeam === team.teamId }]"
            @click="handleTeamClick(team)"
          >
            <div class="team-name">{{ team.teamName }}</div>
            <div class="team-code">{{ team.teamCode }}</div>
          </div>
        </div>
      </el-tab-pane>
    </el-tabs>

    <!-- 日历区域 -->
    <div class="calendar-section">
      <!-- 月份导航 -->
      <el-row :gutter="10" class="mb8">
        <el-col :span="12">
          <div class="calendar-header">
            <el-button size="small" @click="prevMonth">上个月</el-button>
            <el-button size="small" type="primary" @click="goToday">今月</el-button>
            <el-button size="small" @click="nextMonth">下个月</el-button>
            <span class="current-month">{{ currentYear }}年 {{ currentMonth }}月</span>
          </div>
        </el-col>
      </el-row>

      <!-- 日历主体 -->
      <div class="calendar-body">
        <!-- 星期标题 -->
        <div class="calendar-weekdays">
          <div class="weekday-cell">一</div>
          <div class="weekday-cell">二</div>
          <div class="weekday-cell">三</div>
          <div class="weekday-cell">四</div>
          <div class="weekday-cell">五</div>
          <div class="weekday-cell">六</div>
          <div class="weekday-cell">日</div>
        </div>

        <!-- 日历格子 -->
        <div class="calendar-grid">
          <div
            v-for="(day, index) in calendarDays"
            :key="index"
            :class="['calendar-day', {
              'other-month': !day.isCurrentMonth,
              'today': day.isToday,
              'has-schedule': day.schedules && day.schedules.length > 0
            }]"
          >
            <div class="day-number">{{ day.day }}</div>
            <div class="day-lunar">{{ day.lunar }}</div>

            <!-- 显示班次信息 -->
            <div v-if="day.schedules && day.schedules.length > 0" class="schedule-list">
              <div
                v-for="(schedule, idx) in day.schedules"
                :key="idx"
                :class="['schedule-item', schedule.shiftType]"
              >
                <span class="team-label">{{ schedule.teamName }}</span>
                <span class="shift-label">{{ schedule.shiftName }}</span>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import { listPlan } from '@/api/mes/cal/plan'
import { listTeam } from '@/api/mes/cal/team'

export default {
  name: "Calendar",
  data() {
    return {
      // 标签页
      activeTab: 'category',
      // 分类数据
      categories: [
        { label: '注塑', value: 'INJECTION', icon: '🏭' },
        { label: '机加工', value: 'MACHINING', icon: '⚙️' },
        { label: '组装', value: 'ASSEMBLY', icon: '🔧' },
        { label: '仓库', value: 'WAREHOUSE', icon: '📦' }
      ],
      selectedCategory: null,
      // 班组数据
      teamList: [],
      selectedTeam: null,
      selectedTeamInfo: null,
      // 当前年月
      currentYear: new Date().getFullYear(),
      currentMonth: new Date().getMonth() + 1,
      // 日历天数数组
      calendarDays: [],
      // 排班计划数据
      planData: [],
      // 农历数据
      lunarMonths: ['正月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '冬月', '腊月'],
      lunarDays: ['初一', '初二', '初三', '初四', '初五', '初六', '初七', '初八', '初九', '初十',
                   '十一', '十二', '十三', '十四', '十五', '十六', '十七', '十八', '十九', '二十',
                   '廿一', '廿二', '廿三', '廿四', '廿五', '廿六', '廿七', '廿八', '廿九', '三十']
    }
  },
  created() {
    this.loadTeamList()
    this.loadCalendar()
  },
  methods: {
    /** 标签页切换 */
    handleTabChange(tab) {
      this.selectedCategory = null
      this.selectedTeam = null
      this.selectedTeamInfo = null
      this.loadCalendar()
    },
    /** 加载班组列表 */
    loadTeamList() {
      listTeam({ pageNum: 1, pageSize: 100 }).then(response => {
        this.teamList = response.rows || []
      })
    },
    /** 点击分类 */
    handleCategoryClick(category) {
      this.selectedCategory = category
      this.selectedTeam = null
      this.selectedTeamInfo = null
      this.loadCalendar()
    },
    /** 点击班组 */
    handleTeamClick(team) {
      this.selectedTeam = team.teamId
      this.selectedTeamInfo = team
      this.selectedCategory = null
      this.loadCalendar()
    },
    /** 加载日历 */
    loadCalendar() {
      this.loadPlanData().then(() => {
        this.generateCalendar()
      })
    },
    /** 获取排班计划数据 */
    loadPlanData() {
      const firstDay = new Date(this.currentYear, this.currentMonth - 1, 1)
      const lastDay = new Date(this.currentYear, this.currentMonth, 0)

      const params = {
        pageNum: 1,
        pageSize: 100,
        // 移除状态过滤，显示所有排班计划（包括准备中和已发布）
        params: {
          beginStartDate: this.formatDate(firstDay),
          endStartDate: this.formatDate(lastDay)
        }
      }

      // 根据选择的分类或班组过滤
      if (this.activeTab === 'category' && this.selectedCategory) {
        params.calendarType = this.selectedCategory
      }

      return listPlan(params).then(response => {
        this.planData = response.rows || []
      })
    },
    /** 生成日历数据 */
    generateCalendar() {
      const year = this.currentYear
      const month = this.currentMonth
      const firstDay = new Date(year, month - 1, 1)
      const lastDay = new Date(year, month, 0)
      const prevMonthLastDay = new Date(year, month - 1, 0)

      let firstDayWeek = firstDay.getDay()
      firstDayWeek = firstDayWeek === 0 ? 6 : firstDayWeek - 1

      const days = []
      const today = new Date()
      const todayStr = this.formatDate(today)

      // 添加上个月的日期
      for (let i = firstDayWeek - 1; i >= 0; i--) {
        const day = prevMonthLastDay.getDate() - i
        const date = new Date(year, month - 2, day)
        days.push(this.createDayObject(date, false, todayStr))
      }

      // 添加当月的日期
      for (let day = 1; day <= lastDay.getDate(); day++) {
        const date = new Date(year, month - 1, day)
        days.push(this.createDayObject(date, true, todayStr))
      }

      // 添加下个月的日期
      const remainingDays = 42 - days.length
      for (let day = 1; day <= remainingDays; day++) {
        const date = new Date(year, month, day)
        days.push(this.createDayObject(date, false, todayStr))
      }

      this.calendarDays = days
    },
    /** 创建日期对象 */
    createDayObject(date, isCurrentMonth, todayStr) {
      const dateStr = this.formatDate(date)
      const schedules = this.getSchedulesForDate(date)

      return {
        date: date,
        day: date.getDate(),
        dateStr: dateStr,
        isCurrentMonth: isCurrentMonth,
        isToday: dateStr === todayStr,
        lunar: this.getLunar(date),
        schedules: schedules
      }
    },
    /** 获取指定日期的排班信息 */
    getSchedulesForDate(date) {
      const schedules = []
      const dateTime = date.getTime()

      this.planData.forEach(plan => {
        const startTime = new Date(plan.startDate).getTime()
        const endTime = new Date(plan.endDate).getTime()

        // 检查日期是否在排班计划范围内
        if (dateTime >= startTime && dateTime <= endTime) {
          // 根据班组筛选
          if (this.activeTab === 'team' && this.selectedTeam) {
            // 班组模式:只显示选中的班组
            if (plan.teams && plan.teams.length > 0) {
              const matchedTeam = plan.teams.find(t => t.teamId === this.selectedTeam)
              if (matchedTeam && plan.shifts && plan.shifts.length > 0) {
                plan.shifts.forEach(shift => {
                  schedules.push({
                    teamName: matchedTeam.teamName,
                    shiftName: shift.shiftName,
                    startTime: shift.startTime,
                    endTime: shift.endTime,
                    shiftType: this.getShiftType(shift.startTime, shift.endTime)
                  })
                })
              }
            }
          } else if (this.activeTab === 'category' && this.selectedCategory) {
            // 分类模式:显示该分类下所有班组
            if (plan.teams && plan.teams.length > 0 && plan.shifts && plan.shifts.length > 0) {
              plan.teams.forEach(team => {
                plan.shifts.forEach(shift => {
                  schedules.push({
                    teamName: team.teamName,
                    shiftName: shift.shiftName,
                    startTime: shift.startTime,
                    endTime: shift.endTime,
                    shiftType: this.getShiftType(shift.startTime, shift.endTime)
                  })
                })
              })
            }
          }
        }
      })

      return schedules
    },
    /** 判断班次类型(白班/夜班) */
    getShiftType(startTime, endTime) {
      // startTime和endTime格式: "06:00"
      const start = parseInt(startTime.split(':')[0])

      // 白班: 6:00-18:00
      if (start >= 6 && start < 18) {
        return 'day-shift'
      }
      // 夜班: 18:00-次日6:00
      return 'night-shift'
    },
    /** 获取农历显示 */
    getLunar(date) {
      const month = date.getMonth()
      const day = date.getDate()

      if (day === 1) {
        return this.lunarMonths[month]
      } else if (day <= 30) {
        return this.lunarDays[day - 1]
      }
      return ''
    },
    /** 格式化日期 */
    formatDate(date) {
      const year = date.getFullYear()
      const month = String(date.getMonth() + 1).padStart(2, '0')
      const day = String(date.getDate()).padStart(2, '0')
      return `${year}-${month}-${day}`
    },
    /** 上个月 */
    prevMonth() {
      if (this.currentMonth === 1) {
        this.currentYear--
        this.currentMonth = 12
      } else {
        this.currentMonth--
      }
      this.loadCalendar()
    },
    /** 下个月 */
    nextMonth() {
      if (this.currentMonth === 12) {
        this.currentYear++
        this.currentMonth = 1
      } else {
        this.currentMonth++
      }
      this.loadCalendar()
    },
    /** 今天 */
    goToday() {
      const today = new Date()
      this.currentYear = today.getFullYear()
      this.currentMonth = today.getMonth() + 1
      this.loadCalendar()
    }
  }
}
</script>

<style scoped lang="scss">
.calendar-container {
  padding: 20px;
  background: #f5f5f5;
}

// 分类列表
.category-list {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  margin-bottom: 20px;
  padding: 20px;
  background: white;
  border-radius: 8px;

  .category-item {
    display: flex;
    flex-direction: column;
    align-items: center;
    padding: 30px 20px;
    border: 2px solid #dcdfe6;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.3s;

    &:hover {
      border-color: #409eff;
      box-shadow: 0 2px 12px rgba(64, 158, 255, 0.2);
      transform: translateY(-2px);
    }

    &.active {
      border-color: #409eff;
      background: #ecf5ff;
    }

    .category-icon {
      font-size: 48px;
      margin-bottom: 10px;
    }

    .category-name {
      font-size: 16px;
      font-weight: bold;
      color: #303133;
    }
  }
}

// 班组列表
.team-list {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 15px;
  margin-bottom: 20px;
  padding: 20px;
  background: white;
  border-radius: 8px;
  max-height: 300px;
  overflow-y: auto;

  .team-item {
    display: flex;
    flex-direction: column;
    padding: 20px;
    border: 2px solid #dcdfe6;
    border-radius: 8px;
    cursor: pointer;
    transition: all 0.3s;

    &:hover {
      border-color: #409eff;
      box-shadow: 0 2px 12px rgba(64, 158, 255, 0.2);
    }

    &.active {
      border-color: #409eff;
      background: #ecf5ff;
    }

    .team-name {
      font-size: 16px;
      font-weight: bold;
      color: #303133;
      margin-bottom: 5px;
    }

    .team-code {
      font-size: 12px;
      color: #909399;
    }
  }
}

// 日历区域
.calendar-section {
  background: white;
  border-radius: 8px;
  padding: 20px;
}

.calendar-header {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 20px;

  .current-month {
    font-size: 18px;
    font-weight: bold;
    margin-left: 20px;
    color: #303133;
  }
}

.calendar-body {
  background: white;
  border-radius: 8px;
}

.calendar-weekdays {
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  gap: 1px;
  margin-bottom: 10px;

  .weekday-cell {
    text-align: center;
    padding: 12px 0;
    font-weight: bold;
    color: #606266;
    background: #f5f7fa;
    border-radius: 4px;
  }
}

.calendar-grid {
  display: grid;
  grid-template-columns: repeat(7, 1fr);
  gap: 8px;
}

.calendar-day {
  min-height: 100px;
  border: 1px solid #dcdfe6;
  border-radius: 8px;
  padding: 8px;
  background: white;
  position: relative;
  display: flex;
  flex-direction: column;

  &.other-month {
    background: #f5f7fa;
    color: #c0c4cc;
  }

  &.today {
    border-color: #409eff;
    border-width: 2px;

    .day-number {
      color: #409eff;
      font-weight: bold;
    }
  }

  &.has-schedule {
    background: #f0f9ff;
  }

  .day-number {
    font-size: 18px;
    font-weight: 500;
    margin-bottom: 2px;
    color: #303133;
  }

  .day-lunar {
    font-size: 10px;
    color: #909399;
    margin-bottom: 5px;
  }

  .schedule-list {
    flex: 1;
    display: flex;
    flex-direction: column;
    gap: 3px;
    overflow-y: auto;
  }

  .schedule-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 3px 6px;
    border-radius: 4px;
    font-size: 11px;

    &.day-shift {
      background: #e1f3d8;
      color: #67c23a;
      border-left: 3px solid #67c23a;
    }

    &.night-shift {
      background: #fde2e2;
      color: #f56c6c;
      border-left: 3px solid #f56c6c;
    }

    .team-label {
      font-weight: bold;
      flex: 1;
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .shift-label {
      font-size: 10px;
      margin-left: 5px;
    }
  }
}
</style>
