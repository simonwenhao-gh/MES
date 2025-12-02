package com.ktg.mes.cal.service;

import java.util.List;
import com.ktg.mes.cal.domain.CalPlan;

/**
 * 排班计划Service接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface ICalPlanService
{
    public CalPlan selectCalPlanByPlanId(Long planId);
    public List<CalPlan> selectCalPlanList(CalPlan calPlan);
    public String checkPlanCodeUnique(CalPlan calPlan);
    public int insertCalPlan(CalPlan calPlan);
    public int updateCalPlan(CalPlan calPlan);
    public int deleteCalPlanByPlanIds(Long[] planIds);
    public int deleteCalPlanByPlanId(Long planId);
}
