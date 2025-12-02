package com.ktg.mes.pro.service.impl;

import java.util.List;
import com.ktg.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.pro.mapper.ProRouteProcessMapper;
import com.ktg.mes.pro.domain.ProRouteProcess;
import com.ktg.mes.pro.service.IProRouteProcessService;

/**
 * 工艺路线工序Service业务层处理
 *
 * @author ktg
 * @date 2025-11-29
 */
@Service
public class ProRouteProcessServiceImpl implements IProRouteProcessService
{
    @Autowired
    private ProRouteProcessMapper proRouteProcessMapper;

    /**
     * 查询工艺路线工序
     *
     * @param recordId 工艺路线工序主键
     * @return 工艺路线工序
     */
    @Override
    public ProRouteProcess selectProRouteProcessByRecordId(Long recordId)
    {
        return proRouteProcessMapper.selectProRouteProcessByRecordId(recordId);
    }

    /**
     * 查询工艺路线工序列表
     *
     * @param proRouteProcess 工艺路线工序
     * @return 工艺路线工序
     */
    @Override
    public List<ProRouteProcess> selectProRouteProcessList(ProRouteProcess proRouteProcess)
    {
        return proRouteProcessMapper.selectProRouteProcessList(proRouteProcess);
    }

    /**
     * 根据产品ID查询工艺路线工序列表
     *
     * @param itemId 产品ID
     * @return 工艺路线工序集合
     */
    @Override
    public List<ProRouteProcess> selectProRouteProcessByItemId(Long itemId)
    {
        return proRouteProcessMapper.selectProRouteProcessByItemId(itemId);
    }

    /**
     * 新增工艺路线工序
     *
     * @param proRouteProcess 工艺路线工序
     * @return 结果
     */
    @Override
    public int insertProRouteProcess(ProRouteProcess proRouteProcess)
    {
        proRouteProcess.setCreateTime(DateUtils.getNowDate());
        return proRouteProcessMapper.insertProRouteProcess(proRouteProcess);
    }

    /**
     * 修改工艺路线工序
     *
     * @param proRouteProcess 工艺路线工序
     * @return 结果
     */
    @Override
    public int updateProRouteProcess(ProRouteProcess proRouteProcess)
    {
        proRouteProcess.setUpdateTime(DateUtils.getNowDate());
        return proRouteProcessMapper.updateProRouteProcess(proRouteProcess);
    }

    /**
     * 批量删除工艺路线工序
     *
     * @param recordIds 需要删除的工艺路线工序主键
     * @return 结果
     */
    @Override
    public int deleteProRouteProcessByRecordIds(Long[] recordIds)
    {
        return proRouteProcessMapper.deleteProRouteProcessByRecordIds(recordIds);
    }

    /**
     * 删除工艺路线工序信息
     *
     * @param recordId 工艺路线工序主键
     * @return 结果
     */
    @Override
    public int deleteProRouteProcessByRecordId(Long recordId)
    {
        return proRouteProcessMapper.deleteProRouteProcessByRecordId(recordId);
    }

    /**
     * 根据路线ID删除工序
     *
     * @param routeId 路线ID
     * @return 结果
     */
    @Override
    public int deleteByRouteId(Long routeId)
    {
        return proRouteProcessMapper.deleteByRouteId(routeId);
    }
}
