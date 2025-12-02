package com.ktg.mes.pro.service;

import java.util.List;
import com.ktg.mes.pro.domain.ProRouteProcess;

/**
 * 工艺路线工序Service接口
 *
 * @author ktg
 * @date 2025-11-29
 */
public interface IProRouteProcessService
{
    /**
     * 查询工艺路线工序
     *
     * @param recordId 工艺路线工序主键
     * @return 工艺路线工序
     */
    public ProRouteProcess selectProRouteProcessByRecordId(Long recordId);

    /**
     * 查询工艺路线工序列表
     *
     * @param proRouteProcess 工艺路线工序
     * @return 工艺路线工序集合
     */
    public List<ProRouteProcess> selectProRouteProcessList(ProRouteProcess proRouteProcess);

    /**
     * 根据产品ID查询工艺路线工序列表
     *
     * @param itemId 产品ID
     * @return 工艺路线工序集合
     */
    public List<ProRouteProcess> selectProRouteProcessByItemId(Long itemId);

    /**
     * 新增工艺路线工序
     *
     * @param proRouteProcess 工艺路线工序
     * @return 结果
     */
    public int insertProRouteProcess(ProRouteProcess proRouteProcess);

    /**
     * 修改工艺路线工序
     *
     * @param proRouteProcess 工艺路线工序
     * @return 结果
     */
    public int updateProRouteProcess(ProRouteProcess proRouteProcess);

    /**
     * 批量删除工艺路线工序
     *
     * @param recordIds 需要删除的工艺路线工序主键集合
     * @return 结果
     */
    public int deleteProRouteProcessByRecordIds(Long[] recordIds);

    /**
     * 删除工艺路线工序信息
     *
     * @param recordId 工艺路线工序主键
     * @return 结果
     */
    public int deleteProRouteProcessByRecordId(Long recordId);

    /**
     * 根据路线ID删除工序
     *
     * @param routeId 路线ID
     * @return 结果
     */
    public int deleteByRouteId(Long routeId);
}
