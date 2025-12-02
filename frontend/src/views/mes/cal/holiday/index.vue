<template>
  <div class="app-container calendar-container">
    <!-- 头部工具栏 -->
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
            'holiday': day.isHoliday,
            'workday': day.isWorkday
          }]"
          @click="handleDayClick(day)"
        >
          <div class="day-number">{{ day.day }}</div>
          <div class="day-lunar">{{ day.lunar }}</div>
          <div v-if="day.isHoliday" class="day-tag holiday-tag">假</div>
          <div v-else-if="day.isWorkday" class="day-tag workday-tag">班</div>
        </div>
      </div>
    </div>

    <!-- 节假日设置对话框 -->
    <el-dialog :title="dialogTitle" :visible.sync="open" width="400px" append-to-body>
      <el-form ref="form" :model="form" label-width="80px">
        <el-form-item label="日期">
          <el-input v-model="form.theDay" disabled />
        </el-form-item>
        <el-form-item label="类型">
          <el-radio-group v-model="form.holidayType">
            <el-radio label="HOLIDAY">假</el-radio>
            <el-radio label="WORKDAY">班</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="form.remark" type="textarea" :rows="3" placeholder="请输入备注" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="cancel">取消</el-button>
        <el-button type="primary" @click="submitForm">确定</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listCalholiday, addCalholiday, updateCalholiday, delCalholiday } from '@/api/mes/cal/calholiday'

export default {
  name: "Holiday",
  data() {
    return {
      // 当前年月
      currentYear: new Date().getFullYear(),
      currentMonth: new Date().getMonth() + 1,
      // 日历天数数组
      calendarDays: [],
      // 节假日数据
      holidayData: {},
      // 对话框
      open: false,
      dialogTitle: '',
      // 表单
      form: {
        holidayId: null,
        theDay: null,
        holidayType: 'HOLIDAY',
        startTime: null,
        endTime: null,
        remark: ''
      },
      // 简单的农历数据（仅用于显示，可以后续扩展）
      lunarMonths: ['正月', '二月', '三月', '四月', '五月', '六月', '七月', '八月', '九月', '十月', '冬月', '腊月'],
      lunarDays: ['初一', '初二', '初三', '初四', '初五', '初六', '初七', '初八', '初九', '初十',
                   '十一', '十二', '十三', '十四', '十五', '十六', '十七', '十八', '十九', '二十',
                   '廿一', '廿二', '廿三', '廿四', '廿五', '廿六', '廿七', '廿八', '廿九', '三十']
    }
  },
  created() {
    this.loadCalendar()
  },
  methods: {
    /** 加载日历 */
    loadCalendar() {
      // 先获取节假日数据
      this.getHolidayData().then(() => {
        this.generateCalendar()
      })
    },
    /** 获取节假日数据 */
    getHolidayData() {
      const firstDay = new Date(this.currentYear, this.currentMonth - 1, 1)
      const lastDay = new Date(this.currentYear, this.currentMonth, 0)

      // 获取前后一个月的数据，确保覆盖日历显示范围
      const startDate = new Date(firstDay)
      startDate.setDate(startDate.getDate() - 35)
      const endDate = new Date(lastDay)
      endDate.setDate(endDate.getDate() + 35)

      const params = {
        pageNum: 1,
        pageSize: 100,
        params: {
          beginTheDay: this.formatDate(startDate),
          endTheDay: this.formatDate(endDate)
        }
      }

      return listCalholiday(params).then(response => {
        this.holidayData = {}
        if (response.rows) {
          response.rows.forEach(item => {
            const dateKey = this.formatDate(new Date(item.theDay))
            this.holidayData[dateKey] = item
          })
        }
      })
    },
    /** 生成日历数据 */
    generateCalendar() {
      const year = this.currentYear
      const month = this.currentMonth
      const firstDay = new Date(year, month - 1, 1)
      const lastDay = new Date(year, month, 0)
      const prevMonthLastDay = new Date(year, month - 1, 0)

      // 获取第一天是星期几（0=周日，1=周一...）
      let firstDayWeek = firstDay.getDay()
      // 转换为周一为第一天（0=周一，6=周日）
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

      // 添加下个月的日期，补足6行（42天）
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
      const holidayInfo = this.holidayData[dateStr]

      return {
        date: date,
        day: date.getDate(),
        dateStr: dateStr,
        isCurrentMonth: isCurrentMonth,
        isToday: dateStr === todayStr,
        isHoliday: holidayInfo && holidayInfo.holidayType === 'HOLIDAY',
        isWorkday: holidayInfo && holidayInfo.holidayType === 'WORKDAY',
        holidayId: holidayInfo ? holidayInfo.holidayId : null,
        lunar: this.getLunar(date)
      }
    },
    /** 获取简单的农历显示（简化版） */
    getLunar(date) {
      const month = date.getMonth()
      const day = date.getDate()

      // 简化处理：月初显示月份，其他显示日期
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
    },
    /** 点击日期 */
    handleDayClick(day) {
      if (!day.isCurrentMonth) {
        return
      }

      this.dialogTitle = '节假日设置'
      this.form = {
        holidayId: day.holidayId,
        theDay: day.dateStr,
        holidayType: day.isHoliday ? 'HOLIDAY' : (day.isWorkday ? 'WORKDAY' : 'HOLIDAY'),
        startTime: day.dateStr + ' 00:00:00',
        endTime: day.dateStr + ' 23:59:59',
        remark: ''
      }
      this.open = true
    },
    /** 取消 */
    cancel() {
      this.open = false
      this.form = {
        holidayId: null,
        theDay: null,
        holidayType: 'HOLIDAY',
        startTime: null,
        endTime: null,
        remark: ''
      }
    },
    /** 提交 */
    submitForm() {
      if (this.form.holidayId) {
        // 如果已存在，则更新或删除
        if (this.form.holidayType === 'HOLIDAY' || this.form.holidayType === 'WORKDAY') {
          updateCalholiday(this.form).then(response => {
            this.$modal.msgSuccess('修改成功')
            this.open = false
            this.loadCalendar()
          })
        } else {
          // 删除
          delCalholiday(this.form.holidayId).then(response => {
            this.$modal.msgSuccess('删除成功')
            this.open = false
            this.loadCalendar()
          })
        }
      } else {
        // 新增
        if (this.form.holidayType === 'HOLIDAY' || this.form.holidayType === 'WORKDAY') {
          addCalholiday(this.form).then(response => {
            this.$modal.msgSuccess('设置成功')
            this.open = false
            this.loadCalendar()
          })
        }
      }
    }
  }
}
</script>

