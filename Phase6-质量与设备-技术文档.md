# Phase 6: 质量与设备 - 技术文档

## 1. 概述

Phase 6 (质量与设备) 是 MES 系统的质量管理和设备管理核心模块,包含质量检验和设备维护两大业务板块。本阶段实现了从来料检验到出货检验的全流程质量管理,以及设备台账、点检保养、维修管理的完整设备管理体系。

### 1.1 模块功能

#### 质量管理 (QC - Quality Control)
- **缺陷管理 (QcDefect)**: 定义质量缺陷类型和等级
- **检测项管理 (QcIndex)**: 配置检测指标和检测工具
- **检测模板 (QcTemplate)**: 创建可复用的检测模板
- **来料检验 (QcIqc)**: Incoming Quality Control - 供应商来料检验
- **过程检验 (QcIpqc)**: In-Process Quality Control - 生产过程检验
- **出货检验 (QcOqc)**: Outgoing Quality Control - 成品出货检验

#### 设备管理 (DV - Device)
- **设备类型 (DvMachineryType)**: 设备分类管理,支持层级结构
- **设备台账 (DvMachinery)**: 设备基础信息和状态管理
- **点检主题 (DvCheckSubject/DvSubject)**: 定义点检项目内容
- **点检计划 (DvCheckPlan)**: 制定设备点检计划
- **点检记录 (DvCheckRecord)**: 记录设备点检结果
- **维修单 (DvRepair)**: 设备维修工单管理
- **保养记录 (DvMaintenRecord)**: 设备保养记录

### 1.2 核心业务流程

**质量管理流程**:
```
供应商送货 → 来料检验(IQC) → 检验合格入库
生产过程 → 过程检验(IPQC) → 不合格返工
生产完成 → 出货检验(OQC) → 检验合格出库
```

**设备管理流程**:
```
设备采购 → 设备台账登记 → 点检计划制定 → 定期点检 →
发现异常 → 维修单创建 → 维修完成 → 保养记录
```

### 1.3 技术架构

- **后端框架**: Spring Boot 2.5.12
- **ORM框架**: MyBatis-Plus
- **数据库**: MySQL 8.0
- **事务管理**: Spring Transaction + @Transactional
- **权限控制**: Spring Security + @PreAuthorize
- **前端框架**: Vue.js + Element UI
- **报表生成**: EasyExcel

---

## 2. 数据库设计

### 2.1 质量管理数据表

#### 2.1.1 缺陷表 (qc_defect)

```sql
CREATE TABLE `qc_defect` (
  `defect_id` bigint NOT NULL AUTO_INCREMENT COMMENT '缺陷ID',
  `defect_code` varchar(64) NOT NULL COMMENT '缺陷编码',
  `defect_name` varchar(500) NOT NULL COMMENT '缺陷描述',
  `index_type` varchar(64) NOT NULL COMMENT '检测项分类',
  `defect_level` varchar(64) NOT NULL COMMENT '缺陷等级',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`defect_id`)
) ENGINE=InnoDB COMMENT='质量缺陷表';
```

**字段说明**:
- `defect_code`: 缺陷编码,如 "DEF001"
- `defect_name`: 缺陷描述,如 "外观划伤"、"尺寸偏差"
- `index_type`: 检测项分类 (外观、尺寸、性能、功能等)
- `defect_level`: 缺陷等级 (CRITICAL-致命, MAJOR-严重, MINOR-轻微)

**缺陷等级定义**:
- **CRITICAL (致命缺陷)**: 影响产品基本功能,客户完全无法使用
- **MAJOR (严重缺陷)**: 影响产品部分功能,客户使用受限
- **MINOR (轻微缺陷)**: 不影响功能,仅影响外观或体验

#### 2.1.2 检测项表 (qc_index)

```sql
CREATE TABLE `qc_index` (
  `index_id` bigint NOT NULL AUTO_INCREMENT COMMENT '检测项ID',
  `index_code` varchar(64) NOT NULL COMMENT '检测项编码',
  `index_name` varchar(255) NOT NULL COMMENT '检测项名称',
  `index_type` varchar(64) NOT NULL COMMENT '检测项分类',
  `qc_tool` varchar(255) DEFAULT NULL COMMENT '检测工具',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`index_id`)
) ENGINE=InnoDB COMMENT='检测项表';
```

**字段说明**:
- `index_type`: 检测项分类 (外观检测、尺寸检测、性能检测、功能检测)
- `qc_tool`: 检测工具,如 "游标卡尺"、"千分尺"、"高度规"

**典型检测项示例**:
```
外观检测: 表面光洁度、颜色一致性、无划伤
尺寸检测: 长度±0.1mm、直径Φ10±0.05、厚度2±0.02
性能检测: 硬度HRC50-55、拉力≥500N
功能检测: 通电测试、气密性测试
```

#### 2.1.3 检测模板表 (qc_template)

```sql
CREATE TABLE `qc_template` (
  `template_id` bigint NOT NULL AUTO_INCREMENT COMMENT '模板ID',
  `template_code` varchar(64) NOT NULL COMMENT '模板编码',
  `template_name` varchar(255) NOT NULL COMMENT '模板名称',
  `qc_types` varchar(255) NOT NULL COMMENT '检验类型',
  `enable_flag` char(1) DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`template_id`)
) ENGINE=InnoDB COMMENT='检测模板表';
```

**字段说明**:
- `qc_types`: 适用的检验类型,可多选,如 "IQC,IPQC,OQC"
- `enable_flag`: 是否启用 (Y-启用, N-停用)

**关联表**:
- `qc_template_index`: 模板检测项关联表 (多对多)
- `qc_template_product`: 模板产品关联表,指定哪些产品使用此模板

#### 2.1.4 来料检验单表 (qc_iqc)

```sql
CREATE TABLE `qc_iqc` (
  `iqc_id` bigint NOT NULL AUTO_INCREMENT COMMENT '来料检验单ID',
  `iqc_code` varchar(64) NOT NULL COMMENT '来料检验单编号',
  `iqc_name` varchar(255) DEFAULT NULL COMMENT '来料检验单名称',
  `template_id` bigint DEFAULT NULL COMMENT '检测模板ID',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据ID',
  `source_doc_code` varchar(64) DEFAULT NULL COMMENT '来源单据编号',
  `source_doc_type` varchar(64) DEFAULT NULL COMMENT '来源单据类型',
  `vendor_id` bigint DEFAULT NULL COMMENT '供应商ID',
  `vendor_code` varchar(64) DEFAULT NULL COMMENT '供应商编码',
  `vendor_name` varchar(255) DEFAULT NULL COMMENT '供应商名称',
  `vendor_batch` varchar(255) DEFAULT NULL COMMENT '供应商批次号',
  `inspect_date` datetime DEFAULT NULL COMMENT '检验日期',
  `inspector` varchar(64) DEFAULT NULL COMMENT '检验员',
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
  PRIMARY KEY (`iqc_id`)
) ENGINE=InnoDB COMMENT='来料检验单表';
```

