package com.ktg.mes.pro.mapper;

import java.util.List;
import com.ktg.mes.pro.domain.ProProcess;

/**
 * 工序设置Mapper接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface ProProcessMapper
{
    /**
     * 查询工序设置
     *
     * @param processId 工序设置主键
     * @return 工序设置
     */
    public ProProcess selectProProcessByProcessId(Long processId);

    /**
     * 查询工序设置列表
     *
     * @param proProcess 工序设置
     * @return 工序设置集合
     */
    public List<ProProcess> selectProProcessList(ProProcess proProcess);

    /**
     * 新增工序设置
     *
     * @param proProcess 工序设置
     * @return 结果
     */
    public int insertProProcess(ProProcess proProcess);

    /**
     * 修改工序设置
     *
     * @param proProcess 工序设置
     * @return 结果
     */
    public int updateProProcess(ProProcess proProcess);

    /**
     * 删除工序设置
     *
     * @param processId 工序设置主键
     * @return 结果
     */
    public int deleteProProcessByProcessId(Long processId);

    /**
     * 批量删除工序设置
     *
     * @param processIds 需要删除的数据主键集合
     * @return 结果
     */
    public int deleteProProcessByProcessIds(Long[] processIds);

    /**
     * 检查工序编码是否唯一
     *
     * @param proProcess 工序设置
     * @return 结果
     */
    public ProProcess checkProcessCodeUnique(ProProcess proProcess);
}
