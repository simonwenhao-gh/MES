package com.ktg.mes.cal.service.impl;

import java.util.List;
import com.ktg.common.utils.DateUtils;
import com.ktg.common.constant.UserConstants;
import com.ktg.common.utils.StringUtils;
import com.ktg.mes.cal.domain.CalTeamMember;
import com.ktg.mes.cal.mapper.CalTeamMemberMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.cal.mapper.CalTeamMapper;
import com.ktg.mes.cal.domain.CalTeam;
import com.ktg.mes.cal.service.ICalTeamService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 班组Service业务层处理
 *
 * @author ktg
 * @date 2025-11-27
 */
@Service
public class CalTeamServiceImpl implements ICalTeamService
{
    @Autowired
    private CalTeamMapper calTeamMapper;

    @Autowired
    private CalTeamMemberMapper calTeamMemberMapper;

    /**
     * 查询班组
     *
     * @param teamId 班组主键
     * @return 班组
     */
    @Override
    public CalTeam selectCalTeamByTeamId(Long teamId)
    {
        return calTeamMapper.selectCalTeamByTeamId(teamId);
    }

    /**
     * 查询班组列表
     *
     * @param calTeam 班组
     * @return 班组
     */
    @Override
    public List<CalTeam> selectCalTeamList(CalTeam calTeam)
    {
        return calTeamMapper.selectCalTeamList(calTeam);
    }

    /**
     * 检查班组编码唯一性
     *
     * @param calTeam 班组
     * @return 结果
     */
    @Override
    public String checkTeamCodeUnique(CalTeam calTeam)
    {
        CalTeam team = calTeamMapper.checkTeamCodeUnique(calTeam);
        Long teamId = calTeam.getTeamId() == null ? -1L : calTeam.getTeamId();
        if (StringUtils.isNotNull(team) && team.getTeamId().longValue() != teamId.longValue())
        {
            return UserConstants.NOT_UNIQUE;
        }
        return UserConstants.UNIQUE;
    }

    /**
     * 新增班组
     *
     * @param calTeam 班组
     * @return 结果
     */
    @Override
    @Transactional
    public int insertCalTeam(CalTeam calTeam)
    {
        calTeam.setCreateTime(DateUtils.getNowDate());
        int rows = calTeamMapper.insertCalTeam(calTeam);

        // 保存班组成员列表
        if (calTeam.getMembers() != null && !calTeam.getMembers().isEmpty()) {
            for (CalTeamMember member : calTeam.getMembers()) {
                member.setTeamId(calTeam.getTeamId());
                calTeamMemberMapper.insertCalTeamMember(member);
            }
        }

        return rows;
    }

    /**
     * 修改班组
     *
     * @param calTeam 班组
     * @return 结果
     */
    @Override
    @Transactional
    public int updateCalTeam(CalTeam calTeam)
    {
        calTeam.setUpdateTime(DateUtils.getNowDate());
        int rows = calTeamMapper.updateCalTeam(calTeam);

        // 先删除原有的成员
        calTeamMemberMapper.deleteByTeamId(calTeam.getTeamId());

        // 重新保存成员列表
        if (calTeam.getMembers() != null && !calTeam.getMembers().isEmpty()) {
            for (CalTeamMember member : calTeam.getMembers()) {
                member.setTeamId(calTeam.getTeamId());
                calTeamMemberMapper.insertCalTeamMember(member);
            }
        }

        return rows;
    }

    /**
     * 批量删除班组
     *
     * @param teamIds 需要删除的班组主键
     * @return 结果
     */
    @Override
    public int deleteCalTeamByTeamIds(Long[] teamIds)
    {
        return calTeamMapper.deleteCalTeamByTeamIds(teamIds);
    }

    /**
     * 删除班组信息
     *
     * @param teamId 班组主键
     * @return 结果
     */
    @Override
    public int deleteCalTeamByTeamId(Long teamId)
    {
        return calTeamMapper.deleteCalTeamByTeamId(teamId);
    }
}
