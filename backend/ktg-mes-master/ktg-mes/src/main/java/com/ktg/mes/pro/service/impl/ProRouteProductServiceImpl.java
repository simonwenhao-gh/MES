package com.ktg.mes.pro.service.impl;

import java.util.List;
import com.ktg.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.pro.mapper.ProRouteProductMapper;
import com.ktg.mes.pro.domain.ProRouteProduct;
import com.ktg.mes.pro.service.IProRouteProductService;

/**
 * 工艺路线产品关联Service业务层处理
 *
 * @author ktg
 * @date 2025-11-30
 */
@Service
public class ProRouteProductServiceImpl implements IProRouteProductService
{
    @Autowired
    private ProRouteProductMapper proRouteProductMapper;

    /**
     * 查询工艺路线产品关联
     *
     * @param recordId 工艺路线产品关联主键
     * @return 工艺路线产品关联
     */
    @Override
    public ProRouteProduct selectProRouteProductByRecordId(Long recordId)
    {
        return proRouteProductMapper.selectProRouteProductByRecordId(recordId);
    }

    /**
     * 查询工艺路线产品关联列表
     *
     * @param proRouteProduct 工艺路线产品关联
     * @return 工艺路线产品关联
     */
    @Override
    public List<ProRouteProduct> selectProRouteProductList(ProRouteProduct proRouteProduct)
    {
        return proRouteProductMapper.selectProRouteProductList(proRouteProduct);
    }

    /**
     * 新增工艺路线产品关联
     *
     * @param proRouteProduct 工艺路线产品关联
     * @return 结果
     */
    @Override
    public int insertProRouteProduct(ProRouteProduct proRouteProduct)
    {
        proRouteProduct.setCreateTime(DateUtils.getNowDate());
        return proRouteProductMapper.insertProRouteProduct(proRouteProduct);
    }

    /**
     * 修改工艺路线产品关联
     *
     * @param proRouteProduct 工艺路线产品关联
     * @return 结果
     */
    @Override
    public int updateProRouteProduct(ProRouteProduct proRouteProduct)
    {
        proRouteProduct.setUpdateTime(DateUtils.getNowDate());
        return proRouteProductMapper.updateProRouteProduct(proRouteProduct);
    }

    /**
     * 批量删除工艺路线产品关联
     *
     * @param recordIds 需要删除的工艺路线产品关联主键
     * @return 结果
     */
    @Override
    public int deleteProRouteProductByRecordIds(Long[] recordIds)
    {
        return proRouteProductMapper.deleteProRouteProductByRecordIds(recordIds);
    }

    /**
     * 删除工艺路线产品关联信息
     *
     * @param recordId 工艺路线产品关联主键
     * @return 结果
     */
    @Override
    public int deleteProRouteProductByRecordId(Long recordId)
    {
        return proRouteProductMapper.deleteProRouteProductByRecordId(recordId);
    }
}