<style scoped lang="scss">
.calendar-container {
  padding: 20px;
  background: #f5f5f5;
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
  padding: 20px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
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
  aspect-ratio: 1;
  border: 1px solid #dcdfe6;
  border-radius: 8px;
  padding: 10px;
  cursor: pointer;
  transition: all 0.3s;
  background: white;
  position: relative;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: flex-start;

  &:hover {
    border-color: #409eff;
    box-shadow: 0 2px 12px rgba(64, 158, 255, 0.2);
    transform: translateY(-2px);
  }

  &.other-month {
    background: #f5f7fa;
    color: #c0c4cc;
    cursor: default;

    &:hover {
      border-color: #dcdfe6;
      box-shadow: none;
      transform: none;
    }
  }

  &.today {
    border-color: #409eff;
    border-width: 2px;

    .day-number {
      color: #409eff;
      font-weight: bold;
    }
  }

  &.holiday {
    background: #f0f9ff;

    .day-number {
      color: #67c23a;
    }
  }

  &.workday {
    background: #fef0f0;

    .day-number {
      color: #f56c6c;
    }
  }

  .day-number {
    font-size: 24px;
    font-weight: 500;
    margin-bottom: 4px;
    color: #303133;
  }

  .day-lunar {
    font-size: 12px;
    color: #909399;
    margin-bottom: 4px;
  }

  .day-tag {
    position: absolute;
    top: 8px;
    right: 8px;
    padding: 2px 8px;
    border-radius: 4px;
    font-size: 12px;
    font-weight: bold;
  }

  .holiday-tag {
    background: #67c23a;
    color: white;
  }

  .workday-tag {
    background: #f56c6c;
    color: white;
  }
}
</style>
