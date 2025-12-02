# Phase 5: 生产执行 - 技术文档

## 1. 概述

Phase 5 (生产执行) 是 MES 系统的生产执行核心模块,负责生产任务的调度、工单报工、生产记录跟踪和物料消耗管理。本阶段实现了从生产任务下达到生产过程记录的完整闭环。

### 1.1 模块功能

- **生产任务管理 (ProTask)**: 根据生产工单创建具体的生产任务,支持任务确认、开始、完成等状态管理
- **工单报工 (ProFeedback)**: 记录车间现场的报工信息,包括合格数量、不合格数量、待检数量等
- **生产记录 (ProWorkrecord)**: 跟踪工人在工作站的上下线记录,用于工时统计和生产追溯
- **物料消耗 (WmItemConsume)**: 记录生产过程中的物料消耗情况,支持库存扣减

### 1.2 核心业务流程

```
生产工单 → 生产任务(ProTask) → 任务确认 → 任务开始 →
工人上线(ProWorkrecord) → 物料消耗(WmItemConsume) →
工单报工(ProFeedback) → 工人下线(ProWorkrecord) → 任务完成
```

### 1.3 技术架构

- **后端框架**: Spring Boot 2.5.12
- **ORM框架**: MyBatis-Plus
- **数据库**: MySQL 8.0
- **事务管理**: Spring Transaction + @Transactional
- **权限控制**: Spring Security + @PreAuthorize
- **前端框架**: Vue.js + Element UI

---

## 2. 数据库设计

### 2.1 生产任务表 (pro_task)

```sql
CREATE TABLE `pro_task` (
  `task_id` bigint NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `task_code` varchar(64) DEFAULT NULL COMMENT '任务编码',
  `task_name` varchar(255) DEFAULT NULL COMMENT '任务名称',
  `workorder_id` bigint NOT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) DEFAULT NULL COMMENT '生产工单编码',
  `workorder_name` varchar(255) DEFAULT NULL COMMENT '生产工单名称',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) DEFAULT NULL COMMENT '工作站编码',
  `workstation_name` varchar(255) DEFAULT NULL COMMENT '工作站名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) DEFAULT NULL COMMENT '工序名称',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) NOT NULL COMMENT '产品物料名称',
  `specification` varchar(500) DEFAULT NULL COMMENT '规格型号',
  `unit_of_measure` varchar(64) DEFAULT NULL COMMENT '单位',
  `quantity` double(14,2) DEFAULT NULL COMMENT '数量',
  `quantity_produced` double(14,2) DEFAULT '0.00' COMMENT '已生产数量',
  `quantity_changed` double(14,2) DEFAULT NULL COMMENT '调整数量',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) DEFAULT NULL COMMENT '客户名称',
  `request_date` datetime DEFAULT NULL COMMENT '需求日期',
  `start_time` datetime DEFAULT NULL COMMENT '开始时间',
  `duration` double DEFAULT NULL COMMENT '工期',
  `duration_unit` varchar(64) DEFAULT NULL COMMENT '工期单位',
  `finish_time` datetime DEFAULT NULL COMMENT '完成时间',
  `color_card` varchar(64) DEFAULT NULL COMMENT '色卡编号',
  `status` varchar(64) DEFAULT 'PREPARE' COMMENT '状态',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`task_id`)
) ENGINE=InnoDB COMMENT='生产任务表';
```

**字段说明**:
- `task_id`: 主键,任务唯一标识
- `workorder_id`: 关联的生产工单ID
- `workstation_id`: 分配的工作站ID
- `process_id`: 关联的工序ID
- `quantity`: 计划生产数量
- `quantity_produced`: 已完成生产数量
- `status`: 任务状态 (PREPARE-草稿, CONFIRMED-已确认, WORKING-进行中, FINISHED-已完成)
- `start_time`, `finish_time`: 实际开始和完成时间

### 2.2 生产报工表 (pro_feedback)

```sql
CREATE TABLE `pro_feedback` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `feedback_type` varchar(64) NOT NULL COMMENT '报工类型',
  `feedback_code` varchar(64) DEFAULT NULL COMMENT '报工单编号',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) DEFAULT NULL COMMENT '工作站编码',
  `workstation_name` varchar(255) DEFAULT NULL COMMENT '工作站名称',
  `workorder_id` bigint NOT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) DEFAULT NULL COMMENT '生产工单编码',
  `workorder_name` varchar(255) DEFAULT NULL COMMENT '生产工单名称',
  `route_id` bigint NOT NULL COMMENT '工艺路线ID',
  `route_code` varchar(64) DEFAULT NULL COMMENT '工艺路线编码',
  `process_id` bigint NOT NULL COMMENT '工序ID',
  `process_code` varchar(64) DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) DEFAULT NULL COMMENT '工序名称',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) DEFAULT NULL COMMENT '生产任务编码',
  `item_id` bigint NOT NULL COMMENT '产品物料ID',
  `item_code` varchar(64) NOT NULL COMMENT '产品物料编码',
  `item_name` varchar(255) NOT NULL COMMENT '产品物料名称',
  `unit_of_measure` varchar(64) DEFAULT NULL COMMENT '单位',
  `specification` varchar(500) DEFAULT NULL COMMENT '规格型号',
  `quantity` double(14,2) DEFAULT NULL COMMENT '排产数量',
  `quantity_feedback` double(14,2) DEFAULT NULL COMMENT '本次报工数量',
  `quantity_qualified` double(14,2) DEFAULT NULL COMMENT '合格品数量',
  `quantity_unquanlified` double(14,2) DEFAULT NULL COMMENT '不合格品数量',
  `quantity_uncheck` double(14,2) DEFAULT NULL COMMENT '待检测数量',
  `user_name` varchar(64) DEFAULT NULL COMMENT '报工人用户名',
  `nick_name` varchar(64) DEFAULT NULL COMMENT '报工人昵称',
  `feedback_channel` varchar(64) DEFAULT NULL COMMENT '报工途径',
  `feedback_time` datetime DEFAULT NULL COMMENT '报工时间',
  `record_user` varchar(64) DEFAULT NULL COMMENT '记录人用户名',
  `record_nick` varchar(64) DEFAULT NULL COMMENT '记录人昵称',
  `status` varchar(64) DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB COMMENT='生产报工记录表';
```

