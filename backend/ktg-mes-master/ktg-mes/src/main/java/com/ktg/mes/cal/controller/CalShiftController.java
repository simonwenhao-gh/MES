package com.ktg.mes.cal.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ktg.common.annotation.Log;
import com.ktg.common.core.controller.BaseController;
import com.ktg.common.core.domain.AjaxResult;
import com.ktg.common.enums.BusinessType;
import com.ktg.mes.cal.domain.CalShift;
import com.ktg.mes.cal.service.ICalShiftService;
import com.ktg.common.utils.poi.ExcelUtil;
import com.ktg.common.core.page.TableDataInfo;

/**
 * 班次Controller
 *
 * @author ktg
 * @date 2025-11-27
 */
@RestController
@RequestMapping("/mes/cal/calshift")
public class CalShiftController extends BaseController
{
    @Autowired
    private ICalShiftService calShiftService;

    @PreAuthorize("@ss.hasPermi('mes:cal:calshift:list')")
    @GetMapping("/list")
    public TableDataInfo list(CalShift calShift)
    {
        startPage();
        List<CalShift> list = calShiftService.selectCalShiftList(calShift);
        return getDataTable(list);
    }

    @PreAuthorize("@ss.hasPermi('mes:cal:calshift:export')")
    @Log(title = "班次", businessType = BusinessType.EXPORT)
    @PostMapping("/export")
    public void export(HttpServletResponse response, CalShift calShift)
    {
        List<CalShift> list = calShiftService.selectCalShiftList(calShift);
        ExcelUtil<CalShift> util = new ExcelUtil<CalShift>(CalShift.class);
        util.exportExcel(response, list, "班次数据");
    }

    @PreAuthorize("@ss.hasPermi('mes:cal:calshift:query')")
    @GetMapping(value = "/{shiftId}")
    public AjaxResult getInfo(@PathVariable("shiftId") Long shiftId)
    {
        return AjaxResult.success(calShiftService.selectCalShiftByShiftId(shiftId));
    }

    @PreAuthorize("@ss.hasPermi('mes:cal:calshift:add')")
    @Log(title = "班次", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody CalShift calShift)
    {
        calShift.setCreateBy(getUsername());
        return toAjax(calShiftService.insertCalShift(calShift));
    }

    @PreAuthorize("@ss.hasPermi('mes:cal:calshift:edit')")
    @Log(title = "班次", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody CalShift calShift)
    {
        calShift.setUpdateBy(getUsername());
        return toAjax(calShiftService.updateCalShift(calShift));
    }

    @PreAuthorize("@ss.hasPermi('mes:cal:calshift:remove')")
    @Log(title = "班次", businessType = BusinessType.DELETE)
    @DeleteMapping("/{shiftIds}")
    public AjaxResult remove(@PathVariable Long[] shiftIds)
    {
        return toAjax(calShiftService.deleteCalShiftByShiftIds(shiftIds));
    }
}
