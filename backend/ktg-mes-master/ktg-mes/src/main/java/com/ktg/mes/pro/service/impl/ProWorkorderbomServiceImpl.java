package com.ktg.mes.pro.service.impl;

import java.util.List;
import com.ktg.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.pro.mapper.ProWorkorderbomMapper;
import com.ktg.mes.pro.domain.ProWorkorderbom;
import com.ktg.mes.pro.service.IProWorkorderbomService;

/**
 * 生产工单BOM组成Service业务层处理
 *
 * @author ktg
 * @date 2025-11-30
 */
@Service
public class ProWorkorderbomServiceImpl implements IProWorkorderbomService
{
    @Autowired
    private ProWorkorderbomMapper proWorkorderbomMapper;

    /**
     * 查询生产工单BOM组成
     *
     * @param lineId 生产工单BOM组成主键
     * @return 生产工单BOM组成
     */
    @Override
    public ProWorkorderbom selectProWorkorderbomByLineId(Long lineId)
    {
        return proWorkorderbomMapper.selectProWorkorderbomByLineId(lineId);
    }

    /**
     * 查询生产工单BOM组成列表
     *
     * @param proWorkorderbom 生产工单BOM组成
     * @return 生产工单BOM组成
     */
    @Override
    public List<ProWorkorderbom> selectProWorkorderbomList(ProWorkorderbom proWorkorderbom)
    {
        return proWorkorderbomMapper.selectProWorkorderbomList(proWorkorderbom);
    }

    /**
     * 新增生产工单BOM组成
     *
     * @param proWorkorderbom 生产工单BOM组成
     * @return 结果
     */
    @Override
    public int insertProWorkorderbom(ProWorkorderbom proWorkorderbom)
    {
        proWorkorderbom.setCreateTime(DateUtils.getNowDate());
        return proWorkorderbomMapper.insertProWorkorderbom(proWorkorderbom);
    }

    /**
     * 修改生产工单BOM组成
     *
     * @param proWorkorderbom 生产工单BOM组成
     * @return 结果
     */
    @Override
    public int updateProWorkorderbom(ProWorkorderbom proWorkorderbom)
    {
        proWorkorderbom.setUpdateTime(DateUtils.getNowDate());
        return proWorkorderbomMapper.updateProWorkorderbom(proWorkorderbom);
    }

    /**
     * 批量删除生产工单BOM组成
     *
     * @param lineIds 需要删除的生产工单BOM组成主键
     * @return 结果
     */
    @Override
    public int deleteProWorkorderbomByLineIds(Long[] lineIds)
    {
        return proWorkorderbomMapper.deleteProWorkorderbomByLineIds(lineIds);
    }

    /**
     * 删除生产工单BOM组成信息
     *
     * @param lineId 生产工单BOM组成主键
     * @return 结果
     */
    @Override
    public int deleteProWorkorderbomByLineId(Long lineId)
    {
        return proWorkorderbomMapper.deleteProWorkorderbomByLineId(lineId);
    }
}
