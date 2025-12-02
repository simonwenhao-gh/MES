package com.ktg.mes.cal.service.impl;

import java.util.List;
import com.ktg.common.utils.DateUtils;
import com.ktg.common.constant.UserConstants;
import com.ktg.common.utils.StringUtils;
import com.ktg.mes.cal.domain.CalShift;
import com.ktg.mes.cal.domain.CalPlanTeam;
import com.ktg.mes.cal.mapper.CalShiftMapper;
import com.ktg.mes.cal.mapper.CalPlanTeamMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.cal.mapper.CalPlanMapper;
import com.ktg.mes.cal.domain.CalPlan;
import com.ktg.mes.cal.service.ICalPlanService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 排班计划Service业务层处理
 *
 * @author ktg
 * @date 2025-11-27
 */
@Service
public class CalPlanServiceImpl implements ICalPlanService
{
    @Autowired
    private CalPlanMapper calPlanMapper;

    @Autowired
    private CalShiftMapper calShiftMapper;

    @Autowired
    private CalPlanTeamMapper calPlanTeamMapper;

    @Override
    public CalPlan selectCalPlanByPlanId(Long planId)
    {
        return calPlanMapper.selectCalPlanByPlanId(planId);
    }

    @Override
    public List<CalPlan> selectCalPlanList(CalPlan calPlan)
    {
        return calPlanMapper.selectCalPlanList(calPlan);
    }

    @Override
    public String checkPlanCodeUnique(CalPlan calPlan)
    {
        CalPlan plan = calPlanMapper.checkPlanCodeUnique(calPlan);
        Long planId = calPlan.getPlanId() == null ? -1L : calPlan.getPlanId();
        if (StringUtils.isNotNull(plan) && plan.getPlanId().longValue() != planId.longValue())
        {
            return UserConstants.NOT_UNIQUE;
        }
        return UserConstants.UNIQUE;
    }

    @Override
    @Transactional
    public int insertCalPlan(CalPlan calPlan)
    {
        calPlan.setCreateTime(DateUtils.getNowDate());
        int rows = calPlanMapper.insertCalPlan(calPlan);

        // 保存班次列表
        if (calPlan.getShifts() != null && !calPlan.getShifts().isEmpty()) {
            int orderNum = 1;
            for (CalShift shift : calPlan.getShifts()) {
                shift.setPlanId(calPlan.getPlanId());
                shift.setOrderNum(orderNum++);
                calShiftMapper.insertCalShift(shift);
            }
        }

        // 保存班组列表
        if (calPlan.getTeams() != null && !calPlan.getTeams().isEmpty()) {
            for (CalPlanTeam team : calPlan.getTeams()) {
                team.setPlanId(calPlan.getPlanId());
                calPlanTeamMapper.insertCalPlanTeam(team);
            }
        }

        return rows;
    }

    @Override
    @Transactional
    public int updateCalPlan(CalPlan calPlan)
    {
        calPlan.setUpdateTime(DateUtils.getNowDate());
        int rows = calPlanMapper.updateCalPlan(calPlan);

        // 先删除原有的班次和班组
        calShiftMapper.deleteByPlanId(calPlan.getPlanId());
        calPlanTeamMapper.deleteByPlanId(calPlan.getPlanId());

        // 重新保存班次列表
        if (calPlan.getShifts() != null && !calPlan.getShifts().isEmpty()) {
            int orderNum = 1;
            for (CalShift shift : calPlan.getShifts()) {
                shift.setPlanId(calPlan.getPlanId());
                shift.setOrderNum(orderNum++);
                calShiftMapper.insertCalShift(shift);
            }
        }

        // 重新保存班组列表
        if (calPlan.getTeams() != null && !calPlan.getTeams().isEmpty()) {
            for (CalPlanTeam team : calPlan.getTeams()) {
                team.setPlanId(calPlan.getPlanId());
                calPlanTeamMapper.insertCalPlanTeam(team);
            }
        }

        return rows;
    }

    @Override
    public int deleteCalPlanByPlanIds(Long[] planIds)
    {
        return calPlanMapper.deleteCalPlanByPlanIds(planIds);
    }

    @Override
    public int deleteCalPlanByPlanId(Long planId)
    {
        return calPlanMapper.deleteCalPlanByPlanId(planId);
    }
}