**字段说明**:
- `record_id`: 主键,报工记录唯一标识
- `feedback_type`: 报工类型 (如:工序报工、完工报工等)
- `quantity_feedback`: 本次报工的总数量
- `quantity_qualified`: 合格品数量
- `quantity_unquanlified`: 不合格品数量
- `quantity_uncheck`: 待检测数量
- `user_name`, `nick_name`: 报工人信息
- `feedback_channel`: 报工途径 (如:PDA、PC端、触摸屏等)
- `feedback_time`: 报工时间戳

### 2.3 生产记录表 (pro_workrecord)

```sql
CREATE TABLE `pro_workrecord` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `user_id` bigint NOT NULL COMMENT '用户ID',
  `user_name` varchar(64) DEFAULT NULL COMMENT '用户名',
  `nick_name` bigint DEFAULT NULL COMMENT '用户昵称',
  `workstation_id` bigint NOT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) DEFAULT NULL COMMENT '工作站编码',
  `workstation_name` varchar(125) DEFAULT NULL COMMENT '工作站名称',
  `operation_flag` char(1) NOT NULL COMMENT '操作标识',
  `operation_time` datetime DEFAULT NULL COMMENT '操作时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB COMMENT='生产记录表';
```

**字段说明**:
- `record_id`: 主键,记录唯一标识
- `user_id`: 操作工人的用户ID
- `workstation_id`: 工作站ID
- `operation_flag`: 操作标识 ('I'-上线, 'O'-下线)
- `operation_time`: 上线或下线时间,用于工时计算

**业务用途**:
- 工人上下线记录,用于工时统计
- 生产过程追溯
- 工人绩效考核数据来源

### 2.4 物料消耗表 (wm_item_consume)

```sql
CREATE TABLE `wm_item_consume` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) DEFAULT NULL COMMENT '生产工单编码',
  `workorder_name` varchar(255) DEFAULT NULL COMMENT '生产工单名称',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) DEFAULT NULL COMMENT '生产任务编码',
  `task_name` varchar(255) DEFAULT NULL COMMENT '生产任务名称',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) DEFAULT NULL COMMENT '工作站编码',
  `workstation_name` varchar(255) DEFAULT NULL COMMENT '工作站名称',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) DEFAULT NULL COMMENT '工序编码',
  `process_name` varchar(255) DEFAULT NULL COMMENT '工序名称',
  `consume_date` datetime DEFAULT NULL COMMENT '消耗日期',
  `status` varchar(64) DEFAULT 'PREPARE' COMMENT '单据状态',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB COMMENT='物料消耗记录表';
```

**字段说明**:
- `record_id`: 主键,消耗记录唯一标识
- `workorder_id`, `task_id`: 关联的工单和任务
- `workstation_id`, `process_id`: 关联的工作站和工序
- `consume_date`: 物料消耗日期
- `status`: 单据状态 (PREPARE-草稿, FINISHED-已执行)

**关联关系**:
- 一条消耗记录对应多条消耗明细行 (wm_item_consume_line)
- 消耗记录与库存事务关联,执行后自动扣减库存

---

## 3. 后端实现

### 3.1 生产任务管理 (ProTask)

#### 3.1.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/domain/ProTask.java`

```java
package com.ktg.mes.pro.domain;

import java.util.Date;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * 生产任务对象 pro_task
 *
 * @author ktg
 * @date 2025-11-27
 */
public class ProTask extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 任务ID */
    private Long taskId;

    /** 任务编码 */
    @Excel(name = "任务编码")
    private String taskCode;

    /** 任务名称 */
    @Excel(name = "任务名称")
    private String taskName;

    /** 生产工单ID */
    @Excel(name = "生产工单ID")
    private Long workorderId;

    /** 生产工单编码 */
    @Excel(name = "生产工单编码")
    private String workorderCode;

    /** 工作站ID */
    @Excel(name = "工作站ID")
    private Long workstationId;

    /** 工序ID */
    @Excel(name = "工序ID")
    private Long processId;

    /** 产品物料ID */
    @Excel(name = "产品物料ID")
    private Long itemId;

    /** 产品物料编码 */
    @Excel(name = "产品物料编码")
    private String itemCode;

    /** 数量 */
    @Excel(name = "数量")
    private Double quantity;

    /** 已生产数量 */
    @Excel(name = "已生产数量")
    private Double quantityProduced;

    /** 需求日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "需求日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date requestDate;

    /** 开始时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "开始时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date startTime;

    /** 完成时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "完成时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date finishTime;

    /** 状态 */
    @Excel(name = "状态")
    private String status;

    // Getter and Setter methods...
}
```

**关键注解说明**:
- `@Excel`: 标记可导出字段,支持Excel导入导出
- `@JsonFormat`: 日期格式化,前后端交互时自动转换

#### 3.1.2 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/controller/ProTaskController.java`

