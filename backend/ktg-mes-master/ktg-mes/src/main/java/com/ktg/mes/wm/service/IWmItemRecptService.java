package com.ktg.mes.wm.service;

import java.util.List;
import com.ktg.mes.wm.domain.WmItemRecpt;
import com.ktg.mes.wm.domain.tx.ItemRecptTxBean;

/**
 * 物料入库单Service接口
 *
 * @author yinjinlu
 * @date 2022-05-22
 */
public interface IWmItemRecptService
{
    /**
     * 查询物料入库单
     *
     * @param recptId 物料入库单主键
     * @return 物料入库单
     */
    public WmItemRecpt selectWmItemRecptByRecptId(Long recptId);

    /**
     * 查询物料入库单列表
     *
     * @param wmItemRecpt 物料入库单
     * @return 物料入库单集合
     */
    public List<WmItemRecpt> selectWmItemRecptList(WmItemRecpt wmItemRecpt);

    /**
     * 新增物料入库单
     *
     * @param wmItemRecpt 物料入库单
     * @return 结果
     */
    public int insertWmItemRecpt(WmItemRecpt wmItemRecpt);

    /**
     * 修改物料入库单
     *
     * @param wmItemRecpt 物料入库单
     * @return 结果
     */
    public int updateWmItemRecpt(WmItemRecpt wmItemRecpt);

    /**
     * 批量删除物料入库单
     *
     * @param recptIds 需要删除的物料入库单主键集合
     * @return 结果
     */
    public int deleteWmItemRecptByRecptIds(Long[] recptIds);

    /**
     * 删除物料入库单信息
     *
     * @param recptId 物料入库单主键
     * @return 结果
     */
    public int deleteWmItemRecptByRecptId(Long recptId);

    /**
     * 检查入库单编码是否唯一
     *
     * @param wmItemRecpt 物料入库单
     * @return 结果
     */
    public String checkRecptCodeUnique(WmItemRecpt wmItemRecpt);

    /**
     * 获取事务Bean
     *
     * @param recptId 入库单ID
     * @return 事务Bean集合
     */
    public List<ItemRecptTxBean> getTxBeans(Long recptId);
}
