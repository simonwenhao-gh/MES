package com.ktg.mes.pro.service;

import java.util.List;
import com.ktg.mes.pro.domain.ProRouteProduct;

/**
 * 工艺路线产品关联Service接口
 *
 * @author ktg
 * @date 2025-11-30
 */
public interface IProRouteProductService
{
    /**
     * 查询工艺路线产品关联
     *
     * @param recordId 工艺路线产品关联主键
     * @return 工艺路线产品关联
     */
    public ProRouteProduct selectProRouteProductByRecordId(Long recordId);

    /**
     * 查询工艺路线产品关联列表
     *
     * @param proRouteProduct 工艺路线产品关联
     * @return 工艺路线产品关联集合
     */
    public List<ProRouteProduct> selectProRouteProductList(ProRouteProduct proRouteProduct);

    /**
     * 新增工艺路线产品关联
     *
     * @param proRouteProduct 工艺路线产品关联
     * @return 结果
     */
    public int insertProRouteProduct(ProRouteProduct proRouteProduct);

    /**
     * 修改工艺路线产品关联
     *
     * @param proRouteProduct 工艺路线产品关联
     * @return 结果
     */
    public int updateProRouteProduct(ProRouteProduct proRouteProduct);

    /**
     * 批量删除工艺路线产品关联
     *
     * @param recordIds 需要删除的工艺路线产品关联主键集合
     * @return 结果
     */
    public int deleteProRouteProductByRecordIds(Long[] recordIds);

    /**
     * 删除工艺路线产品关联信息
     *
     * @param recordId 工艺路线产品关联主键
     * @return 结果
     */
    public int deleteProRouteProductByRecordId(Long recordId);
}
