package com.ktg.mes.wm.service;

import java.util.List;
import com.ktg.mes.wm.domain.WmRtVendor;
import com.ktg.mes.wm.domain.tx.RtVendorTxBean;

/**
 * 供应商退货单Service接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface IWmRtVendorService
{
    public WmRtVendor selectWmRtVendorByRtId(Long rtId);
    public List<WmRtVendor> selectWmRtVendorList(WmRtVendor wmRtVendor);
    public int insertWmRtVendor(WmRtVendor wmRtVendor);
    public int updateWmRtVendor(WmRtVendor wmRtVendor);
    public int deleteWmRtVendorByRtIds(Long[] rtIds);
    public int deleteWmRtVendorByRtId(Long rtId);
    public String checkRtCodeUnique(WmRtVendor wmRtVendor);
    public List<RtVendorTxBean> getTxBeans(Long rtId);
}
