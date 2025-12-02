package com.ktg.mes.wm.service.impl;

import java.util.List;

import com.ktg.common.constant.UserConstants;
import com.ktg.common.utils.DateUtils;
import com.ktg.common.utils.StringUtils;
import com.ktg.mes.pro.domain.ProWorkorder;
import com.ktg.mes.pro.mapper.ProWorkorderMapper;
import com.ktg.mes.wm.domain.tx.ProductRecptTxBean;
import com.ktg.mes.wm.mapper.WmProductRecptLineMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.wm.mapper.WmProductRecptMapper;
import com.ktg.mes.wm.domain.WmProductRecpt;
import com.ktg.mes.wm.service.IWmProductRecptService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 产品入库录Service业务层处理
 *
 * @author yinjinlu
 * @date 2022-09-22
 */
@Service
public class WmProductRecptServiceImpl implements IWmProductRecptService
{
    @Autowired
    private WmProductRecptMapper wmProductRecptMapper;

    @Autowired
    private WmProductRecptLineMapper wmProductRecptLineMapper;

    @Autowired
    private ProWorkorderMapper proWorkorderMapper;

    /**
     * 查询产品入库录
     *
     * @param recptId 产品入库录主键
     * @return 产品入库录
     */
    @Override
    public WmProductRecpt selectWmProductRecptByRecptId(Long recptId)
    {
        return wmProductRecptMapper.selectWmProductRecptByRecptId(recptId);
    }

    /**
     * 查询产品入库录列表
     *
     * @param wmProductRecpt 产品入库录
     * @return 产品入库录
     */
    @Override
    public List<WmProductRecpt> selectWmProductRecptList(WmProductRecpt wmProductRecpt)
    {
        return wmProductRecptMapper.selectWmProductRecptList(wmProductRecpt);
    }

    @Override
    public String checkUnique(WmProductRecpt wmProductRecpt) {
        WmProductRecpt recpt = wmProductRecptMapper.checkUnique(wmProductRecpt);
        Long recptId = wmProductRecpt.getRecptId() == null ? -1L : wmProductRecpt.getRecptId();
        if (StringUtils.isNotNull(recpt) && recptId.longValue() != recpt.getRecptId().longValue()) {
            return UserConstants.NOT_UNIQUE;
        }
        return UserConstants.UNIQUE;
    }

    /**
     * 新增产品入库录
     *
     * @param wmProductRecpt 产品入库录
     * @return 结果
     */
    @Override
    @Transactional
    public int insertWmProductRecpt(WmProductRecpt wmProductRecpt)
    {
        // 如果提供了工单编码但没有产品信息,自动填充
        ProWorkorder workorder = null;
        if(wmProductRecpt.getItemId() == null) {
            // 优先使用工单ID查询
            if(StringUtils.isNotNull(wmProductRecpt.getWorkorderId())) {
                workorder = proWorkorderMapper.selectProWorkorderByWorkorderId(wmProductRecpt.getWorkorderId());
            }
            // 如果没有工单ID但有工单编码,使用编码查询
            else if(StringUtils.isNotEmpty(wmProductRecpt.getWorkorderCode())) {
                ProWorkorder queryParam = new ProWorkorder();
                queryParam.setWorkorderCode(wmProductRecpt.getWorkorderCode());
                List<ProWorkorder> workorders = proWorkorderMapper.selectProWorkorderList(queryParam);
                if(workorders != null && !workorders.isEmpty()) {
                    workorder = workorders.get(0);
                    wmProductRecpt.setWorkorderId(workorder.getWorkorderId());
                }
            }

            // 自动填充产品信息
            if(StringUtils.isNotNull(workorder)) {
                wmProductRecpt.setItemId(workorder.getProductId());
                wmProductRecpt.setItemCode(workorder.getProductCode());
                wmProductRecpt.setItemName(workorder.getProductName());
                wmProductRecpt.setSpecification(workorder.getProductSpc());
                wmProductRecpt.setUnitOfMeasure(workorder.getUnitOfMeasure());
            }
        }

        wmProductRecpt.setCreateTime(DateUtils.getNowDate());
        return wmProductRecptMapper.insertWmProductRecpt(wmProductRecpt);
    }

    /**
     * 修改产品入库录
     *
     * @param wmProductRecpt 产品入库录
     * @return 结果
     */
    @Override
    @Transactional
    public int updateWmProductRecpt(WmProductRecpt wmProductRecpt)
    {
        wmProductRecpt.setUpdateTime(DateUtils.getNowDate());
        return wmProductRecptMapper.updateWmProductRecpt(wmProductRecpt);
    }

    /**
     * 批量删除产品入库录
     *
     * @param recptIds 需要删除的产品入库录主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteWmProductRecptByRecptIds(Long[] recptIds)
    {
        for (Long recptId : recptIds) {
            wmProductRecptLineMapper.deleteByRecptId(recptId);
        }
        return wmProductRecptMapper.deleteWmProductRecptByRecptIds(recptIds);
    }

    /**
     * 删除产品入库录信息
     *
     * @param recptId 产品入库录主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteWmProductRecptByRecptId(Long recptId)
    {
        wmProductRecptLineMapper.deleteByRecptId(recptId);
        return wmProductRecptMapper.deleteWmProductRecptByRecptId(recptId);
    }

    @Override
    public List<ProductRecptTxBean> getTxBean(Long recptId) {
        return wmProductRecptMapper.getTxBean(recptId);
    }
}