**字段说明**:
- `source_doc_id`: 来源单据ID,通常是采购入库单ID
- `source_doc_type`: 来源单据类型 "ITEM_RECPT"
- `vendor_batch`: 供应商批次号,用于追溯
- `status`: 单据状态 (PREPARE-待检, INSPECTING-检验中, FINISHED-已完成)

**关联表**:
- `qc_iqc_line`: 检验明细行,记录具体检验结果

#### 2.1.5 过程检验单表 (qc_ipqc)

```sql
CREATE TABLE `qc_ipqc` (
  `ipqc_id` bigint NOT NULL AUTO_INCREMENT COMMENT '过程检验单ID',
  `ipqc_code` varchar(64) NOT NULL COMMENT '检验单编号',
  `ipqc_name` varchar(255) DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint DEFAULT NULL COMMENT '检测模板ID',
  `workorder_id` bigint DEFAULT NULL COMMENT '生产工单ID',
  `workorder_code` varchar(64) DEFAULT NULL COMMENT '生产工单编码',
  `task_id` bigint DEFAULT NULL COMMENT '生产任务ID',
  `task_code` varchar(64) DEFAULT NULL COMMENT '生产任务编码',
  `workstation_id` bigint DEFAULT NULL COMMENT '工作站ID',
  `workstation_code` varchar(64) DEFAULT NULL COMMENT '工作站编码',
  `process_id` bigint DEFAULT NULL COMMENT '工序ID',
  `process_code` varchar(64) DEFAULT NULL COMMENT '工序编码',
  `inspect_date` datetime DEFAULT NULL COMMENT '检验日期',
  `inspector` varchar(64) DEFAULT NULL COMMENT '检验员',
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
  PRIMARY KEY (`ipqc_id`)
) ENGINE=InnoDB COMMENT='过程检验单表';
```

**字段说明**:
- `workorder_id`: 关联的生产工单
- `task_id`: 关联的生产任务
- `workstation_id`, `process_id`: 检验发生的工作站和工序

**关联表**:
- `qc_ipqc_line`: 过程检验明细行

#### 2.1.6 出货检验单表 (qc_oqc)

```sql
CREATE TABLE `qc_oqc` (
  `oqc_id` bigint NOT NULL AUTO_INCREMENT COMMENT '出货检验单ID',
  `oqc_code` varchar(64) NOT NULL COMMENT '检验单编号',
  `oqc_name` varchar(255) DEFAULT NULL COMMENT '检验单名称',
  `template_id` bigint DEFAULT NULL COMMENT '检测模板ID',
  `source_doc_id` bigint DEFAULT NULL COMMENT '来源单据ID',
  `source_doc_code` varchar(64) DEFAULT NULL COMMENT '来源单据编号',
  `source_doc_type` varchar(64) DEFAULT NULL COMMENT '来源单据类型',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) DEFAULT NULL COMMENT '客户名称',
  `inspect_date` datetime DEFAULT NULL COMMENT '检验日期',
  `inspector` varchar(64) DEFAULT NULL COMMENT '检验员',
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
  PRIMARY KEY (`oqc_id`)
) ENGINE=InnoDB COMMENT='出货检验单表';
```

**字段说明**:
- `source_doc_id`: 来源单据ID,通常是销售出库单ID
- `source_doc_type`: 来源单据类型 "PRODUCT_SALSE"
- `client_id`: 客户ID

**关联表**:
- `qc_oqc_line`: 出货检验明细行

### 2.2 设备管理数据表

#### 2.2.1 设备类型表 (dv_machinery_type)

```sql
CREATE TABLE `dv_machinery_type` (
  `machinery_type_id` bigint NOT NULL AUTO_INCREMENT COMMENT '设备类型ID',
  `machinery_type_code` varchar(64) NOT NULL COMMENT '设备类型编码',
  `machinery_type_name` varchar(255) NOT NULL COMMENT '设备类型名称',
  `parent_type_id` bigint DEFAULT '0' COMMENT '父类型ID',
  `ancestors` varchar(255) NOT NULL COMMENT '祖级列表',
  `enable_flag` char(1) NOT NULL DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`machinery_type_id`)
) ENGINE=InnoDB COMMENT='设备类型表';
```

**字段说明**:
- `parent_type_id`: 父类型ID,支持层级分类
- `ancestors`: 祖级列表,格式 "0,1,2",便于查询树形结构

**层级结构示例**:
```
生产设备 (machinery_type_id=1, parent_type_id=0, ancestors="0")
  ├─ 机床设备 (machinery_type_id=2, parent_type_id=1, ancestors="0,1")
  │   ├─ 车床 (machinery_type_id=4, parent_type_id=2, ancestors="0,1,2")
  │   └─ 铣床 (machinery_type_id=5, parent_type_id=2, ancestors="0,1,2")
  └─ 组装设备 (machinery_type_id=3, parent_type_id=1, ancestors="0,1")
```

#### 2.2.2 设备台账表 (dv_machinery)

```sql
CREATE TABLE `dv_machinery` (
  `machinery_id` bigint NOT NULL AUTO_INCREMENT COMMENT '设备ID',
  `machinery_code` varchar(64) NOT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) NOT NULL COMMENT '设备名称',
  `machinery_brand` varchar(255) DEFAULT NULL COMMENT '品牌',
  `machinery_spec` varchar(255) DEFAULT NULL COMMENT '型号规格',
  `machinery_type_id` bigint NOT NULL COMMENT '设备类型ID',
  `machinery_type_code` varchar(64) DEFAULT NULL COMMENT '设备类型编码',
  `machinery_type_name` varchar(255) DEFAULT NULL COMMENT '设备类型名称',
  `workshop_id` bigint NOT NULL COMMENT '车间ID',
  `workshop_code` varchar(64) DEFAULT NULL COMMENT '车间编码',
  `workshop_name` varchar(255) DEFAULT NULL COMMENT '车间名称',
  `status` varchar(64) NOT NULL DEFAULT 'STOP' COMMENT '设备状态',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`machinery_id`)
) ENGINE=InnoDB COMMENT='设备台账表';
```

