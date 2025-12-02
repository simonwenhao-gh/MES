package com.ktg.mes.pro.service.impl;

import java.util.List;
import com.ktg.common.constant.UserConstants;
import com.ktg.common.utils.DateUtils;
import com.ktg.common.utils.StringUtils;
import com.ktg.system.strategy.AutoCodeUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import com.ktg.mes.pro.mapper.ProTaskMapper;
import com.ktg.mes.pro.mapper.ProWorkorderMapper;
import com.ktg.mes.pro.mapper.ProProcessMapper;
import com.ktg.mes.pro.domain.ProTask;
import com.ktg.mes.pro.domain.ProWorkorder;
import com.ktg.mes.pro.domain.ProProcess;
import com.ktg.mes.pro.service.IProTaskService;
import com.ktg.mes.md.mapper.MdWorkstationMapper;
import com.ktg.mes.md.mapper.MdItemMapper;
import com.ktg.mes.md.domain.MdWorkstation;
import com.ktg.mes.md.domain.MdItem;

/**
 * 生产任务Service业务层处理
 * 
 * @author yinjinlu
 * @date 2022-05-14
 */
@Service
public class ProTaskServiceImpl implements IProTaskService
{
    @Autowired
    private ProTaskMapper proTaskMapper;

    @Autowired
    private AutoCodeUtil autoCodeUtil;

    @Autowired
    private ProWorkorderMapper proWorkorderMapper;

    @Autowired
    private MdWorkstationMapper mdWorkstationMapper;

    @Autowired
    private ProProcessMapper proProcessMapper;

    @Autowired
    private MdItemMapper mdItemMapper;

    /**
     * 查询生产任务
     * 
     * @param taskId 生产任务主键
     * @return 生产任务
     */
    @Override
    public ProTask selectProTaskByTaskId(Long taskId)
    {
        return proTaskMapper.selectProTaskByTaskId(taskId);
    }

    /**
     * 查询生产任务列表
     *
     * @param proTask 生产任务
     * @return 生产任务
     */
    @Override
    public List<ProTask> selectProTaskList(ProTask proTask)
    {
        List<ProTask> list = proTaskMapper.selectProTaskList(proTask);
        // 为甘特图设置默认值
        for (ProTask task : list) {
            if (task.getProgress() == null) {
                task.setProgress(0.0);
            }
            if (task.getType() == null || task.getType().isEmpty()) {
                task.setType("task");
            }
        }
        return list;
    }

    /**
     * 查询某个工单的各个工序生产进度
     * @param workorderId
     * @return
     */
    @Override
    public List<ProTask> selectProTaskProcessViewByWorkorder(Long workorderId) {
        return proTaskMapper.selectProTaskProcessViewByWorkorder(workorderId);
    }

