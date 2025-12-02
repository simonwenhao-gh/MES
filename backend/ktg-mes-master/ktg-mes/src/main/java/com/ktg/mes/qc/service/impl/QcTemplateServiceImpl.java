package com.ktg.mes.qc.service.impl;

import java.util.List;

import com.ktg.common.constant.UserConstants;
import com.ktg.common.utils.DateUtils;
import com.ktg.common.utils.StringUtils;
import com.ktg.mes.qc.domain.QcMobParam;
import com.ktg.mes.qc.domain.QcTemplateIndex;
import com.ktg.mes.qc.domain.QcTemplateProduct;
import com.ktg.mes.qc.mapper.QcTemplateIndexMapper;
import com.ktg.mes.qc.mapper.QcTemplateProductMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.qc.mapper.QcTemplateMapper;
import com.ktg.mes.qc.domain.QcTemplate;
import com.ktg.mes.qc.service.IQcTemplateService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 检测模板Service业务层处理
 * 
 * @author yinjinlu
 * @date 2022-05-17
 */
@Service
public class QcTemplateServiceImpl implements IQcTemplateService
{
    @Autowired
    private QcTemplateMapper qcTemplateMapper;

    @Autowired
    private QcTemplateIndexMapper qcTemplateIndexMapper;

    @Autowired
    private QcTemplateProductMapper qcTemplateProductMapper;

    /**
     * 查询检测模板
     * 
     * @param templateId 检测模板主键
     * @return 检测模板
     */
    @Override
    public QcTemplate selectQcTemplateByTemplateId(Long templateId)
    {
        return qcTemplateMapper.selectQcTemplateByTemplateId(templateId);
    }

    /**
     * 查询检测模板列表
     * 
     * @param qcTemplate 检测模板
     * @return 检测模板
     */
    @Override
    public List<QcTemplate> selectQcTemplateList(QcTemplate qcTemplate)
    {
        return qcTemplateMapper.selectQcTemplateList(qcTemplate);
    }

    @Override
    public QcTemplate selectQcTemplateByProductAndQcType(QcTemplate qcTemplate) {
        return qcTemplateMapper.selectQcTemplateByProductAndQcType(qcTemplate);
    }

    @Override
    public QcTemplate findTemplateByProductIdAndQcType(QcMobParam param) {
        return qcTemplateMapper.findTemplateByProductIdAndQcType(param);
    }

    @Override
    public String checkTemplateCodeUnique(QcTemplate qcTemplate) {
        QcTemplate template = qcTemplateMapper.checkTemplateCodeUnique(qcTemplate);
        Long templateId = qcTemplate.getTemplateId()==null?-1L:qcTemplate.getTemplateId();
        if(StringUtils.isNotNull(template) && template.getTemplateId().longValue()!=templateId.longValue()){
            return UserConstants.NOT_UNIQUE;
        }
        return UserConstants.UNIQUE;
    }

    /**
     * 新增检测模板
     *
     * @param qcTemplate 检测模板
     * @return 结果
     */
    @Override
    @Transactional
    public int insertQcTemplate(QcTemplate qcTemplate)
    {
        qcTemplate.setCreateTime(DateUtils.getNowDate());
        int rows = qcTemplateMapper.insertQcTemplate(qcTemplate);

        // 保存检测项列表
        if (qcTemplate.getIndexList() != null && !qcTemplate.getIndexList().isEmpty()) {
            for (QcTemplateIndex index : qcTemplate.getIndexList()) {
                index.setTemplateId(qcTemplate.getTemplateId());
                qcTemplateIndexMapper.insertQcTemplateIndex(index);
            }
        }

        // 保存产品列表
        if (qcTemplate.getProductList() != null && !qcTemplate.getProductList().isEmpty()) {
            for (QcTemplateProduct product : qcTemplate.getProductList()) {
                product.setTemplateId(qcTemplate.getTemplateId());
                qcTemplateProductMapper.insertQcTemplateProduct(product);
            }
        }

        return rows;
    }

    /**
     * 修改检测模板
     *
     * @param qcTemplate 检测模板
     * @return 结果
     */
    @Override
    @Transactional
    public int updateQcTemplate(QcTemplate qcTemplate)
    {
        qcTemplate.setUpdateTime(DateUtils.getNowDate());
        int rows = qcTemplateMapper.updateQcTemplate(qcTemplate);

        // 先删除原有的检测项和产品
        qcTemplateIndexMapper.deleteByTemplateId(qcTemplate.getTemplateId());
        qcTemplateProductMapper.deleteByTemplateId(qcTemplate.getTemplateId());

        // 重新保存检测项列表
        if (qcTemplate.getIndexList() != null && !qcTemplate.getIndexList().isEmpty()) {
            for (QcTemplateIndex index : qcTemplate.getIndexList()) {
                index.setTemplateId(qcTemplate.getTemplateId());
                qcTemplateIndexMapper.insertQcTemplateIndex(index);
            }
        }

        // 重新保存产品列表
        if (qcTemplate.getProductList() != null && !qcTemplate.getProductList().isEmpty()) {
            for (QcTemplateProduct product : qcTemplate.getProductList()) {
                product.setTemplateId(qcTemplate.getTemplateId());
                qcTemplateProductMapper.insertQcTemplateProduct(product);
            }
        }

        return rows;
    }

    /**
     * 批量删除检测模板
     * 
     * @param templateIds 需要删除的检测模板主键
     * @return 结果
     */
    @Override
    public int deleteQcTemplateByTemplateIds(Long[] templateIds)
    {
        return qcTemplateMapper.deleteQcTemplateByTemplateIds(templateIds);
    }

    /**
     * 删除检测模板信息
     * 
     * @param templateId 检测模板主键
     * @return 结果
     */
    @Override
    public int deleteQcTemplateByTemplateId(Long templateId)
    {
        return qcTemplateMapper.deleteQcTemplateByTemplateId(templateId);
    }
}
