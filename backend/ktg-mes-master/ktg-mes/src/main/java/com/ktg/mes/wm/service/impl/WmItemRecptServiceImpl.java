package com.ktg.mes.wm.service.impl;

import java.util.ArrayList;
import java.util.List;

import com.ktg.common.constant.UserConstants;
import com.ktg.common.utils.DateUtils;
import com.ktg.common.utils.StringUtils;
import com.ktg.mes.wm.domain.WmItemRecptLine;
import com.ktg.mes.wm.domain.tx.ItemRecptTxBean;
import com.ktg.mes.wm.mapper.WmItemRecptLineMapper;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.wm.mapper.WmItemRecptMapper;
import com.ktg.mes.wm.domain.WmItemRecpt;
import com.ktg.mes.wm.service.IWmItemRecptService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 物料入库单Service业务层处理
 *
 * @author yinjinlu
 * @date 2022-05-22
 */
@Service
public class WmItemRecptServiceImpl implements IWmItemRecptService
{
    @Autowired
    private WmItemRecptMapper wmItemRecptMapper;

    @Autowired
    private WmItemRecptLineMapper wmItemRecptLineMapper;

    /**
     * 查询物料入库单
     *
     * @param recptId 物料入库单主键
     * @return 物料入库单
     */
    @Override
    public WmItemRecpt selectWmItemRecptByRecptId(Long recptId)
    {
        return wmItemRecptMapper.selectWmItemRecptByRecptId(recptId);
    }

    /**
     * 查询物料入库单列表
     *
     * @param wmItemRecpt 物料入库单
     * @return 物料入库单
     */
    @Override
    public List<WmItemRecpt> selectWmItemRecptList(WmItemRecpt wmItemRecpt)
    {
        return wmItemRecptMapper.selectWmItemRecptList(wmItemRecpt);
    }

    @Override
    public String checkRecptCodeUnique(WmItemRecpt wmItemRecpt) {
        WmItemRecpt recpt = wmItemRecptMapper.checkRecptCodeUnique(wmItemRecpt);
        Long recptId = wmItemRecpt.getRecptId() == null ? -1L : wmItemRecpt.getRecptId();
        if (StringUtils.isNotNull(recpt) && recptId.longValue() != recpt.getRecptId().longValue()) {
            return UserConstants.NOT_UNIQUE;
        }
        return UserConstants.UNIQUE;
    }

    /**
     * 新增物料入库单
     *
     * @param wmItemRecpt 物料入库单
     * @return 结果
     */
    @Override
    @Transactional
    public int insertWmItemRecpt(WmItemRecpt wmItemRecpt)
    {
        wmItemRecpt.setCreateTime(DateUtils.getNowDate());
        return wmItemRecptMapper.insertWmItemRecpt(wmItemRecpt);
    }

    /**
     * 修改物料入库单
     *
     * @param wmItemRecpt 物料入库单
     * @return 结果
     */
    @Override
    @Transactional
    public int updateWmItemRecpt(WmItemRecpt wmItemRecpt)
    {
        wmItemRecpt.setUpdateTime(DateUtils.getNowDate());
        return wmItemRecptMapper.updateWmItemRecpt(wmItemRecpt);
    }

    /**
     * 批量删除物料入库单
     *
     * @param recptIds 需要删除的物料入库单主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteWmItemRecptByRecptIds(Long[] recptIds)
    {
        for (Long recptId : recptIds) {
            wmItemRecptLineMapper.deleteByRecptId(recptId);
        }
        return wmItemRecptMapper.deleteWmItemRecptByRecptIds(recptIds);
    }

    /**
     * 删除物料入库单信息
     *
     * @param recptId 物料入库单主键
     * @return 结果
     */
    @Override
    @Transactional
    public int deleteWmItemRecptByRecptId(Long recptId)
    {
        wmItemRecptLineMapper.deleteByRecptId(recptId);
        return wmItemRecptMapper.deleteWmItemRecptByRecptId(recptId);
    }

    @Override
    public List<ItemRecptTxBean> getTxBeans(Long recptId) {
        WmItemRecpt recpt = wmItemRecptMapper.selectWmItemRecptByRecptId(recptId);
        WmItemRecptLine param = new WmItemRecptLine();
        param.setRecptId(recptId);
        List<WmItemRecptLine> lines = wmItemRecptLineMapper.selectWmItemRecptLineList(param);

        List<ItemRecptTxBean> beans = new ArrayList<>();
        for (WmItemRecptLine line : lines) {
            ItemRecptTxBean bean = new ItemRecptTxBean();
            BeanUtils.copyProperties(line, bean);
            bean.setTransactionQuantity(line.getQuantityRecived());
            bean.setSourceDocType("ITEM_RECPT");
            bean.setSourceDocId(recpt.getRecptId());
            bean.setSourceDocCode(recpt.getRecptCode());
            bean.setSourceDocLineId(line.getLineId());
            bean.setRecptDate(recpt.getRecptDate());
            bean.setVendorId(recpt.getVendorId());
            bean.setVendorCode(recpt.getVendorCode());
            bean.setVendorName(recpt.getVendorName());
            bean.setVendorNick(recpt.getVendorNick());
            beans.add(bean);
        }
        return beans;
    }
}