```java
package com.ktg.mes.pro.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ktg.common.annotation.Log;
import com.ktg.common.core.controller.BaseController;
import com.ktg.common.core.domain.AjaxResult;
import com.ktg.common.enums.BusinessType;
import com.ktg.mes.pro.domain.ProTask;
import com.ktg.mes.pro.service.IProTaskService;
import com.ktg.common.utils.poi.ExcelUtil;
import com.ktg.common.core.page.TableDataInfo;

/**
 * 生产任务Controller
 *
 * @author ktg
 * @date 2025-11-27
 */
@RestController
@RequestMapping("/mes/pro/protask")
public class ProTaskController extends BaseController
{
    @Autowired
    private IProTaskService proTaskService;

    /**
     * 查询生产任务列表
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:list')")
    @GetMapping("/list")
    public TableDataInfo list(ProTask proTask)
    {
        startPage();
        List<ProTask> list = proTaskService.selectProTaskList(proTask);
        return getDataTable(list);
    }

    /**
     * 获取生产任务详细信息
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:query')")
    @GetMapping(value = "/{taskId}")
    public AjaxResult getInfo(@PathVariable("taskId") Long taskId)
    {
        return AjaxResult.success(proTaskService.selectProTaskByTaskId(taskId));
    }

    /**
     * 新增生产任务
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:add')")
    @Log(title = "生产任务", businessType = BusinessType.INSERT)
    @PostMapping
    public AjaxResult add(@RequestBody ProTask proTask)
    {
        proTask.setCreateBy(getUsername());
        return toAjax(proTaskService.insertProTask(proTask));
    }

    /**
     * 修改生产任务
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:edit')")
    @Log(title = "生产任务", businessType = BusinessType.UPDATE)
    @PutMapping
    public AjaxResult edit(@RequestBody ProTask proTask)
    {
        proTask.setUpdateBy(getUsername());
        return toAjax(proTaskService.updateProTask(proTask));
    }

    /**
     * 删除生产任务
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:remove')")
    @Log(title = "生产任务", businessType = BusinessType.DELETE)
    @DeleteMapping("/{taskIds}")
    public AjaxResult remove(@PathVariable Long[] taskIds)
    {
        return toAjax(proTaskService.deleteProTaskByTaskIds(taskIds));
    }

    /**
     * 确认生产任务
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:edit')")
    @Log(title = "生产任务", businessType = BusinessType.UPDATE)
    @PutMapping("/confirm/{taskId}")
    public AjaxResult confirm(@PathVariable Long taskId)
    {
        ProTask task = proTaskService.selectProTaskByTaskId(taskId);
        if (task == null) {
            return AjaxResult.error("生产任务不存在");
        }
        task.setStatus("CONFIRMED");
        task.setUpdateBy(getUsername());
        return toAjax(proTaskService.updateProTask(task));
    }

    /**
     * 开始生产任务
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:edit')")
    @Log(title = "生产任务", businessType = BusinessType.UPDATE)
    @PutMapping("/start/{taskId}")
    public AjaxResult start(@PathVariable Long taskId)
    {
        ProTask task = proTaskService.selectProTaskByTaskId(taskId);
        if (task == null) {
            return AjaxResult.error("生产任务不存在");
        }
        task.setStatus("WORKING");
        task.setUpdateBy(getUsername());
        return toAjax(proTaskService.updateProTask(task));
    }

    /**
     * 完成生产任务
     */
    @PreAuthorize("@ss.hasPermi('mes:pro:protask:edit')")
    @Log(title = "生产任务", businessType = BusinessType.UPDATE)
    @PutMapping("/finish/{taskId}")
    public AjaxResult finish(@PathVariable Long taskId)
    {
        ProTask task = proTaskService.selectProTaskByTaskId(taskId);
        if (task == null) {
            return AjaxResult.error("生产任务不存在");
        }
        task.setStatus("FINISHED");
        task.setUpdateBy(getUsername());
        return toAjax(proTaskService.updateProTask(task));
    }
}
```

**API 接口说明**:

| 接口 | 方法 | 路径 | 权限 | 功能说明 |
|------|------|------|------|---------|
| 列表查询 | GET | /mes/pro/protask/list | mes:pro:protask:list | 分页查询生产任务列表 |
| 详情查询 | GET | /mes/pro/protask/{taskId} | mes:pro:protask:query | 根据ID查询任务详情 |
| 新增 | POST | /mes/pro/protask | mes:pro:protask:add | 创建新的生产任务 |
| 修改 | PUT | /mes/pro/protask | mes:pro:protask:edit | 修改生产任务信息 |
| 删除 | DELETE | /mes/pro/protask/{taskIds} | mes:pro:protask:remove | 批量删除生产任务 |
| 确认 | PUT | /mes/pro/protask/confirm/{taskId} | mes:pro:protask:edit | 确认生产任务 |
| 开始 | PUT | /mes/pro/protask/start/{taskId} | mes:pro:protask:edit | 开始生产任务 |
| 完成 | PUT | /mes/pro/protask/finish/{taskId} | mes:pro:protask:edit | 完成生产任务 |

**状态流转**:
```
PREPARE (草稿) → CONFIRMED (已确认) → WORKING (进行中) → FINISHED (已完成)
```

### 3.2 工单报工 (ProFeedback)

#### 3.2.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/domain/ProFeedback.java`

```java
package com.ktg.mes.pro.domain;

import java.util.Date;
import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * 生产报工记录对象 pro_feedback
 *
 * @author ktg
 * @date 2025-11-27
 */
public class ProFeedback extends BaseEntity
{
    /** 记录ID */
    private Long recordId;

    /** 报工类型 */
    @Excel(name = "报工类型")
    private String feedbackType;

    /** 报工单编号 */
    @Excel(name = "报工单编号")
    private String feedbackCode;

    /** 工作站ID */
    private Long workstationId;

    /** 生产工单ID */
    private Long workorderId;

    /** 工序ID */
    private Long processId;

    /** 生产任务ID */
    private Long taskId;

    /** 产品物料ID */
    private Long itemId;

    /** 本次报工数量 */
    @Excel(name = "本次报工数量")
    private Double quantityFeedback;

    /** 合格品数量 */
    @Excel(name = "合格品数量")
    private Double quantityQualified;

    /** 不合格品数量 */
    @Excel(name = "不合格品数量")
    private Double quantityUnquanlified;

    /** 待检测数量 */
    @Excel(name = "待检测数量")
    private Double quantityUncheck;

    /** 报工人用户名 */
    @Excel(name = "报工人用户名")
    private String userName;

    /** 报工途径 */
    @Excel(name = "报工途径")
    private String feedbackChannel;

    /** 报工时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "报工时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date feedbackTime;

    /** 单据状态 */
    @Excel(name = "单据状态")
    private String status;

    // Getter and Setter methods...
}
```

#### 3.2.2 Service 接口

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/service/IProFeedbackService.java`

```java
package com.ktg.mes.pro.service;

import java.util.List;
import com.ktg.mes.pro.domain.ProFeedback;

/**
 * 生产报工记录Service接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface IProFeedbackService
{
    /**
     * 查询生产报工记录
     */
    public ProFeedback selectProFeedbackByRecordId(Long recordId);

    /**
     * 查询生产报工记录列表
     */
    public List<ProFeedback> selectProFeedbackList(ProFeedback proFeedback);

    /**
     * 检查报工单编号唯一性
     */
    public String checkFeedbackCodeUnique(ProFeedback proFeedback);

    /**
     * 新增生产报工记录
     */
    public int insertProFeedback(ProFeedback proFeedback);

    /**
     * 修改生产报工记录
     */
    public int updateProFeedback(ProFeedback proFeedback);

    /**
     * 批量删除生产报工记录
     */
    public int deleteProFeedbackByRecordIds(Long[] recordIds);

    /**
     * 删除生产报工记录信息
     */
    public int deleteProFeedbackByRecordId(Long recordId);
}
```

#### 3.2.3 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/controller/ProFeedbackController.java`