    /**
     * 新增生产任务
     *
     * @param proTask 生产任务
     * @return 结果
     */
    @Override
    public int insertProTask(ProTask proTask)
    {
        // 生成任务编码
        if (StringUtils.isBlank(proTask.getTaskCode())) {
            proTask.setTaskCode(autoCodeUtil.genSerialCode(UserConstants.TASK_CODE, null));
        }

        // 从工单表中查询并填充工单相关字段
        if (proTask.getWorkorderId() != null) {
            ProWorkorder workorder = proWorkorderMapper.selectProWorkorderByWorkorderId(proTask.getWorkorderId());
            if (workorder != null) {
                if (StringUtils.isBlank(proTask.getWorkorderCode())) {
                    proTask.setWorkorderCode(workorder.getWorkorderCode());
                }
                if (StringUtils.isBlank(proTask.getWorkorderName())) {
                    proTask.setWorkorderName(workorder.getWorkorderName());
                }
                // 从工单中获取物料信息（工单使用productId/productCode/productName）
                if (proTask.getItemId() == null && workorder.getProductId() != null) {
                    proTask.setItemId(workorder.getProductId());
                }
                if (StringUtils.isBlank(proTask.getItemCode()) && StringUtils.isNotBlank(workorder.getProductCode())) {
                    proTask.setItemCode(workorder.getProductCode());
                }
                if (StringUtils.isBlank(proTask.getItemName()) && StringUtils.isNotBlank(workorder.getProductName())) {
                    proTask.setItemName(workorder.getProductName());
                }
                if (StringUtils.isBlank(proTask.getUnitOfMeasure()) && StringUtils.isNotBlank(workorder.getUnitOfMeasure())) {
                    proTask.setUnitOfMeasure(workorder.getUnitOfMeasure());
                }
            }
        }

        // 从工作站表中查询并填充工作站相关字段
        if (proTask.getWorkstationId() != null) {
            MdWorkstation workstation = mdWorkstationMapper.selectMdWorkstationByWorkstationId(proTask.getWorkstationId());
            if (workstation != null) {
                if (StringUtils.isBlank(proTask.getWorkstationCode())) {
                    proTask.setWorkstationCode(workstation.getWorkstationCode());
                }
                if (StringUtils.isBlank(proTask.getWorkstationName())) {
                    proTask.setWorkstationName(workstation.getWorkstationName());
                }
            }
        }

        // 从工序表中查询并填充工序相关字段
        if (proTask.getProcessId() != null) {
            ProProcess process = proProcessMapper.selectProProcessByProcessId(proTask.getProcessId());
            if (process != null) {
                if (StringUtils.isBlank(proTask.getProcessCode())) {
                    proTask.setProcessCode(process.getProcessCode());
                }
                if (StringUtils.isBlank(proTask.getProcessName())) {
                    proTask.setProcessName(process.getProcessName());
                }
            }
        }

        // 如果物料信息仍然缺失，尝试从物料表查询
        if (proTask.getItemId() != null && (StringUtils.isBlank(proTask.getItemCode()) || StringUtils.isBlank(proTask.getItemName()) || StringUtils.isBlank(proTask.getUnitOfMeasure()))) {
            MdItem item = mdItemMapper.selectMdItemById(proTask.getItemId());
            if (item != null) {
                if (StringUtils.isBlank(proTask.getItemCode())) {
                    proTask.setItemCode(item.getItemCode());
                }
                if (StringUtils.isBlank(proTask.getItemName())) {
                    proTask.setItemName(item.getItemName());
                }
                if (StringUtils.isBlank(proTask.getUnitOfMeasure())) {
                    proTask.setUnitOfMeasure(item.getUnitOfMeasure());
                }
            }
        }

        // 生成任务名称（如果为空，使用工序名称或默认名称）
        if (StringUtils.isBlank(proTask.getTaskName())) {
            if (StringUtils.isNotBlank(proTask.getProcessName())) {
                proTask.setTaskName(proTask.getProcessName() + "-任务");
            } else if (StringUtils.isNotBlank(proTask.getWorkorderName())) {
                proTask.setTaskName(proTask.getWorkorderName() + "-任务");
            } else {
                proTask.setTaskName("生产任务-" + proTask.getTaskCode());
            }
        }

        proTask.setCreateTime(DateUtils.getNowDate());
        return proTaskMapper.insertProTask(proTask);
    }

    /**
     * 修改生产任务
     * 
     * @param proTask 生产任务
     * @return 结果
     */
    @Override
    public int updateProTask(ProTask proTask)
    {
        proTask.setUpdateTime(DateUtils.getNowDate());
        return proTaskMapper.updateProTask(proTask);
    }

    /**
     * 批量删除生产任务
     * 
     * @param taskIds 需要删除的生产任务主键
     * @return 结果
     */
    @Override
    public int deleteProTaskByTaskIds(Long[] taskIds)
    {
        return proTaskMapper.deleteProTaskByTaskIds(taskIds);
    }

    /**
     * 删除生产任务信息
     * 
     * @param taskId 生产任务主键
     * @return 结果
     */
    @Override
    public int deleteProTaskByTaskId(Long taskId)
    {
        return proTaskMapper.deleteProTaskByTaskId(taskId);
    }
}
