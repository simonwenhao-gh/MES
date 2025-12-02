package com.ktg.mes.cal.mapper;

import java.util.List;
import com.ktg.mes.cal.domain.CalPlan;

/**
 * 排班计划Mapper接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface CalPlanMapper
{
    public CalPlan selectCalPlanByPlanId(Long planId);
    public List<CalPlan> selectCalPlanList(CalPlan calPlan);
    public int insertCalPlan(CalPlan calPlan);
    public int updateCalPlan(CalPlan calPlan);
    public int deleteCalPlanByPlanId(Long planId);
    public int deleteCalPlanByPlanIds(Long[] planIds);
    public CalPlan checkPlanCodeUnique(CalPlan calPlan);
}
