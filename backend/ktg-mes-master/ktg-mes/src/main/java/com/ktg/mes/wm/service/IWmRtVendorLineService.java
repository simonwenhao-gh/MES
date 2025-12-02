package com.ktg.mes.wm.service;

import java.util.List;
import com.ktg.mes.wm.domain.WmRtVendorLine;

/**
 * 供应商退货单行Service接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface IWmRtVendorLineService
{
    public WmRtVendorLine selectWmRtVendorLineByLineId(Long lineId);
    public List<WmRtVendorLine> selectWmRtVendorLineList(WmRtVendorLine wmRtVendorLine);
    public int insertWmRtVendorLine(WmRtVendorLine wmRtVendorLine);
    public int updateWmRtVendorLine(WmRtVendorLine wmRtVendorLine);
    public int deleteWmRtVendorLineByLineIds(Long[] lineIds);
    public int deleteWmRtVendorLineByLineId(Long lineId);
    public int deleteByRtId(Long rtId);
}
