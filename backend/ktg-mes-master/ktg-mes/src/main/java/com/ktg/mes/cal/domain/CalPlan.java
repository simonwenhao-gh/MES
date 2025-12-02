package com.ktg.mes.cal.domain;

import java.util.Date;
import java.util.List;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * 排班计划对象 cal_plan
 *
 * @author ktg
 * @date 2025-11-27
 */
public class CalPlan extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 计划ID */
    private Long planId;

    /** 计划编码 */
    @Excel(name = "计划编码")
    private String planCode;

    /** 计划名称 */
    @Excel(name = "计划名称")
    private String planName;

    /** 班制类型 */
    @Excel(name = "班制类型")
    private String calendarType;

    /** 开始日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date startDate;

    /** 结束日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date endDate;

    /** 轮班方式 */
    @Excel(name = "轮班方式")
    private String shiftType;

    /** 排班方式 */
    @Excel(name = "排班方式")
    private String shiftMethod;

    /** 班次数量 */
    @Excel(name = "班次数量")
    private Integer shiftCount;

    /** 状态 */
    @Excel(name = "状态")
    private String status;

    /** 预留字段1 */
    private String attr1;

    /** 预留字段2 */
    private String attr2;

    /** 预留字段3 */
    private Integer attr3;

    /** 预留字段4 */
    private Integer attr4;

    /** 班次列表 */
    private List<CalShift> shifts;

    /** 班组列表 */
    private List<CalPlanTeam> teams;

    public void setPlanId(Long planId)
    {
        this.planId = planId;
    }

    public Long getPlanId()
    {
        return planId;
    }

    public void setPlanCode(String planCode)
    {
        this.planCode = planCode;
    }

    public String getPlanCode()
    {
        return planCode;
    }

    public void setPlanName(String planName)
    {
        this.planName = planName;
    }

    public String getPlanName()
    {
        return planName;
    }

    public void setCalendarType(String calendarType)
    {
        this.calendarType = calendarType;
    }

    public String getCalendarType()
    {
        return calendarType;
    }

    public void setStartDate(Date startDate)
    {
        this.startDate = startDate;
    }

    public Date getStartDate()
    {
        return startDate;
    }

    public void setEndDate(Date endDate)
    {
        this.endDate = endDate;
    }

    public Date getEndDate()
    {
        return endDate;
    }

    public void setShiftType(String shiftType)
    {
        this.shiftType = shiftType;
    }

    public String getShiftType()
    {
        return shiftType;
    }

    public void setShiftMethod(String shiftMethod)
    {
        this.shiftMethod = shiftMethod;
    }

    public String getShiftMethod()
    {
        return shiftMethod;
    }

    public void setShiftCount(Integer shiftCount)
    {
        this.shiftCount = shiftCount;
    }

    public Integer getShiftCount()
    {
        return shiftCount;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public String getStatus()
    {
        return status;
    }

    public void setAttr1(String attr1)
    {
        this.attr1 = attr1;
    }

    public String getAttr1()
    {
        return attr1;
    }

    public void setAttr2(String attr2)
    {
        this.attr2 = attr2;
    }

    public String getAttr2()
    {
        return attr2;
    }

    public void setAttr3(Integer attr3)
    {
        this.attr3 = attr3;
    }

    public Integer getAttr3()
    {
        return attr3;
    }

    public void setAttr4(Integer attr4)
    {
        this.attr4 = attr4;
    }

    public Integer getAttr4()
    {
        return attr4;
    }

    public List<CalShift> getShifts()
    {
        return shifts;
    }

    public void setShifts(List<CalShift> shifts)
    {
        this.shifts = shifts;
    }

    public List<CalPlanTeam> getTeams()
    {
        return teams;
    }

    public void setTeams(List<CalPlanTeam> teams)
    {
        this.teams = teams;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("planId", getPlanId())
            .append("planCode", getPlanCode())
            .append("planName", getPlanName())
            .append("calendarType", getCalendarType())
            .append("startDate", getStartDate())
            .append("endDate", getEndDate())
            .append("shiftType", getShiftType())
            .append("shiftMethod", getShiftMethod())
            .append("shiftCount", getShiftCount())
            .append("status", getStatus())
            .append("remark", getRemark())
            .append("attr1", getAttr1())
            .append("attr2", getAttr2())
            .append("attr3", getAttr3())
            .append("attr4", getAttr4())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