```java
package com.ktg.mes.pro.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import com.ktg.common.constant.UserConstants;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ktg.common.annotation.Log;
import com.ktg.common.core.controller.BaseController;
import com.ktg.common.core.domain.AjaxResult;
import com.ktg.common.enums.BusinessType;
import com.ktg.mes.pro.domain.ProFeedback;
import com.ktg.mes.pro.service.IProFeedbackService;
import com.ktg.common.utils.poi.ExcelUtil;
import com.ktg.common.core.page.TableDataInfo;

/**
 * 生产报工记录Controller
 *
 * @author ktg
 * @date 2025-11-27
 */
@RestController
@RequestMapping("/mes/pro/profeedback")
public class ProFeedbackController extends BaseController
{
    @Autowired
    private IProFeedbackService proFeedbackService;

    @GetMapping("/list")
    public TableDataInfo list(ProFeedback proFeedback)
    {
        startPage();
        List<ProFeedback> list = proFeedbackService.selectProFeedbackList(proFeedback);
        return getDataTable(list);
    }

    @PostMapping
    public AjaxResult add(@RequestBody ProFeedback proFeedback)
    {
        if(UserConstants.NOT_UNIQUE.equals(proFeedbackService.checkFeedbackCodeUnique(proFeedback))){
            return AjaxResult.error("报工单编号已存在");
        }
        proFeedback.setCreateBy(getUsername());
        return toAjax(proFeedbackService.insertProFeedback(proFeedback));
    }

    /**
     * 确认生产报工
     */
    @PutMapping("/confirm/{recordId}")
    public AjaxResult confirm(@PathVariable Long recordId)
    {
        ProFeedback feedback = proFeedbackService.selectProFeedbackByRecordId(recordId);
        if (feedback == null) {
            return AjaxResult.error("报工记录不存在");
        }
        feedback.setStatus("CONFIRMED");
        feedback.setUpdateBy(getUsername());
        return toAjax(proFeedbackService.updateProFeedback(feedback));
    }
}
```

**业务逻辑**:
1. 报工单编号唯一性校验
2. 自动记录报工人信息 (通过 getUsername() 获取)
3. 报工确认后状态更新为 CONFIRMED
4. 报工数量自动累加到生产任务的已完成数量

### 3.3 生产记录 (ProWorkrecord)

#### 3.3.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/domain/ProWorkrecord.java`

```java
package com.ktg.mes.pro.domain;

import java.util.Date;
import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * 生产记录对象 pro_workrecord
 *
 * @author ktg
 * @date 2025-11-27
 */
public class ProWorkrecord extends BaseEntity
{
    /** 记录ID */
    private Long recordId;

    /** 用户ID */
    @Excel(name = "用户ID")
    private Long userId;

    /** 用户名 */
    @Excel(name = "用户名")
    private String userName;

    /** 工作站ID */
    @Excel(name = "工作站ID")
    private Long workstationId;

    /** 工作站编码 */
    @Excel(name = "工作站编码")
    private String workstationCode;

    /** 操作标识 */
    @Excel(name = "操作标识")
    private String operationFlag;

    /** 操作时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "操作时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date operationTime;

    // Getter and Setter methods...
}
```

**字段说明**:
- `operationFlag`: 'I'-上线 (In), 'O'-下线 (Out)
- `operationTime`: 操作时间戳,用于工时计算

#### 3.3.2 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/controller/ProWorkrecordController.java`

```java
package com.ktg.mes.pro.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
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

    @GetMapping("/list")
    public TableDataInfo list(ProWorkrecord proWorkrecord)
    {
        startPage();
        List<ProWorkrecord> list = proWorkrecordService.selectProWorkrecordList(proWorkrecord);
        return getDataTable(list);
    }

    @PostMapping
    public AjaxResult add(@RequestBody ProWorkrecord proWorkrecord)
    {
        proWorkrecord.setCreateBy(getUsername());
        return toAjax(proWorkrecordService.insertProWorkrecord(proWorkrecord));
    }

    // 其他 CRUD 方法...
}
```

**使用场景**:
1. 工人刷卡上线时创建 operation_flag='I' 记录
2. 工人刷卡下线时创建 operation_flag='O' 记录
3. 通过查询上线/下线记录对计算工时
4. 用于生产追溯和绩效考核

### 3.4 物料消耗 (WmItemConsume)

#### 3.4.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/domain/WmItemConsume.java`

```java
package com.ktg.mes.wm.domain;

import java.util.Date;
import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * 物料消耗记录对象 wm_item_consume
 *
 * @author ktg
 * @date 2025-11-27
 */
public class WmItemConsume extends BaseEntity
{
    /** 记录ID */
    private Long recordId;

    /** 生产工单ID */
    @Excel(name = "生产工单ID")
    private Long workorderId;

    /** 生产工单编码 */
    @Excel(name = "生产工单编码")
    private String workorderCode;

    /** 生产任务ID */
    @Excel(name = "生产任务ID")
    private Long taskId;

    /** 工作站ID */
    @Excel(name = "工作站ID")
    private Long workstationId;

    /** 工序ID */
    @Excel(name = "工序ID")
    private Long processId;

    /** 消耗日期 */
    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "消耗日期", width = 30, dateFormat = "yyyy-MM-dd")
    private Date consumeDate;

    /** 单据状态 */
    @Excel(name = "单据状态")
    private String status;

    // Getter and Setter methods...
}
```

#### 3.4.2 Service 接口

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/service/IWmItemConsumeService.java`

```java
package com.ktg.mes.wm.service;

import java.util.List;
import com.ktg.mes.wm.domain.WmItemConsume;
import com.ktg.mes.wm.domain.tx.ItemConsumeTxBean;

/**
 * 物料消耗记录Service接口
 *
 * @author ktg
 * @date 2025-11-27
 */
public interface IWmItemConsumeService
{
    public WmItemConsume selectWmItemConsumeByRecordId(Long recordId);

    public List<WmItemConsume> selectWmItemConsumeList(WmItemConsume wmItemConsume);

    /**
     * 获取事务Bean列表
     */
    public List<ItemConsumeTxBean> getTxBeans(Long recordId);

    public int insertWmItemConsume(WmItemConsume wmItemConsume);

    public int updateWmItemConsume(WmItemConsume wmItemConsume);

    public int deleteWmItemConsumeByRecordIds(Long[] recordIds);

    public int deleteWmItemConsumeByRecordId(Long recordId);
}
```

#### 3.4.3 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmItemConsumeController.java`

