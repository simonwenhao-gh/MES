package com.ktg.mes.pro.controller;

import java.util.List;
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
import com.ktg.mes.pro.domain.ProRouteProcess;
import com.ktg.mes.pro.service.IProRouteProcessService;
import com.ktg.common.core.page.TableDataInfo;

/**
 * 工艺路线工序Controller
 *
 * @author ktg
 * @date 2025-11-29
 */
@RestController
@RequestMapping("/mes/pro/routeprocess")
public class ProRouteProcessController extends BaseController
{
    @Autowired
    private IProRouteProcessService proRouteProcessService;

    /**
     * 查询工艺路线工序列表
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:routeprocess:list')")
    @GetMapping("/list")
    public TableDataInfo list(ProRouteProcess proRouteProcess)
    {
        startPage();
        List<ProRouteProcess> list = proRouteProcessService.selectProRouteProcessList(proRouteProcess);
        return getDataTable(list);
    }

    /**
     * 根据产品ID查询工艺路线工序列表（用于甘特图）
     */
    @GetMapping("/listProductProcess/{itemId}")
    public AjaxResult listProductProcess(@PathVariable("itemId") Long itemId)
    {
        List<ProRouteProcess> list = proRouteProcessService.selectProRouteProcessByItemId(itemId);
        return AjaxResult.success(list);
    }

    /**
     * 获取工艺路线工序详细信息
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:routeprocess:query')")
    @GetMapping(value = "/{recordId}")
    public AjaxResult getInfo(@PathVariable("recordId") Long recordId)
    {
        return AjaxResult.success(proRouteProcessService.selectProRouteProcessByRecordId(recordId));
    }

    /**
     * 新增工艺路线工序
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:routeprocess:add')")
    @Log(title = "工艺路线工序", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ProRouteProcess proRouteProcess)
    {
        proRouteProcess.setCreateBy(getUsername());
        return toAjax(proRouteProcessService.insertProRouteProcess(proRouteProcess));
    }

    /**
     * 修改工艺路线工序
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:routeprocess:edit')")
    @Log(title = "工艺路线工序", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ProRouteProcess proRouteProcess)
    {
        proRouteProcess.setUpdateBy(getUsername());
        return toAjax(proRouteProcessService.updateProRouteProcess(proRouteProcess));
    }

    /**
     * 删除工艺路线工序
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:routeprocess:remove')")
    @Log(title = "工艺路线工序", businessType = BusinessType.DELETE)
    @DeleteMapping("/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        return toAjax(proRouteProcessService.deleteProRouteProcessByRecordIds(recordIds));
    }
}