**字段说明**:
- `machinery_brand`: 设备品牌,如 "FANUC"、"西门子"
- `machinery_spec`: 型号规格,如 "CNC-1000"
- `status`: 设备状态 (STOP-停机, WORKING-运行, MAINTAINING-维修中, BREAKDOWN-故障)

**设备状态流转**:
```
STOP (停机) → WORKING (运行) → BREAKDOWN (故障) → MAINTAINING (维修中) → STOP
```

#### 2.2.3 点检主题表 (dv_subject / dv_check_subject)

```sql
CREATE TABLE `dv_subject` (
  `subject_id` bigint NOT NULL AUTO_INCREMENT COMMENT '点检项ID',
  `subject_code` varchar(64) NOT NULL COMMENT '点检项编码',
  `subject_name` varchar(255) NOT NULL COMMENT '点检项名称',
  `subject_type` varchar(64) DEFAULT NULL COMMENT '点检类型',
  `subject_content` varchar(500) DEFAULT NULL COMMENT '点检内容',
  `subject_standard` varchar(255) DEFAULT NULL COMMENT '点检标准',
  `enable_flag` char(1) DEFAULT 'Y' COMMENT '是否启用',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`subject_id`)
) ENGINE=InnoDB COMMENT='点检主题表';
```

**字段说明**:
- `subject_type`: 点检类型 (日常点检、定期点检、专项点检)
- `subject_content`: 点检内容描述
- `subject_standard`: 点检标准,如 "温度≤60℃"、"无异响"

**典型点检项示例**:
```
日常点检:
- 设备清洁度
- 润滑油位
- 紧固件松动检查

定期点检:
- 机械精度检测
- 电气参数测试
- 安全装置检查
```

#### 2.2.4 点检计划表 (dv_check_plan)

```sql
CREATE TABLE `dv_check_plan` (
  `plan_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `plan_code` varchar(64) NOT NULL COMMENT '计划编码',
  `plan_name` varchar(255) NOT NULL COMMENT '计划名称',
  `plan_type` varchar(64) DEFAULT NULL COMMENT '计划类型',
  `start_date` datetime DEFAULT NULL COMMENT '开始日期',
  `end_date` datetime DEFAULT NULL COMMENT '结束日期',
  `cycle_type` varchar(64) DEFAULT NULL COMMENT '周期类型',
  `cycle_count` int DEFAULT NULL COMMENT '周期数',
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
  PRIMARY KEY (`plan_id`)
) ENGINE=InnoDB COMMENT='点检计划表';
```

**字段说明**:
- `plan_type`: 计划类型 (日常点检、周点检、月点检、季度点检、年度点检)
- `cycle_type`: 周期类型 (DAY-日, WEEK-周, MONTH-月, QUARTER-季度, YEAR-年)
- `cycle_count`: 周期数,如 cycle_type=DAY, cycle_count=1 表示每天执行

**关联表**:
- `dv_check_machinery`: 点检计划设备关联表
- `dv_check_subject`: 点检计划主题关联表

#### 2.2.5 点检记录表 (dv_check_record)

```sql
CREATE TABLE `dv_check_record` (
  `record_id` bigint NOT NULL AUTO_INCREMENT COMMENT '记录ID',
  `plan_id` bigint NOT NULL COMMENT '计划ID',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) DEFAULT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) DEFAULT NULL COMMENT '设备名称',
  `check_date` datetime DEFAULT NULL COMMENT '点检日期',
  `checker` varchar(64) DEFAULT NULL COMMENT '点检人',
  `checker_name` varchar(64) DEFAULT NULL COMMENT '点检人姓名',
  `check_result` varchar(64) DEFAULT NULL COMMENT '点检结果',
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
  PRIMARY KEY (`record_id`)
) ENGINE=InnoDB COMMENT='点检记录表';
```

**字段说明**:
- `check_result`: 点检结果 (OK-正常, NG-异常, NA-不适用)
- `status`: 状态 (PREPARE-待点检, FINISHED-已完成)

**关联表**:
- `dv_check_record_line`: 点检记录明细行,记录每个点检项的具体结果

#### 2.2.6 维修单表 (dv_repair)

```sql
CREATE TABLE `dv_repair` (
  `repair_id` bigint NOT NULL AUTO_INCREMENT COMMENT '维修单ID',
  `repair_code` varchar(64) NOT NULL COMMENT '维修单编号',
  `machinery_id` bigint NOT NULL COMMENT '设备ID',
  `machinery_code` varchar(64) DEFAULT NULL COMMENT '设备编码',
  `machinery_name` varchar(255) DEFAULT NULL COMMENT '设备名称',
  `fault_date` datetime DEFAULT NULL COMMENT '故障日期',
  `fault_desc` varchar(500) DEFAULT NULL COMMENT '故障描述',
  `repair_date` datetime DEFAULT NULL COMMENT '维修日期',
  `finish_date` datetime DEFAULT NULL COMMENT '完成日期',
  `repairer` varchar(64) DEFAULT NULL COMMENT '维修人',
  `repair_result` varchar(500) DEFAULT NULL COMMENT '维修结果',
  `repair_cost` decimal(12,2) DEFAULT NULL COMMENT '维修费用',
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
  PRIMARY KEY (`repair_id`)
) ENGINE=InnoDB COMMENT='维修单表';
```

**字段说明**:
- `fault_desc`: 故障描述,记录设备故障现象
- `repair_result`: 维修结果,记录维修措施和结果
- `repair_cost`: 维修费用
- `status`: 状态 (PREPARE-待维修, REPAIRING-维修中, FINISHED-已完成)

**关联表**:
- `dv_repair_line`: 维修单明细行,记录更换的备件

---

## 3. 后端实现

### 3.1 质量管理模块

#### 3.1.1 缺陷管理 (QcDefect)

**Domain 实体类**:

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/qc/domain/QcDefect.java`

```java
package com.ktg.mes.qc.domain;

import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;

/**
 * 质量缺陷对象 qc_defect
 *
 * @author ktg
 * @date 2025-11-27
 */
public class QcDefect extends BaseEntity
{
    private Long defectId;

    @Excel(name = "缺陷编码")
    private String defectCode;

    @Excel(name = "缺陷描述")
    private String defectName;

    @Excel(name = "检测项分类")
    private String indexType;

    @Excel(name = "缺陷等级")
    private String defectLevel;

    // Getter and Setter methods...
}
```