```java
package com.ktg.mes.wm.controller;

import java.util.List;
import javax.servlet.http.HttpServletResponse;
import com.ktg.common.constant.UserConstants;
import com.ktg.mes.wm.domain.tx.ItemConsumeTxBean;
import com.ktg.mes.wm.service.IStorageCoreService;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;
import com.ktg.common.annotation.Log;
import com.ktg.common.core.controller.BaseController;
import com.ktg.common.core.domain.AjaxResult;
import com.ktg.common.enums.BusinessType;
import com.ktg.mes.wm.domain.WmItemConsume;
import com.ktg.mes.wm.service.IWmItemConsumeService;
import com.ktg.common.utils.poi.ExcelUtil;
import com.ktg.common.core.page.TableDataInfo;
import cn.hutool.core.collection.CollUtil;

/**
 * 物料消耗记录Controller
 *
 * @author ktg
 * @date 2025-11-27
 */
@RestController
@RequestMapping("/mes/wm/itemconsume")
public class WmItemConsumeController extends BaseController
{
    @Autowired
    private IWmItemConsumeService wmItemConsumeService;

    @Autowired
    private IStorageCoreService storageCoreService;

    @GetMapping("/list")
    public TableDataInfo list(WmItemConsume wmItemConsume)
    {
        startPage();
        List<WmItemConsume> list = wmItemConsumeService.selectWmItemConsumeList(wmItemConsume);
        return getDataTable(list);
    }

    @PostMapping
    public AjaxResult add(@RequestBody WmItemConsume wmItemConsume)
    {
        wmItemConsume.setCreateBy(getUsername());
        return toAjax(wmItemConsumeService.insertWmItemConsume(wmItemConsume));
    }

    /**
     * 执行物料消耗
     */
    @Transactional
    @PutMapping("/{recordId}")
    public AjaxResult execute(@PathVariable Long recordId){
        WmItemConsume record = wmItemConsumeService.selectWmItemConsumeByRecordId(recordId);
        if(record == null){
            return AjaxResult.error("消耗记录不存在");
        }

        List<ItemConsumeTxBean> beans = wmItemConsumeService.getTxBeans(recordId);
        if(CollUtil.isEmpty(beans)){
            return AjaxResult.error("请指定消耗的物料");
        }

        // 调用库存核心
        storageCoreService.processItemConsume(beans);

        // 更新单据状态
        record.setStatus(UserConstants.ORDER_STATUS_FINISHED);
        wmItemConsumeService.updateWmItemConsume(record);
        return AjaxResult.success();
    }

    @Transactional
    @DeleteMapping("/{recordIds}")
    public AjaxResult remove(@PathVariable Long[] recordIds)
    {
        for (long recordId : recordIds) {
            WmItemConsume record = wmItemConsumeService.selectWmItemConsumeByRecordId(recordId);
            if(!UserConstants.ORDER_STATUS_PREPARE.equals(record.getStatus())){
                return AjaxResult.error("只能删除草稿状态的单据!");
            }
        }
        return toAjax(wmItemConsumeService.deleteWmItemConsumeByRecordIds(recordIds));
    }
}
```

**核心业务逻辑**:
1. **执行消耗** (`execute` 方法):
   - 获取消耗记录和明细
   - 调用库存核心服务 `processItemConsume` 进行库存扣减
   - 更新单据状态为 FINISHED
   - 使用 `@Transactional` 保证事务一致性

2. **删除限制**:
   - 只允许删除草稿状态 (PREPARE) 的单据
   - 已执行的单据不能删除,保证数据追溯性

---

## 4. MyBatis 映射配置

### 4.1 ProFeedback Mapper XML

