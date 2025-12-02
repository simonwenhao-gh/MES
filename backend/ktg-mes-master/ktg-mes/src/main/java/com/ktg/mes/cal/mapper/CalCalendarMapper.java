package com.ktg.mes.cal.mapper;

import com.ktg.mes.cal.domain.CalCalendar;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

/**
 * ’íå†Mapper¥ã
 *
 * @author ktg
 * @date 2024-11-29
 */
public interface CalCalendarMapper
{
    /**
     * åâĞ*íÄ{‹(Ğ„’íå†
     *
     * @param startDate å
     * @param endDate +å
     * @param calendarType íÄ{‹
     * @return ’íå†h
     */
    List<CalCalendar> selectCalendarByType(@Param("startDate") Date startDate,
                                           @Param("endDate") Date endDate,
                                           @Param("calendarType") String calendarType);

    /**
     * åâĞ*íÄ(Ğ*„’íå†
     *
     * @param startDate å
     * @param endDate +å
     * @param teamId íÄID
     * @return ’íå†h
     */
    List<CalCalendar> selectCalendarByTeam(@Param("startDate") Date startDate,
                                           @Param("endDate") Date endDate,
                                           @Param("teamId") Long teamId);

    /**
     * åâĞ*º(Ğ„’íå†
     *
     * @param startDate å
     * @param endDate +å
     * @param userId (7ID
     * @return ’íå†h
     */
    List<CalCalendar> selectCalendarByUser(@Param("startDate") Date startDate,
                                           @Param("endDate") Date endDate,
                                           @Param("userId") Long userId);
}
