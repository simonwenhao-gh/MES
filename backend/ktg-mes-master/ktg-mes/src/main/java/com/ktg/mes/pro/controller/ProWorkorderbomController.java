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
import com.ktg.mes.pro.domain.ProWorkorderbom;
import com.ktg.mes.pro.service.IProWorkorderbomService;
import com.ktg.common.utils.poi.ExcelUtil;
import com.ktg.common.core.page.TableDataInfo;

/**
 * 生产工单BOM组成Controller
 *
 * @author ktg
 * @date 2025-11-30
 */
@RestController
@RequestMapping("/mes/pro/workorderbom")
public class ProWorkorderbomController extends BaseController
{
    @Autowired
    private IProWorkorderbomService proWorkorderbomService;

    /**
     * 查询生产工单BOM组成列表
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:workorder:list')")
    @GetMapping("/list")
    public TableDataInfo list(ProWorkorderbom proWorkorderbom)
    {
        startPage();
        List<ProWorkorderbom> list = proWorkorderbomService.selectProWorkorderbomList(proWorkorderbom);
        return getDataTable(list);
    }

    /**
     * 导出生产工单BOM组成列表
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:workorder:export')")
    @Log(title = "生产工单BOM组成", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, ProWorkorderbom proWorkorderbom)
    {
        List<ProWorkorderbom> list = proWorkorderbomService.selectProWorkorderbomList(proWorkorderbom);
        ExcelUtil<ProWorkorderbom> util = new ExcelUtil<ProWorkorderbom>(ProWorkorderbom.class);
        util.exportExcel(response, list, "生产工单BOM组成数据");
    }

    /**
     * 获取生产工单BOM组成详细信息
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:workorder:query')")
    @GetMapping(value = "/{lineId}")
    public AjaxResult getInfo(@PathVariable("lineId") Long lineId)
    {
        return AjaxResult.success(proWorkorderbomService.selectProWorkorderbomByLineId(lineId));
    }

    /**
     * 新增生产工单BOM组成
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:workorder:add')")
    @Log(title = "生产工单BOM组成", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ProWorkorderbom proWorkorderbom)
    {
        proWorkorderbom.setCreateBy(getUsername());
        return toAjax(proWorkorderbomService.insertProWorkorderbom(proWorkorderbom));
    }

    /**
     * 修改生产工单BOM组成
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:workorder:edit')")
    @Log(title = "生产工单BOM组成", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ProWorkorderbom proWorkorderbom)
    {
        proWorkorderbom.setUpdateBy(getUsername());
        return toAjax(proWorkorderbomService.updateProWorkorderbom(proWorkorderbom));
    }

    /**
     * 删除生产工单BOM组成
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:workorder:remove')")
    @Log(title = "生产工单BOM组成", businessType = BusinessType.DELETE)
    @DeleteMapping("/{lineIds}")
    public AjaxResult remove(@PathVariable Long[] lineIds)
    {
        return toAjax(proWorkorderbomService.deleteProWorkorderbomByLineIds(lineIds));
    }
}