**Service 接口示例**:

```java
package com.ktg.mes.qc.service;

import java.util.List;
import com.ktg.mes.qc.domain.QcDefect;

public interface IQcDefectService
{
    public QcDefect selectQcDefectByDefectId(Long defectId);
    public List<QcDefect> selectQcDefectList(QcDefect qcDefect);
    public String checkDefectCodeUnique(QcDefect qcDefect);
    public int insertQcDefect(QcDefect qcDefect);
    public int updateQcDefect(QcDefect qcDefect);
    public int deleteQcDefectByDefectIds(Long[] defectIds);
}
```

**Controller 控制器示例**:

```java
package com.ktg.mes.qc.controller;

import java.util.List;
import com.ktg.common.constant.UserConstants;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ktg.mes.qc.domain.QcDefect;
import com.ktg.mes.qc.service.IQcDefectService;

@RestController
@RequestMapping("/mes/qc/qcdefect")
public class QcDefectController extends BaseController
{
    @Autowired
    private IQcDefectService qcDefectService;

    @GetMapping("/list")
    public TableDataInfo list(QcDefect qcDefect)
    {
        startPage();
        List<QcDefect> list = qcDefectService.selectQcDefectList(qcDefect);
        return getDataTable(list);
    }

    @PostMapping
    public AjaxResult add(@RequestBody QcDefect qcDefect)
    {
        if(UserConstants.NOT_UNIQUE.equals(qcDefectService.checkDefectCodeUnique(qcDefect))){
            return AjaxResult.error("缺陷编码已存在");
        }
        qcDefect.setCreateBy(getUsername());
        return toAjax(qcDefectService.insertQcDefect(qcDefect));
    }

    // 其他CRUD方法...
}
```

#### 3.1.2 来料检验 (QcIqc)

**核心业务逻辑**:

```java
@Service
public class QcIqcServiceImpl implements IQcIqcService
{
    @Autowired
    private IQcTemplateService templateService;

    @Autowired
    private IQcIqcLineService lineService;

    /**
     * 创建来料检验单
     */
    @Transactional
    public int insertQcIqc(QcIqc qcIqc)
    {
        // 1. 保存检验单主表
        qcIqc.setCreateTime(DateUtils.getNowDate());
        int result = qcIqcMapper.insertQcIqc(qcIqc);

        // 2. 根据模板自动生成检验明细行
        if (qcIqc.getTemplateId() != null) {
            QcTemplate template = templateService.selectQcTemplateByTemplateId(qcIqc.getTemplateId());
            List<QcTemplateIndex> indexes = templateService.getTemplateIndexes(qcIqc.getTemplateId());

            for (QcTemplateIndex index : indexes) {
                QcIqcLine line = new QcIqcLine();
                line.setIqcId(qcIqc.getIqcId());
                line.setIndexId(index.getIndexId());
                line.setIndexCode(index.getIndexCode());
                line.setIndexName(index.getIndexName());
                line.setIndexType(index.getIndexType());
                lineService.insertQcIqcLine(line);
            }
        }

        return result;
    }

    /**
     * 完成检验
     */
    @Transactional
    public AjaxResult finishInspect(Long iqcId)
    {
        QcIqc iqc = selectQcIqcByIqcId(iqcId);
        if (iqc == null) {
            return AjaxResult.error("检验单不存在");
        }

        // 检查是否所有检验项都已检验
        List<QcIqcLine> lines = lineService.selectLinesByIqcId(iqcId);
        for (QcIqcLine line : lines) {
            if (line.getCheckResult() == null || line.getCheckResult().isEmpty()) {
                return AjaxResult.error("存在未检验的项目");
            }
        }

        // 判断检验结果
        boolean allPassed = lines.stream()
            .allMatch(line -> "OK".equals(line.getCheckResult()));

        iqc.setStatus(allPassed ? "PASSED" : "FAILED");
        updateQcIqc(iqc);

        return AjaxResult.success("检验完成", allPassed ? "合格" : "不合格");
    }
}
```

### 3.2 设备管理模块

#### 3.2.1 设备台账 (DvMachinery)

**Controller 控制器**:

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/dv/controller/DvMachineryController.java`

```java
@RestController
@RequestMapping("/mes/dv/machinery")
public class DvMachineryController extends BaseController
{
    @Autowired
    private IDvMachineryService dvMachineryService;

    @PostMapping
    public AjaxResult add(@RequestBody DvMachinery dvMachinery)
    {
        // 自动填充设备类型信息
        if(dvMachinery.getMachineryTypeId() != null){
            DvMachineryType type = dvMachineryTypeService.selectByTypeId(dvMachinery.getMachineryTypeId());
            dvMachinery.setMachineryTypeCode(type.getMachineryTypeCode());
            dvMachinery.setMachineryTypeName(type.getMachineryTypeName());
        }

        // 自动填充车间信息
        if(dvMachinery.getWorkshopId() != null){
            MdWorkshop workshop = mdWorkshopService.selectByWorkshopId(dvMachinery.getWorkshopId());
            dvMachinery.setWorkshopCode(workshop.getWorkshopCode());
            dvMachinery.setWorkshopName(workshop.getWorkshopName());
        }

        dvMachinery.setCreateBy(getUsername());
        return toAjax(dvMachineryService.insertDvMachinery(dvMachinery));
    }

    /**
     * 启动设备
     */
    @PutMapping("/start/{machineryId}")
    public AjaxResult startMachinery(@PathVariable Long machineryId)
    {
        DvMachinery machinery = dvMachineryService.selectByMachineryId(machineryId);
        if (machinery == null) {
            return AjaxResult.error("设备不存在");
        }
        machinery.setStatus("WORKING");
        return toAjax(dvMachineryService.updateDvMachinery(machinery));
    }

    /**
     * 停止设备
     */
    @PutMapping("/stop/{machineryId}")
    public AjaxResult stopMachinery(@PathVariable Long machineryId)
    {
        DvMachinery machinery = dvMachineryService.selectByMachineryId(machineryId);
        if (machinery == null) {
            return AjaxResult.error("设备不存在");
        }
        machinery.setStatus("STOP");
        return toAjax(dvMachineryService.updateDvMachinery(machinery));
    }