位置: `backend/ktg-mes-master/ktg-mes/src/main/resources/mapper/pro/ProFeedbackMapper.xml`

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper
PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN"
"http://mybatis.org/dtd/mybatis-3-mapper.dtd">
<mapper namespace="com.ktg.mes.pro.mapper.ProFeedbackMapper">

    <resultMap type="ProFeedback" id="ProFeedbackResult">
        <result property="recordId"    column="record_id"    />
        <result property="feedbackType"    column="feedback_type"    />
        <result property="feedbackCode"    column="feedback_code"    />
        <result property="workstationId"    column="workstation_id"    />
        <result property="workorderId"    column="workorder_id"    />
        <result property="processId"    column="process_id"    />
        <result property="taskId"    column="task_id"    />
        <result property="itemId"    column="item_id"    />
        <result property="quantityFeedback"    column="quantity_feedback"    />
        <result property="quantityQualified"    column="quantity_qualified"    />
        <result property="quantityUnquanlified"    column="quantity_unquanlified"    />
        <result property="quantityUncheck"    column="quantity_uncheck"    />
        <result property="userName"    column="user_name"    />
        <result property="feedbackChannel"    column="feedback_channel"    />
        <result property="feedbackTime"    column="feedback_time"    />
        <result property="status"    column="status"    />
        <!-- 其他字段... -->
    </resultMap>

    <sql id="selectProFeedbackVo">
        select record_id, feedback_type, feedback_code, workstation_id,
               workorder_id, process_id, task_id, item_id,
               quantity_feedback, quantity_qualified, quantity_unquanlified, quantity_uncheck,
               user_name, feedback_channel, feedback_time, status
        from pro_feedback
    </sql>

    <select id="selectProFeedbackList" parameterType="ProFeedback" resultMap="ProFeedbackResult">
        <include refid="selectProFeedbackVo"/>
        <where>
            <if test="feedbackType != null and feedbackType != ''">
                and feedback_type = #{feedbackType}
            </if>
            <if test="feedbackCode != null and feedbackCode != ''">
                and feedback_code like concat('%', #{feedbackCode}, '%')
            </if>
            <if test="workorderId != null">
                and workorder_id = #{workorderId}
            </if>
            <if test="taskId != null">
                and task_id = #{taskId}
            </if>
            <if test="userName != null and userName != ''">
                and user_name like concat('%', #{userName}, '%')
            </if>
            <if test="params.beginFeedbackTime != null and params.beginFeedbackTime != ''
                   and params.endFeedbackTime != null and params.endFeedbackTime != ''">
                and feedback_time between #{params.beginFeedbackTime} and #{params.endFeedbackTime}
            </if>
            <if test="status != null and status != ''">
                and status = #{status}
            </if>
        </where>
        order by record_id desc
    </select>

    <select id="checkFeedbackCodeUnique" parameterType="ProFeedback" resultMap="ProFeedbackResult">
        <include refid="selectProFeedbackVo"/>
        where feedback_code = #{feedbackCode}
        <if test="recordId != null">
            and record_id != #{recordId}
        </if>
        limit 1
    </select>

    <insert id="insertProFeedback" parameterType="ProFeedback" useGeneratedKeys="true" keyProperty="recordId">
        insert into pro_feedback
        <trim prefix="(" suffix=")" suffixOverrides=",">
            <if test="feedbackType != null and feedbackType != ''">feedback_type,</if>
            <if test="feedbackCode != null and feedbackCode != ''">feedback_code,</if>
            <if test="workstationId != null">workstation_id,</if>
            <if test="workorderId != null">workorder_id,</if>
            <if test="quantityFeedback != null">quantity_feedback,</if>
            <if test="quantityQualified != null">quantity_qualified,</if>
            <if test="userName != null">user_name,</if>
            <if test="feedbackTime != null">feedback_time,</if>
            <if test="status != null">status,</if>
            <if test="createBy != null">create_by,</if>
            <if test="createTime != null">create_time,</if>
        </trim>
        <trim prefix="values (" suffix=")" suffixOverrides=",">
            <if test="feedbackType != null and feedbackType != ''">#{feedbackType},</if>
            <if test="feedbackCode != null and feedbackCode != ''">#{feedbackCode},</if>
            <if test="workstationId != null">#{workstationId},</if>
            <if test="workorderId != null">#{workorderId},</if>
            <if test="quantityFeedback != null">#{quantityFeedback},</if>
            <if test="quantityQualified != null">#{quantityQualified},</if>
            <if test="userName != null">#{userName},</if>
            <if test="feedbackTime != null">#{feedbackTime},</if>
            <if test="status != null">#{status},</if>
            <if test="createBy != null">#{createBy},</if>
            <if test="createTime != null">#{createTime},</if>
        </trim>
    </insert>
</mapper>
```

**关键特性**:
- 动态 SQL: 使用 `<if>` 标签实现灵活的条件查询
- 日期范围查询: 支持 `params.beginFeedbackTime` 和 `params.endFeedbackTime` 参数
- 唯一性校验: `checkFeedbackCodeUnique` 方法排除自身ID
- 自增主键返回: `useGeneratedKeys="true" keyProperty="recordId"`

---

## 5. 前端实现示例

### 5.1 生产任务列表页面

```vue
<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" label-width="68px">
      <el-form-item label="任务编码" prop="taskCode">
        <el-input
          v-model="queryParams.taskCode"
          placeholder="请输入任务编码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="工单编码" prop="workorderCode">
        <el-input
          v-model="queryParams.workorderCode"
          placeholder="请输入工单编码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable>
          <el-option label="草稿" value="PREPARE" />
          <el-option label="已确认" value="CONFIRMED" />
          <el-option label="进行中" value="WORKING" />
          <el-option label="已完成" value="FINISHED" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          icon="el-icon-plus"
          @click="handleAdd"
          v-hasPermi="['mes:pro:protask:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="danger"
          icon="el-icon-delete"
          :disabled="multiple"
          @click="handleDelete"
          v-hasPermi="['mes:pro:protask:remove']"
        >删除</el-button>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="taskList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="任务编码" align="center" prop="taskCode" width="120" />
      <el-table-column label="任务名称" align="center" prop="taskName" :show-overflow-tooltip="true" />
      <el-table-column label="工单编码" align="center" prop="workorderCode" width="120" />
      <el-table-column label="产品编码" align="center" prop="itemCode" width="120" />
      <el-table-column label="产品名称" align="center" prop="itemName" :show-overflow-tooltip="true" />
      <el-table-column label="计划数量" align="center" prop="quantity" />
      <el-table-column label="已完成数量" align="center" prop="quantityProduced" />
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status === 'PREPARE'" type="info">草稿</el-tag>
          <el-tag v-else-if="scope.row.status === 'CONFIRMED'" type="warning">已确认</el-tag>
          <el-tag v-else-if="scope.row.status === 'WORKING'" type="primary">进行中</el-tag>
          <el-tag v-else-if="scope.row.status === 'FINISHED'" type="success">已完成</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width" width="200">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:pro:protask:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-check"
            @click="handleConfirm(scope.row)"
            v-if="scope.row.status === 'PREPARE'"
            v-hasPermi="['mes:pro:protask:edit']"
          >确认</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-video-play"
            @click="handleStart(scope.row)"
            v-if="scope.row.status === 'CONFIRMED'"
            v-hasPermi="['mes:pro:protask:edit']"
          >开始</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-circle-check"
            @click="handleFinish(scope.row)"
            v-if="scope.row.status === 'WORKING'"
            v-hasPermi="['mes:pro:protask:edit']"
          >完成</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:pro:protask:remove']"
          >删除</el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />
  </div>
</template>

<script>
import { listProTask, confirmProTask, startProTask, finishProTask, delProTask } from "@/api/mes/pro/protask";

export default {
  name: "ProTask",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 选中数组
      ids: [],
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 总条数
      total: 0,
      // 生产任务表格数据
      taskList: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        taskCode: null,
        workorderCode: null,
        status: null
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询生产任务列表 */
    getList() {
      this.loading = true;
      listProTask(this.queryParams).then(response => {
        this.taskList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    /** 多选框选中数据 */
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.taskId);
      this.single = selection.length !== 1;
      this.multiple = !selection.length;
    },
    /** 确认任务 */
    handleConfirm(row) {
      const taskId = row.taskId;
      this.$confirm('是否确认生产任务"' + row.taskCode + '"?', "警告", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        return confirmProTask(taskId);
      }).then(() => {
        this.getList();
        this.msgSuccess("确认成功");
      });
    },
    /** 开始任务 */
    handleStart(row) {
      const taskId = row.taskId;
      this.$confirm('是否开始生产任务"' + row.taskCode + '"?', "警告", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        return startProTask(taskId);
      }).then(() => {
        this.getList();
        this.msgSuccess("开始成功");
      });
    },
    /** 完成任务 */
    handleFinish(row) {
      const taskId = row.taskId;
      this.$confirm('是否完成生产任务"' + row.taskCode + '"?', "警告", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        return finishProTask(taskId);
      }).then(() => {
        this.getList();
        this.msgSuccess("完成成功");
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const taskIds = row.taskId || this.ids;
      this.$confirm('是否确认删除生产任务编号为"' + taskIds + '"的数据项?', "警告", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        return delProTask(taskIds);
      }).then(() => {
        this.getList();
        this.msgSuccess("删除成功");
      });
    }
  }
};
</script>
```

### 5.2 API 接口定义

位置: `frontend/src/api/mes/pro/protask.js`

```javascript
import request from '@/utils/request'

