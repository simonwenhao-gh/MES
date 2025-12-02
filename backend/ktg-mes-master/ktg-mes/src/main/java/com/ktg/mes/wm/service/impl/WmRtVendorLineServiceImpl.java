package com.ktg.mes.wm.service.impl;

import java.util.List;
import com.ktg.common.utils.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.wm.mapper.WmRtVendorLineMapper;
import com.ktg.mes.wm.domain.WmRtVendorLine;
import com.ktg.mes.wm.service.IWmRtVendorLineService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 供应商退货单行Service业务层处理
 *
 * @author ktg
 * @date 2025-11-27
 */
@Service
public class WmRtVendorLineServiceImpl implements IWmRtVendorLineService
{
    @Autowired
    private WmRtVendorLineMapper wmRtVendorLineMapper;

    @Override
    public WmRtVendorLine selectWmRtVendorLineByLineId(Long lineId) {
        return wmRtVendorLineMapper.selectWmRtVendorLineByLineId(lineId);
    }

    @Override
    public List<WmRtVendorLine> selectWmRtVendorLineList(WmRtVendorLine wmRtVendorLine) {
        return wmRtVendorLineMapper.selectWmRtVendorLineList(wmRtVendorLine);
    }

    @Override
    @Transactional
    public int insertWmRtVendorLine(WmRtVendorLine wmRtVendorLine) {
        wmRtVendorLine.setCreateTime(DateUtils.getNowDate());
        return wmRtVendorLineMapper.insertWmRtVendorLine(wmRtVendorLine);
    }

    @Override
    @Transactional
    public int updateWmRtVendorLine(WmRtVendorLine wmRtVendorLine) {
        wmRtVendorLine.setUpdateTime(DateUtils.getNowDate());
        return wmRtVendorLineMapper.updateWmRtVendorLine(wmRtVendorLine);
    }

    @Override
    @Transactional
    public int deleteWmRtVendorLineByLineIds(Long[] lineIds) {
        return wmRtVendorLineMapper.deleteWmRtVendorLineByLineIds(lineIds);
    }

    @Override
    @Transactional
    public int deleteWmRtVendorLineByLineId(Long lineId) {
        return wmRtVendorLineMapper.deleteWmRtVendorLineByLineId(lineId);
    }

    @Override
    @Transactional
    public int deleteByRtId(Long rtId) {
        return wmRtVendorLineMapper.deleteByRtId(rtId);
    }
}