    /**
     * 设备故障
     */
    @PutMapping("/breakdown/{machineryId}")
    public AjaxResult breakdownMachinery(@PathVariable Long machineryId)
    {
        DvMachinery machinery = dvMachineryService.selectByMachineryId(machineryId);
        if (machinery == null) {
            return AjaxResult.error("设备不存在");
        }
        machinery.setStatus("BREAKDOWN");
        return toAjax(dvMachineryService.updateDvMachinery(machinery));
    }
}
```

#### 3.2.2 点检计划生成

**计划生成逻辑**:

```java
@Service
public class DvCheckPlanServiceImpl implements IDvCheckPlanService
{
    /**
     * 生成点检记录
     */
    @Transactional
    public void generateCheckRecords(Long planId)
    {
        // 1. 查询点检计划
        DvCheckPlan plan = selectDvCheckPlanByPlanId(planId);

        // 2. 查询关联的设备列表
        List<DvCheckMachinery> machineryList = dvCheckMachineryService.getByPlanId(planId);

        // 3. 查询关联的点检主题
        List<DvCheckSubject> subjects = dvCheckSubjectService.getByPlanId(planId);

        // 4. 生成点检记录
        LocalDate start = plan.getStartDate().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        LocalDate end = plan.getEndDate().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();

        for (DvCheckMachinery machinery : machineryList) {
            LocalDate checkDate = start;
            while (!checkDate.isAfter(end)) {
                DvCheckRecord record = new DvCheckRecord();
                record.setPlanId(planId);
                record.setMachineryId(machinery.getMachineryId());
                record.setMachineryCode(machinery.getMachineryCode());
                record.setMachineryName(machinery.getMachineryName());
                record.setCheckDate(Date.from(checkDate.atStartOfDay(ZoneId.systemDefault()).toInstant()));
                record.setStatus("PREPARE");

                dvCheckRecordService.insertDvCheckRecord(record);

                // 生成点检明细
                for (DvCheckSubject subject : subjects) {
                    DvCheckRecordLine line = new DvCheckRecordLine();
                    line.setRecordId(record.getRecordId());
                    line.setSubjectId(subject.getSubjectId());
                    line.setSubjectCode(subject.getSubjectCode());
                    line.setSubjectName(subject.getSubjectName());
                    line.setSubjectStandard(subject.getSubjectStandard());
                    dvCheckRecordLineService.insertLine(line);
                }

                // 根据周期类型计算下次点检日期
                checkDate = calculateNextCheckDate(checkDate, plan.getCycleType(), plan.getCycleCount());
            }
        }
    }

    private LocalDate calculateNextCheckDate(LocalDate current, String cycleType, Integer cycleCount) {
        switch (cycleType) {
            case "DAY":
                return current.plusDays(cycleCount);
            case "WEEK":
                return current.plusWeeks(cycleCount);
            case "MONTH":
                return current.plusMonths(cycleCount);
            case "QUARTER":
                return current.plusMonths(cycleCount * 3);
            case "YEAR":
                return current.plusYears(cycleCount);
            default:
                return current.plusDays(1);
        }
    }
}
```

---

## 4. API 接口说明

### 4.1 质量管理 API

| 模块 | 接口 | 方法 | 路径 | 功能说明 |
|------|------|------|------|---------|
| 缺陷管理 | 列表查询 | GET | /mes/qc/qcdefect/list | 查询缺陷列表 |
| 缺陷管理 | 新增 | POST | /mes/qc/qcdefect | 创建新缺陷 |
| 检测项 | 列表查询 | GET | /mes/qc/qcindex/list | 查询检测项列表 |
| 检测项 | 新增 | POST | /mes/qc/qcindex | 创建新检测项 |
| 检测模板 | 列表查询 | GET | /mes/qc/qctemplate/list | 查询模板列表 |
| 检测模板 | 新增 | POST | /mes/qc/qctemplate | 创建新模板 |
| 来料检验 | 列表查询 | GET | /mes/qc/qciqc/list | 查询来料检验单列表 |
| 来料检验 | 新增 | POST | /mes/qc/qciqc | 创建来料检验单 |
| 来料检验 | 完成检验 | PUT | /mes/qc/qciqc/finish/{iqcId} | 完成检验并判定结果 |
| 过程检验 | 列表查询 | GET | /mes/qc/qcipqc/list | 查询过程检验单列表 |
| 过程检验 | 新增 | POST | /mes/qc/qcipqc | 创建过程检验单 |
| 出货检验 | 列表查询 | GET | /mes/qc/qcoqc/list | 查询出货检验单列表 |
| 出货检验 | 新增 | POST | /mes/qc/qcoqc | 创建出货检验单 |

### 4.2 设备管理 API

| 模块 | 接口 | 方法 | 路径 | 功能说明 |
|------|------|------|------|---------|
| 设备类型 | 列表查询 | GET | /mes/dv/machinerytype/list | 查询设备类型列表 |
| 设备类型 | 树形查询 | GET | /mes/dv/machinerytype/tree | 查询设备类型树 |
| 设备台账 | 列表查询 | GET | /mes/dv/machinery/list | 查询设备列表 |
| 设备台账 | 新增 | POST | /mes/dv/machinery | 创建新设备 |
| 设备台账 | 启动设备 | PUT | /mes/dv/machinery/start/{machineryId} | 启动设备 |
| 设备台账 | 停止设备 | PUT | /mes/dv/machinery/stop/{machineryId} | 停止设备 |
| 设备台账 | 设备故障 | PUT | /mes/dv/machinery/breakdown/{machineryId} | 标记设备故障 |
| 点检主题 | 列表查询 | GET | /mes/dv/subject/list | 查询点检主题列表 |
| 点检主题 | 新增 | POST | /mes/dv/subject | 创建点检主题 |
| 点检计划 | 列表查询 | GET | /mes/dv/checkplan/list | 查询点检计划列表 |
| 点检计划 | 新增 | POST | /mes/dv/checkplan | 创建点检计划 |
| 点检计划 | 生成记录 | POST | /mes/dv/checkplan/generate/{planId} | 生成点检记录 |
| 点检记录 | 列表查询 | GET | /mes/dv/checkrecord/list | 查询点检记录列表 |
| 点检记录 | 完成点检 | PUT | /mes/dv/checkrecord/finish/{recordId} | 完成点检 |
| 维修单 | 列表查询 | GET | /mes/dv/repair/list | 查询维修单列表 |
| 维修单 | 新增 | POST | /mes/dv/repair | 创建维修单 |
| 维修单 | 完成维修 | PUT | /mes/dv/repair/finish/{repairId} | 完成维修 |

---

## 5. 前端实现示例

### 5.1 来料检验页面

```vue
<template>
  <div class="app-container">
    <!-- 查询表单 -->
    <el-form :model="queryParams" ref="queryForm" :inline="true">
      <el-form-item label="检验单号" prop="iqcCode">
        <el-input v-model="queryParams.iqcCode" placeholder="请输入检验单号" clearable />
      </el-form-item>
      <el-form-item label="供应商" prop="vendorName">
        <el-input v-model="queryParams.vendorName" placeholder="请输入供应商名称" clearable />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="请选择状态" clearable>
          <el-option label="待检" value="PREPARE" />
          <el-option label="检验中" value="INSPECTING" />
          <el-option label="合格" value="PASSED" />
          <el-option label="不合格" value="FAILED" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <!-- 操作按钮 -->
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          icon="el-icon-plus"
          @click="handleAdd"
          v-hasPermi="['mes:qc:qciqc:add']"
        >新增</el-button>
      </el-col>
    </el-row>

    <!-- 数据表格 -->
    <el-table v-loading="loading" :data="iqcList">
      <el-table-column label="检验单号" align="center" prop="iqcCode" width="150" />
      <el-table-column label="供应商" align="center" prop="vendorName" :show-overflow-tooltip="true" />
      <el-table-column label="批次号" align="center" prop="vendorBatch" width="120" />
      <el-table-column label="检验日期" align="center" prop="inspectDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.inspectDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="检验员" align="center" prop="inspector" width="100" />
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.qc_status" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleInspect(scope.row)"
            v-if="scope.row.status === 'PREPARE'"
            v-hasPermi="['mes:qc:qciqc:edit']"
          >检验</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleView(scope.row)"
          >查看</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 检验对话框 -->
    <el-dialog title="来料检验" :visible.sync="inspectOpen" width="1000px" append-to-body>
      <el-form ref="inspectForm" :model="form" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="检验单号">
              <span>{{ form.iqcCode }}</span>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="供应商">
              <span>{{ form.vendorName }}</span>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 检验明细 -->
        <el-divider content-position="left">检验明细</el-divider>
        <el-table :data="form.lineList" border>
          <el-table-column label="检测项编码" align="center" prop="indexCode" width="120" />
          <el-table-column label="检测项名称" align="center" prop="indexName" />
          <el-table-column label="检测类型" align="center" prop="indexType" width="100">
            <template slot-scope="scope">
              <dict-tag :options="dict.type.qc_index_type" :value="scope.row.indexType"/>
            </template>
          </el-table-column>
          <el-table-column label="检测结果" align="center" width="120">
            <template slot-scope="scope">
              <el-select v-model="scope.row.checkResult" placeholder="选择结果">
                <el-option label="合格(OK)" value="OK" />
                <el-option label="不合格(NG)" value="NG" />
                <el-option label="不适用(NA)" value="NA" />
              </el-select>
            </template>
          </el-table-column>
          <el-table-column label="实测值" align="center" width="120">
            <template slot-scope="scope">
              <el-input v-model="scope.row.checkValue" placeholder="请输入实测值" />
            </template>
          </el-table-column>
          <el-table-column label="备注" align="center" width="150">
            <template slot-scope="scope">
              <el-input v-model="scope.row.remark" placeholder="请输入备注" />
            </template>
          </el-table-column>
        </el-table>
      </el-form>

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitInspect">完成检验</el-button>
        <el-button @click="inspectOpen = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listQcIqc, finishInspect, getQcIqc } from "@/api/mes/qc/qciqc";

