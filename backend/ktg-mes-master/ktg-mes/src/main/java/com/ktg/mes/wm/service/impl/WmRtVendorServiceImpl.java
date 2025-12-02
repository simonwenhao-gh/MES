package com.ktg.mes.wm.service.impl;

import java.util.ArrayList;
import java.util.List;

import com.ktg.common.constant.UserConstants;
import com.ktg.common.utils.DateUtils;
import com.ktg.common.utils.StringUtils;
import com.ktg.mes.wm.domain.WmRtVendorLine;
import com.ktg.mes.wm.domain.tx.RtVendorTxBean;
import com.ktg.mes.wm.mapper.WmRtVendorLineMapper;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.wm.mapper.WmRtVendorMapper;
import com.ktg.mes.wm.domain.WmRtVendor;
import com.ktg.mes.wm.service.IWmRtVendorService;
import org.springframework.transaction.annotation.Transactional;

/**
 * 供应商退货单Service业务层处理
 *
 * @author ktg
 * @date 2025-11-27
 */
@Service
public class WmRtVendorServiceImpl implements IWmRtVendorService
{
    @Autowired
    private WmRtVendorMapper wmRtVendorMapper;

    @Autowired
    private WmRtVendorLineMapper wmRtVendorLineMapper;

    @Override
    public WmRtVendor selectWmRtVendorByRtId(Long rtId) {
        return wmRtVendorMapper.selectWmRtVendorByRtId(rtId);
    }

    @Override
    public List<WmRtVendor> selectWmRtVendorList(WmRtVendor wmRtVendor) {
        return wmRtVendorMapper.selectWmRtVendorList(wmRtVendor);
    }

    @Override
    public String checkRtCodeUnique(WmRtVendor wmRtVendor) {
        WmRtVendor rtVendor = wmRtVendorMapper.checkCodeUnique(wmRtVendor);
        Long rtId = wmRtVendor.getRtId() == null ? -1L : wmRtVendor.getRtId();
        if (StringUtils.isNotNull(rtVendor) && rtId.longValue() != rtVendor.getRtId().longValue()) {
            return UserConstants.NOT_UNIQUE;
        }
        return UserConstants.UNIQUE;
    }

    @Override
    @Transactional
    public int insertWmRtVendor(WmRtVendor wmRtVendor) {
        wmRtVendor.setCreateTime(DateUtils.getNowDate());
        return wmRtVendorMapper.insertWmRtVendor(wmRtVendor);
    }

    @Override
    @Transactional
    public int updateWmRtVendor(WmRtVendor wmRtVendor) {
        wmRtVendor.setUpdateTime(DateUtils.getNowDate());
        return wmRtVendorMapper.updateWmRtVendor(wmRtVendor);
    }

    @Override
    @Transactional
    public int deleteWmRtVendorByRtIds(Long[] rtIds) {
        for (Long rtId : rtIds) {
            wmRtVendorLineMapper.deleteByRtId(rtId);
        }
        return wmRtVendorMapper.deleteWmRtVendorByRtIds(rtIds);
    }

    @Override
    @Transactional
    public int deleteWmRtVendorByRtId(Long rtId) {
        wmRtVendorLineMapper.deleteByRtId(rtId);
        return wmRtVendorMapper.deleteWmRtVendorByRtId(rtId);
    }

    @Override
    public List<RtVendorTxBean> getTxBeans(Long rtId) {
        WmRtVendor rtVendor = wmRtVendorMapper.selectWmRtVendorByRtId(rtId);
        WmRtVendorLine param = new WmRtVendorLine();
        param.setRtId(rtId);
        List<WmRtVendorLine> lines = wmRtVendorLineMapper.selectWmRtVendorLineList(param);

        List<RtVendorTxBean> beans = new ArrayList<>();
        for (WmRtVendorLine line : lines) {
            RtVendorTxBean bean = new RtVendorTxBean();
            BeanUtils.copyProperties(line, bean);
            bean.setTransactionQuantity(line.getQuantityRted());
            bean.setSourceDocType("RT_VENDOR");
            bean.setSourceDocId(rtVendor.getRtId());
            bean.setSourceDocCode(rtVendor.getRtCode());
            bean.setSourceDocLineId(line.getLineId());
            bean.setVendorId(rtVendor.getVendorId());
            bean.setVendorCode(rtVendor.getVendorCode());
            bean.setVendorName(rtVendor.getVendorName());
            bean.setVendorNick(rtVendor.getVendorNick());
            beans.add(bean);
        }
        return beans;
    }
}
