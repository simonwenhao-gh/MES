package com.ktg.mes.pro.service;

import java.util.List;
import com.ktg.mes.pro.domain.ProWorkrecord;

/**
 * 生产记录Service接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface IProWorkrecordService
{
    /**
     * 查询生产记录
     *
     * @param recordId 生产记录主键
     * @return 生产记录
     */
    public ProWorkrecord selectProWorkrecordByRecordId(Long recordId);

    /**
     * 查询生产记录列表
     *
     * @param proWorkrecord 生产记录
     * @return 生产记录集合
     */
    public List<ProWorkrecord> selectProWorkrecordList(ProWorkrecord proWorkrecord);

    /**
     * 新增生产记录
     *
     * @param proWorkrecord 生产记录
     * @return 结果
     */
    public int insertProWorkrecord(ProWorkrecord proWorkrecord);

    /**
     * 修改生产记录
     *
     * @param proWorkrecord 生产记录
     * @return 结果
     */
    public int updateProWorkrecord(ProWorkrecord proWorkrecord);

    /**
     * 批量删除生产记录
     *
     * @param recordIds 需要删除的生产记录主键集合
     * @return 结果
     */
    public int deleteProWorkrecordByRecordIds(Long[] recordIds);

    /**
     * 删除生产记录信息
     *
     * @param recordId 生产记录主键
     * @return 结果
     */
    public int deleteProWorkrecordByRecordId(Long recordId);
}