export default {
  name: "QcIqc",
  dicts: ['qc_status', 'qc_index_type'],
  data() {
    return {
      loading: true,
      inspectOpen: false,
      iqcList: [],
      form: {
        lineList: []
      },
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        iqcCode: null,
        vendorName: null,
        status: null
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      listQcIqc(this.queryParams).then(response => {
        this.iqcList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    handleInspect(row) {
      getQcIqc(row.iqcId).then(response => {
        this.form = response.data;
        this.inspectOpen = true;
      });
    },
    submitInspect() {
      // 保存检验明细
      this.$refs["inspectForm"].validate(valid => {
        if (valid) {
          updateQcIqcLines(this.form.lineList).then(() => {
            // 完成检验
            finishInspect(this.form.iqcId).then(response => {
              this.msgSuccess(response.msg);
              this.inspectOpen = false;
              this.getList();
            });
          });
        }
      });
    }
  }
};
</script>
```

### 5.2 设备点检页面

```vue
<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true">
      <el-form-item label="设备编码" prop="machineryCode">
        <el-input v-model="queryParams.machineryCode" placeholder="请输入设备编码" clearable />
      </el-form-item>
      <el-form-item label="点检日期" prop="checkDate">
        <el-date-picker
          v-model="queryParams.checkDate"
          type="date"
          placeholder="选择点检日期"
          value-format="yyyy-MM-dd">
        </el-date-picker>
      </el-form-item>
      <el-form-item label="点检结果" prop="checkResult">
        <el-select v-model="queryParams.checkResult" placeholder="请选择点检结果" clearable>
          <el-option label="正常" value="OK" />
          <el-option label="异常" value="NG" />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="recordList">
      <el-table-column label="计划编码" align="center" prop="planCode" width="120" />
      <el-table-column label="设备编码" align="center" prop="machineryCode" width="120" />
      <el-table-column label="设备名称" align="center" prop="machineryName" :show-overflow-tooltip="true" />
      <el-table-column label="点检日期" align="center" prop="checkDate" width="180">
        <template slot-scope="scope">
          <span>{{ parseTime(scope.row.checkDate, '{y}-{m}-{d}') }}</span>
        </template>
      </el-table-column>
      <el-table-column label="点检人" align="center" prop="checkerName" width="100" />
      <el-table-column label="点检结果" align="center" prop="checkResult" width="100">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.checkResult === 'OK'" type="success">正常</el-tag>
          <el-tag v-else-if="scope.row.checkResult === 'NG'" type="danger">异常</el-tag>
          <el-tag v-else type="info">待点检</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.dv_check_status" :value="scope.row.status"/>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleCheck(scope.row)"
            v-if="scope.row.status === 'PREPARE'"
            v-hasPermi="['mes:dv:checkrecord:edit']"
          >点检</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-view"
            @click="handleView(scope.row)"
          >查看</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 点检对话框 -->
    <el-dialog title="设备点检" :visible.sync="checkOpen" width="1000px" append-to-body>
      <el-form ref="checkForm" :model="form" label-width="120px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="设备编码">
              <span>{{ form.machineryCode }}</span>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="设备名称">
              <span>{{ form.machineryName }}</span>
            </el-form-item>
          </el-col>
        </el-row>

        <!-- 点检明细 -->
        <el-divider content-position="left">点检明细</el-divider>
        <el-table :data="form.lineList" border>
          <el-table-column label="点检项编码" align="center" prop="subjectCode" width="120" />
          <el-table-column label="点检项名称" align="center" prop="subjectName" />
          <el-table-column label="点检标准" align="center" prop="subjectStandard" :show-overflow-tooltip="true" />
          <el-table-column label="点检结果" align="center" width="120">
            <template slot-scope="scope">
              <el-select v-model="scope.row.checkResult" placeholder="选择结果">
                <el-option label="正常(OK)" value="OK" />
                <el-option label="异常(NG)" value="NG" />
                <el-option label="不适用(NA)" value="NA" />
              </el-select>
            </template>
          </el-table-column>
          <el-table-column label="实测值" align="center" width="120">
            <template slot-scope="scope">
              <el-input v-model="scope.row.checkValue" placeholder="请输入实测值" />
            </template>
          </el-table-column>
          <el-table-column label="备注" align="center" width="150">
            <template slot-scope="scope">
              <el-input v-model="scope.row.remark" placeholder="请输入备注" />
            </template>
          </el-table-column>
        </el-table>
      </el-form>

      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitCheck">完成点检</el-button>
        <el-button @click="checkOpen = false">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listCheckRecord, finishCheck, getCheckRecord } from "@/api/mes/dv/checkrecord";

export default {
  name: "DvCheckRecord",
  dicts: ['dv_check_status'],
  data() {
    return {
      loading: true,
      checkOpen: false,
      recordList: [],
      form: {
        lineList: []
      },
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        machineryCode: null,
        checkDate: null,
        checkResult: null
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      listCheckRecord(this.queryParams).then(response => {
        this.recordList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    handleCheck(row) {
      getCheckRecord(row.recordId).then(response => {
        this.form = response.data;
        this.checkOpen = true;
      });
    },
    submitCheck() {
      // 判断点检结果
      const hasNG = this.form.lineList.some(line => line.checkResult === 'NG');
      this.form.checkResult = hasNG ? 'NG' : 'OK';

      // 完成点检
      finishCheck(this.form).then(response => {
        if (hasNG) {
          this.$confirm('发现异常项,是否创建维修单?', '提示', {
            confirmButtonText: '创建',
            cancelButtonText: '稍后处理',
            type: 'warning'
          }).then(() => {
            this.$router.push({
              path: '/dv/repair/add',
              query: { machineryId: this.form.machineryId }
            });
          }).catch(() => {
            this.checkOpen = false;
            this.getList();
          });
        } else {
          this.msgSuccess("点检完成");
          this.checkOpen = false;
          this.getList();
        }
      });
    }
  }
};
</script>
```

---

## 6. 业务流程示例

### 6.1 完整质量检验流程

```
1. 供应商送货
   ↓
2. 创建来料检验单 (QcIqc)
   - 选择检测模板
   - 自动生成检验项
   ↓
3. 检验员执行检验
   - 逐项检测
   - 记录实测值
   - 判定OK/NG
   ↓
4. 完成检验
   - 系统自动判定检验结果
   - 合格 → 允许入库
   - 不合格 → 退货或让步接收
   ↓
5. 生产过程检验 (QcIpqc)
   - 关联生产工单
   - 按工序检验
   ↓
6. 出货检验 (QcOqc)
   - 关联销售订单
   - 最终检验
   - 合格 → 允许出库
```

### 6.2 设备点检与维修流程

```
1. 制定点检计划
   - 选择设备
   - 配置点检项
   - 设置点检周期
   ↓
2. 生成点检记录
   - 系统自动按周期生成
   ↓
3. 执行点检
   - 点检员按计划点检
   - 记录点检结果
   ↓
4. 发现异常
   - 点检结果=NG
   ↓
5. 创建维修单
   - 记录故障描述
   - 分配维修人员
   ↓
6. 执行维修
   - 更换备件
   - 记录维修过程
   ↓
7. 完成维修
   - 设备状态恢复
   - 记录维修费用
```

---

## 7. 开发指南

### 7.1 质量判定规则

```java
@Service
public class QcJudgeService {

    /**
     * 判定检验结果
     */
    public String judgeInspectResult(List<QcLine> lines) {
        boolean hasCritical = false;
        int majorCount = 0;
        int minorCount = 0;

        for (QcLine line : lines) {
            if ("NG".equals(line.getCheckResult())) {
                // 查询缺陷等级
                QcDefect defect = qcDefectService.selectByDefectId(line.getDefectId());
                switch (defect.getDefectLevel()) {
                    case "CRITICAL":
                        hasCritical = true;
                        break;
                    case "MAJOR":
                        majorCount++;
                        break;
                    case "MINOR":
                        minorCount++;
                        break;
                }
            }
        }

        // 判定规则:
        // 1. 有致命缺陷 → 不合格
        // 2. 严重缺陷>2个 → 不合格
        // 3. 轻微缺陷>5个 → 不合格
        // 4. 其他 → 合格

        if (hasCritical) {
            return "FAILED";
        }
        if (majorCount > 2) {
            return "FAILED";
        }
        if (minorCount > 5) {
            return "FAILED";
        }

        return "PASSED";
    }
}
```

### 7.2 设备状态管理

```java
@Service
public class DvMachineryService {

    /**
     * 更新设备状态
     */
    public void updateMachineryStatus(Long machineryId, String status) {
        DvMachinery machinery = selectByMachineryId(machineryId);

        // 状态流转校验
        if (!isValidStatusTransition(machinery.getStatus(), status)) {
            throw new BusinessException("设备状态流转不合法");
        }

        machinery.setStatus(status);
        updateDvMachinery(machinery);

        // 记录状态变更日志
        logStatusChange(machineryId, machinery.getStatus(), status);
    }

    private boolean isValidStatusTransition(String from, String to) {
        // 定义允许的状态流转
        Map<String, List<String>> transitions = new HashMap<>();
        transitions.put("STOP", Arrays.asList("WORKING"));
        transitions.put("WORKING", Arrays.asList("STOP", "BREAKDOWN"));
        transitions.put("BREAKDOWN", Arrays.asList("MAINTAINING"));
        transitions.put("MAINTAINING", Arrays.asList("STOP"));

        return transitions.getOrDefault(from, Collections.emptyList()).contains(to);
    }
}
```

### 7.3 权限配置

| 权限标识 | 权限名称 | 说明 |
|---------|---------|------|
| mes:qc:qcdefect:list | 缺陷查询 | 查看缺陷列表 |
| mes:qc:qcdefect:add | 缺陷新增 | 创建新缺陷 |
| mes:qc:qciqc:list | 来料检验查询 | 查看来料检验单 |
| mes:qc:qciqc:add | 来料检验新增 | 创建来料检验单 |
| mes:qc:qciqc:inspect | 来料检验执行 | 执行来料检验 |
| mes:dv:machinery:list | 设备查询 | 查看设备台账 |
| mes:dv:machinery:add | 设备新增 | 创建新设备 |
| mes:dv:machinery:control | 设备控制 | 启动/停止/故障设备 |
| mes:dv:checkrecord:list | 点检记录查询 | 查看点检记录 |
| mes:dv:checkrecord:check | 点检执行 | 执行设备点检 |
| mes:dv:repair:list | 维修单查询 | 查看维修单 |
| mes:dv:repair:add | 维修单新增 | 创建维修单 |

### 7.4 常见问题

**Q1: 检验模板如何复用?**
A: 通过 qc_template_product 表关联产品,同一产品自动使用对应模板

**Q2: 点检异常如何处理?**
A: 点检发现NG项时,系统提示创建维修单,记录故障并跟踪维修

**Q3: 设备状态能否手动修改?**
A: 可以,但需要严格的权限控制,建议通过API接口修改并记录日志

**Q4: 检验数据如何统计分析?**
A: 通过查询检验明细表,按时间、供应商、产品等维度统计合格率

---

## 8. 测试建议

### 8.1 单元测试

```java
@SpringBootTest
public class QcIqcServiceTest {

    @Autowired
    private IQcIqcService qcIqcService;

    @Test
    public void testCreateIqc() {
        QcIqc iqc = new QcIqc();
        iqc.setIqcCode("IQC20251127001");
        iqc.setVendorId(1L);
        iqc.setTemplateId(1L);

        int result = qcIqcService.insertQcIqc(iqc);
        Assert.assertEquals(1, result);
        Assert.assertNotNull(iqc.getIqcId());
    }

    @Test
    public void testFinishInspect() {
        // 创建检验单
        Long iqcId = 1L;

        // 更新检验明细
        // ... 设置检验结果

        // 完成检验
        AjaxResult result = qcIqcService.finishInspect(iqcId);
        Assert.assertTrue(result.isSuccess());
    }
}
```

### 8.2 集成测试

```java
@SpringBootTest
@Transactional
public class DeviceCheckFlowTest {

    @Autowired
    private IDvCheckPlanService planService;

    @Autowired
    private IDvCheckRecordService recordService;

    @Test
    public void testCompleteCheckFlow() {
        // 1. 创建点检计划
        DvCheckPlan plan = new DvCheckPlan();
        plan.setPlanCode("PLAN001");
        plan.setPlanName("日常点检计划");
        plan.setCycleType("DAY");
        plan.setCycleCount(1);
        planService.insertDvCheckPlan(plan);

        // 2. 生成点检记录
        planService.generateCheckRecords(plan.getPlanId());

        // 3. 查询生成的记录
        DvCheckRecord param = new DvCheckRecord();
        param.setPlanId(plan.getPlanId());
        List<DvCheckRecord> records = recordService.selectList(param);
        Assert.assertTrue(records.size() > 0);

        // 4. 执行点检
        DvCheckRecord record = records.get(0);
        record.setCheckResult("OK");
        record.setStatus("FINISHED");
        recordService.updateDvCheckRecord(record);

        // 验证
        DvCheckRecord result = recordService.selectByRecordId(record.getRecordId());
        Assert.assertEquals("FINISHED", result.getStatus());
    }
}
```

---

## 9. 总结

Phase 6 (质量与设备) 模块实现了完整的质量管理和设备管理体系:

**质量管理**:
1. 覆盖来料、过程、出货全流程检验
2. 支持检测模板复用
3. 自动判定检验结果
4. 缺陷等级分类管理

**设备管理**:
1. 设备台账层级管理
2. 点检计划自动生成
3. 点检异常自动转维修
4. 设备状态严格管控

所有模块均采用完整的 MVC 架构,支持权限控制、事务管理、日志记录,为生产质量和设备安全提供了可靠保障。

---

## 10. 附录

### 10.1 质量等级定义

```java
public class QcConstants {
    /** 致命缺陷 */
    public static final String DEFECT_LEVEL_CRITICAL = "CRITICAL";

    /** 严重缺陷 */
    public static final String DEFECT_LEVEL_MAJOR = "MAJOR";

    /** 轻微缺陷 */
    public static final String DEFECT_LEVEL_MINOR = "MINOR";

    /** 检验合格 */
    public static final String INSPECT_RESULT_PASSED = "PASSED";

    /** 检验不合格 */
    public static final String INSPECT_RESULT_FAILED = "FAILED";
}
```

### 10.2 设备状态定义

```java
public class DvConstants {
    /** 停机 */
    public static final String MACHINERY_STATUS_STOP = "STOP";

    /** 运行中 */
    public static final String MACHINERY_STATUS_WORKING = "WORKING";

    /** 故障 */
    public static final String MACHINERY_STATUS_BREAKDOWN = "BREAKDOWN";

    /** 维修中 */
    public static final String MACHINERY_STATUS_MAINTAINING = "MAINTAINING";
}
```

### 10.3 数据字典

| 字典类型 | 字典标签 | 字典键值 | 说明 |
|---------|---------|---------|------|
| qc_defect_level | 致命缺陷 | CRITICAL | 影响基本功能 |
| qc_defect_level | 严重缺陷 | MAJOR | 影响部分功能 |
| qc_defect_level | 轻微缺陷 | MINOR | 不影响功能 |
| qc_status | 待检 | PREPARE | 待检验 |
| qc_status | 合格 | PASSED | 检验合格 |
| qc_status | 不合格 | FAILED | 检验不合格 |
| dv_machinery_status | 停机 | STOP | 设备停机 |
| dv_machinery_status | 运行 | WORKING | 设备运行中 |
| dv_machinery_status | 故障 | BREAKDOWN | 设备故障 |
| dv_check_result | 正常 | OK | 点检正常 |
| dv_check_result | 异常 | NG | 点检异常 |

---

**文档版本**: v1.0
**最后更新**: 2025-11-27
**作者**: KTG MES Development Team