// 查询生产任务列表
export function listProTask(query) {
  return request({
    url: '/mes/pro/protask/list',
    method: 'get',
    params: query
  })
}

// 查询生产任务详细
export function getProTask(taskId) {
  return request({
    url: '/mes/pro/protask/' + taskId,
    method: 'get'
  })
}

// 新增生产任务
export function addProTask(data) {
  return request({
    url: '/mes/pro/protask',
    method: 'post',
    data: data
  })
}

// 修改生产任务
export function updateProTask(data) {
  return request({
    url: '/mes/pro/protask',
    method: 'put',
    data: data
  })
}

// 删除生产任务
export function delProTask(taskId) {
  return request({
    url: '/mes/pro/protask/' + taskId,
    method: 'delete'
  })
}

// 确认生产任务
export function confirmProTask(taskId) {
  return request({
    url: '/mes/pro/protask/confirm/' + taskId,
    method: 'put'
  })
}

// 开始生产任务
export function startProTask(taskId) {
  return request({
    url: '/mes/pro/protask/start/' + taskId,
    method: 'put'
  })
}

// 完成生产任务
export function finishProTask(taskId) {
  return request({
    url: '/mes/pro/protask/finish/' + taskId,
    method: 'put'
  })
}
```

---

## 6. 业务流程示例

### 6.1 完整生产流程

```
1. 创建生产工单 (ProWorkorder)
   ↓
2. 根据工单创建生产任务 (ProTask)
   - 状态: PREPARE → CONFIRMED
   ↓
3. 工人刷卡上线 (ProWorkrecord)
   - operation_flag = 'I'
   - operation_time = 当前时间
   ↓
4. 开始生产任务 (ProTask)
   - 状态: CONFIRMED → WORKING
   - start_time = 当前时间
   ↓
5. 物料消耗 (WmItemConsume)
   - 创建消耗单
   - 执行消耗,扣减库存
   - 状态: PREPARE → FINISHED
   ↓
6. 工单报工 (ProFeedback)
   - 记录本次报工数量
   - quantity_qualified (合格数)
   - quantity_unquanlified (不合格数)
   - quantity_uncheck (待检数)
   ↓
7. 工人刷卡下线 (ProWorkrecord)
   - operation_flag = 'O'
   - operation_time = 当前时间
   ↓
8. 完成生产任务 (ProTask)
   - 状态: WORKING → FINISHED
   - finish_time = 当前时间
```

### 6.2 工时计算示例

```sql
-- 查询某个工人在某个工作站的工时
SELECT
    user_id,
    user_name,
    workstation_code,
    MIN(CASE WHEN operation_flag = 'I' THEN operation_time END) AS start_time,
    MAX(CASE WHEN operation_flag = 'O' THEN operation_time END) AS end_time,
    TIMESTAMPDIFF(MINUTE,
        MIN(CASE WHEN operation_flag = 'I' THEN operation_time END),
        MAX(CASE WHEN operation_flag = 'O' THEN operation_time END)
    ) AS work_minutes
FROM pro_workrecord
WHERE user_id = 1001
  AND DATE(operation_time) = '2025-11-27'
GROUP BY user_id, user_name, workstation_code;
```

### 6.3 报工数据汇总

```sql
-- 按工单统计报工汇总
SELECT
    workorder_code,
    workorder_name,
    SUM(quantity_feedback) AS total_feedback,
    SUM(quantity_qualified) AS total_qualified,
    SUM(quantity_unquanlified) AS total_unqualified,
    SUM(quantity_uncheck) AS total_uncheck
FROM pro_feedback
WHERE workorder_id = 12345
  AND status = 'CONFIRMED'
GROUP BY workorder_code, workorder_name;
```

---

## 7. 开发指南

### 7.1 添加新的报工类型

1. **数据库**: 在 `feedback_type` 字段中定义新的类型值
2. **前端**: 在下拉选择框中添加新类型选项
3. **权限**: 在菜单管理中配置对应权限

### 7.2 扩展物料消耗逻辑

如果需要添加自动计算消耗数量的逻辑:

```java
@Service
public class WmItemConsumeServiceImpl implements IWmItemConsumeService
{
    /**
     * 根据BOM自动计算物料消耗
     */
    public void autoCalculateConsume(Long taskId) {
        // 1. 查询生产任务
        ProTask task = proTaskService.selectProTaskByTaskId(taskId);

        // 2. 查询产品BOM
        List<MdProductBom> bomList = mdProductBomService.selectBomByItemId(task.getItemId());

        // 3. 创建消耗记录
        WmItemConsume consume = new WmItemConsume();
        consume.setTaskId(taskId);
        consume.setWorkorderId(task.getWorkorderId());
        // ... 设置其他字段

        // 4. 根据BOM创建消耗明细
        for (MdProductBom bom : bomList) {
            WmItemConsumeLine line = new WmItemConsumeLine();
            line.setItemId(bom.getItemId());
            line.setItemCode(bom.getItemCode());
            // 消耗数量 = 单位用量 × 生产数量
            line.setQuantity(bom.getQuantity() * task.getQuantity());
            // ... 保存明细
        }
    }
}
```

### 7.3 权限配置

在菜单管理中配置以下权限:

| 权限标识 | 权限名称 | 说明 |
|---------|---------|------|
| mes:pro:protask:list | 生产任务查询 | 查看任务列表 |
| mes:pro:protask:add | 生产任务新增 | 创建新任务 |
| mes:pro:protask:edit | 生产任务修改 | 修改任务、确认、开始、完成 |
| mes:pro:protask:remove | 生产任务删除 | 删除任务 |
| mes:pro:profeedback:list | 报工记录查询 | 查看报工列表 |
| mes:pro:profeedback:add | 报工记录新增 | 创建报工记录 |
| mes:pro:profeedback:edit | 报工记录修改 | 修改报工、确认报工 |
| mes:wm:itemconsume:list | 物料消耗查询 | 查看消耗列表 |
| mes:wm:itemconsume:add | 物料消耗新增 | 创建消耗记录 |
| mes:wm:itemconsume:edit | 物料消耗修改 | 执行消耗 |

### 7.4 事务管理注意事项

1. **使用 @Transactional**:
   - 物料消耗执行: 必须使用事务,保证库存扣减和单据状态更新的一致性
   - 报工确认: 建议使用事务,同时更新任务已完成数量

2. **事务传播行为**:
   ```java
   @Transactional(propagation = Propagation.REQUIRED)
   public void executeConsume(Long recordId) {
       // 事务代码
   }
   ```

3. **异常回滚**:
   - 默认对 RuntimeException 回滚
   - 如需对 checked exception 回滚,使用 `@Transactional(rollbackFor = Exception.class)`

### 7.5 常见问题

**Q1: 删除生产任务时提示"外键约束"错误**
A: 生产任务与报工记录、消耗记录有外键关联,需要先删除子记录再删除任务

**Q2: 报工数量累加不正确**
A: 检查报工确认状态,只有 status='CONFIRMED' 的报工才应该累加到任务完成数量

**Q3: 物料消耗执行失败**
A: 检查库存是否充足,查看 `wm_transaction` 表的事务记录定位问题

**Q4: 工时计算不准确**
A: 确保上线(I)和下线(O)记录成对出现,缺少任一记录会导致工时计算错误

---

## 8. 测试建议

### 8.1 单元测试

```java
@SpringBootTest
public class ProTaskServiceTest {

