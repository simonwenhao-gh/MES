package com.ktg.mes.pro.service;

import java.util.List;
import com.ktg.mes.pro.domain.ProWorkorderbom;

/**
 * 生产工单BOM组成Service接口
 *
 * @author ktg
 * @date 2025-11-30
 */
public interface IProWorkorderbomService
{
    /**
     * 查询生产工单BOM组成
     *
     * @param lineId 生产工单BOM组成主键
     * @return 生产工单BOM组成
     */
    public ProWorkorderbom selectProWorkorderbomByLineId(Long lineId);

    /**
     * 查询生产工单BOM组成列表
     *
     * @param proWorkorderbom 生产工单BOM组成
     * @return 生产工单BOM组成集合
     */
    public List<ProWorkorderbom> selectProWorkorderbomList(ProWorkorderbom proWorkorderbom);

    /**
     * 新增生产工单BOM组成
     *
     * @param proWorkorderbom 生产工单BOM组成
     * @return 结果
     */
    public int insertProWorkorderbom(ProWorkorderbom proWorkorderbom);

    /**
     * 修改生产工单BOM组成
     *
     * @param proWorkorderbom 生产工单BOM组成
     * @return 结果
     */
    public int updateProWorkorderbom(ProWorkorderbom proWorkorderbom);

    /**
     * 批量删除生产工单BOM组成
     *
     * @param lineIds 需要删除的生产工单BOM组成主键集合
     * @return 结果
     */
    public int deleteProWorkorderbomByLineIds(Long[] lineIds);

    /**
     * 删除生产工单BOM组成信息
     *
     * @param lineId 生产工单BOM组成主键
     * @return 结果
     */
    public int deleteProWorkorderbomByLineId(Long lineId);
}
