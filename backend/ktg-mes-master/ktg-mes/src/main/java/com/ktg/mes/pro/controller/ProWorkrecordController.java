package com.ktg.mes.pro.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import com.ktg.common.annotation.Log;
import com.ktg.common.core.controller.BaseController;
import com.ktg.common.core.domain.AjaxResult;
import com.ktg.common.enums.BusinessType;
import com.ktg.mes.pro.domain.ProWorkrecord;
import com.ktg.mes.pro.service.IProWorkrecordService;
import com.ktg.common.utils.poi.ExcelUtil;
import com.ktg.common.core.page.TableDataInfo;

/**
 * 生产记录Controller
 *
 * @author ktg
 * @date 2025-11-27
 */
@RestController
@RequestMapping("/mes/pro/proworkrecord")
public class ProWorkrecordController extends BaseController
{
    @Autowired
    private IProWorkrecordService proWorkrecordService;

    /**
     * 查询生产记录列表
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:proworkrecord:list')")
    @GetMapping("/list")
    public TableDataInfo list(ProWorkrecord proWorkrecord)
    {
        startPage();
        List<ProWorkrecord> list = proWorkrecordService.selectProWorkrecordList(proWorkrecord);
        return getDataTable(list);
    }

    /**
     * 导出生产记录列表
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:proworkrecord:export')")
    @Log(title = "生产记录", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ProWorkrecord proWorkrecord)
    {
        List<ProWorkrecord> list = proWorkrecordService.selectProWorkrecordList(proWorkrecord);
        ExcelUtil<ProWorkrecord> util = new ExcelUtil<ProWorkrecord>(ProWorkrecord.class);
        util.exportExcel(response, list, "生产记录数据");
    }

    /**
     * 获取生产记录详细信息
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:proworkrecord:query')")
    @GetMapping(value = "/{recordId}")
    public AjaxResult getInfo(@PathVariable("recordId") Long recordId)
    {
        return AjaxResult.success(proWorkrecordService.selectProWorkrecordByRecordId(recordId));
    }

    /**
     * 新增生产记录
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:proworkrecord:add')")
    @Log(title = "生产记录", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ProWorkrecord proWorkrecord)
    {
        proWorkrecord.setCreateBy(getUsername());
        return toAjax(proWorkrecordService.insertProWorkrecord(proWorkrecord));
    }

    /**
     * 修改生产记录
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:proworkrecord:edit')")
    @Log(title = "生产记录", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ProWorkrecord proWorkrecord)
    {
        proWorkrecord.setUpdateBy(getUsername());
        return toAjax(proWorkrecordService.updateProWorkrecord(proWorkrecord));
    }

    /**
     * 删除生产记录
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:proworkrecord:remove')")
    @Log(title = "生产记录", businessType = BusinessType.DELETE)
    @DeleteMapping("/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        return toAjax(proWorkrecordService.deleteProWorkrecordByRecordIds(recordIds));
    }
}