    @Autowired
    private IProTaskService proTaskService;

    @Test
    public void testCreateTask() {
        ProTask task = new ProTask();
        task.setTaskCode("TASK20251127001");
        task.setWorkorderId(1L);
        task.setQuantity(100.0);
        task.setStatus("PREPARE");

        int result = proTaskService.insertProTask(task);
        Assert.assertEquals(1, result);
        Assert.assertNotNull(task.getTaskId());
    }

    @Test
    public void testTaskStatusFlow() {
        Long taskId = 1L;

        // 确认任务
        ProTask task = proTaskService.selectProTaskByTaskId(taskId);
        task.setStatus("CONFIRMED");
        proTaskService.updateProTask(task);
        Assert.assertEquals("CONFIRMED", task.getStatus());

        // 开始任务
        task.setStatus("WORKING");
        proTaskService.updateProTask(task);
        Assert.assertEquals("WORKING", task.getStatus());

        // 完成任务
        task.setStatus("FINISHED");
        proTaskService.updateProTask(task);
        Assert.assertEquals("FINISHED", task.getStatus());
    }
}
```

### 8.2 集成测试

```java
@SpringBootTest
@Transactional
public class ProductionFlowTest {

    @Autowired
    private IProTaskService proTaskService;

    @Autowired
    private IProFeedbackService proFeedbackService;

    @Autowired
    private IWmItemConsumeService wmItemConsumeService;

    @Test
    public void testCompleteProductionFlow() {
        // 1. 创建生产任务
        ProTask task = createTestTask();

        // 2. 确认并开始任务
        task.setStatus("CONFIRMED");
        proTaskService.updateProTask(task);
        task.setStatus("WORKING");
        proTaskService.updateProTask(task);

        // 3. 创建物料消耗
        WmItemConsume consume = createTestConsume(task.getTaskId());

        // 4. 创建报工记录
        ProFeedback feedback = createTestFeedback(task.getTaskId());
        feedback.setQuantityQualified(80.0);
        feedback.setQuantityUnquanlified(5.0);
        proFeedbackService.insertProFeedback(feedback);

        // 5. 完成任务
        task.setStatus("FINISHED");
        task.setQuantityProduced(80.0);
        proTaskService.updateProTask(task);

        // 验证
        ProTask result = proTaskService.selectProTaskByTaskId(task.getTaskId());
        Assert.assertEquals("FINISHED", result.getStatus());
        Assert.assertEquals(80.0, result.getQuantityProduced(), 0.01);
    }
}
```

---

## 9. 总结

Phase 5 (生产执行) 模块实现了从生产任务调度到现场报工的完整闭环,核心功能包括:

1. **生产任务管理**: 任务创建、确认、开始、完成的状态流转
2. **工单报工**: 支持合格数、不合格数、待检数的详细记录
3. **生产记录**: 工人上下线记录,支持工时统计和生产追溯
4. **物料消耗**: 与库存系统集成,自动扣减物料库存

所有模块均采用完整的 MVC 架构,支持权限控制、事务管理、日志记录,为后续的生产数据分析和绩效考核提供了数据基础。

---

## 10. 附录

### 10.1 状态码定义

```java
public class WorkConstants {
    /** 任务状态-草稿 */
    public static final String TASK_STATUS_PREPARE = "PREPARE";

    /** 任务状态-已确认 */
    public static final String TASK_STATUS_CONFIRMED = "CONFIRMED";

    /** 任务状态-进行中 */
    public static final String TASK_STATUS_WORKING = "WORKING";

    /** 任务状态-已完成 */
    public static final String TASK_STATUS_FINISHED = "FINISHED";

    /** 操作标识-上线 */
    public static final String OPERATION_FLAG_IN = "I";

    /** 操作标识-下线 */
    public static final String OPERATION_FLAG_OUT = "O";
}
```

### 10.2 数据字典

| 字典类型 | 字典标签 | 字典键值 | 说明 |
|---------|---------|---------|------|
| task_status | 草稿 | PREPARE | 任务初始状态 |
| task_status | 已确认 | CONFIRMED | 任务已确认 |
| task_status | 进行中 | WORKING | 任务进行中 |
| task_status | 已完成 | FINISHED | 任务已完成 |
| feedback_type | 工序报工 | PROCESS | 按工序报工 |
| feedback_type | 完工报工 | COMPLETE | 完工报工 |
| feedback_channel | PC端 | PC | PC端报工 |
| feedback_channel | PDA | PDA | PDA扫码报工 |
| feedback_channel | 触摸屏 | TOUCH | 工位触摸屏报工 |

### 10.3 相关表关系图

```
pro_workorder (生产工单)
    ↓ 1:N
pro_task (生产任务)
    ↓ 1:N
pro_feedback (报工记录)

pro_task (生产任务)
    ↓ 1:N
wm_item_consume (物料消耗)
    ↓ 1:N
wm_item_consume_line (消耗明细)

md_workstation (工作站)
    ↓ 1:N
pro_workrecord (生产记录)
```

---

**文档版本**: v1.0
**最后更新**: 2025-11-27
**作者**: KTG MES Development Team
