package com.ktg.mes.cal.controller;

import java.util.Date;
import java.util.List;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.ktg.common.core.controller.BaseController;
import com.ktg.common.core.domain.AjaxResult;
import com.ktg.mes.cal.domain.CalCalendar;
import com.ktg.mes.cal.service.ICalCalendarService;

/**
 * 排班日历Controller
 *
 * @author ktg
 * @date 2025-11-29
 */
@RestController
@RequestMapping("/mes/cal/calcalendar")
public class CalCalendarController extends BaseController
{
    @Autowired
    private ICalCalendarService calCalendarService;

    /**
     * 查询某个班组类型在某月的排班日历
     */
    @PreAuthorize("@ss.hasPermi('mes:cal:calcalendar:list')")
    @GetMapping("/listByType")
    public AjaxResult listByType(
            @RequestParam("day") @DateTimeFormat(pattern = "yyyy-MM-dd") Date day,
            @RequestParam("calendarType") String calendarType)
    {
        List<CalCalendar> list = calCalendarService.getCalendarByType(day, calendarType);
        return AjaxResult.success(list);
    }

    /**
     * 查询某个班组在某个月的排班日历
     */
    @PreAuthorize("@ss.hasPermi('mes:cal:calcalendar:list')")
    @GetMapping("/listByTeam")
    public AjaxResult listByTeam(
            @RequestParam("day") @DateTimeFormat(pattern = "yyyy-MM-dd") Date day,
            @RequestParam("teamId") Long teamId)
    {
        List<CalCalendar> list = calCalendarService.getCalendarByTeam(day, teamId);
        return AjaxResult.success(list);
    }

    /**
     * 查询某个人在某月的排班日历
     */
    @PreAuthorize("@ss.hasPermi('mes:cal:calcalendar:list')")
    @GetMapping("/listByUser")
    public AjaxResult listByUser(
            @RequestParam("day") @DateTimeFormat(pattern = "yyyy-MM-dd") Date day,
            @RequestParam("userId") Long userId)
    {
        List<CalCalendar> list = calCalendarService.getCalendarByUser(day, userId);
        return AjaxResult.success(list);
    }

    /**
     * 查询排班日历（通用接口）
     * 根据queryType参数决定查询方式：type/team/user
     */
    @PreAuthorize("@ss.hasPermi('mes:cal:calcalendar:list')")
    @GetMapping("/list")
    public AjaxResult list(CalCalendar calCalendar)
    {
        if (calCalendar.getQueryType() == null) {
            return AjaxResult.error("查询类型不能为空");
        }

        List<CalCalendar> list = null;
        switch (calCalendar.getQueryType()) {
            case "type":
                if (calCalendar.getCalendarType() == null) {
                    return AjaxResult.error("班组类型不能为空");
                }
                list = calCalendarService.getCalendarByType(calCalendar.getDate(), calCalendar.getCalendarType());
                break;
            case "team":
                if (calCalendar.getTeamId() == null) {
                    return AjaxResult.error("班组ID不能为空");
                }
                list = calCalendarService.getCalendarByTeam(calCalendar.getDate(), calCalendar.getTeamId());
                break;
            case "user":
                if (calCalendar.getUserId() == null) {
                    return AjaxResult.error("用户ID不能为空");
                }
                list = calCalendarService.getCalendarByUser(calCalendar.getDate(), calCalendar.getUserId());
                break;
            default:
                return AjaxResult.error("查询类型无效，必须为：type/team/user");
        }

        return AjaxResult.success(list);
    }
}
