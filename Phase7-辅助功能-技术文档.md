# Phase 7: 辅助功能 - 技术文档

## 1. 概述

Phase 7 (辅助功能) 是 MES 系统的辅助管理模块,完善了系统的排班管理、条码管理和装箱管理等功能。本阶段实现了班组排班、条码赋码、产品装箱等辅助业务功能,为生产执行提供全方位支持。

### 1.1 模块功能

- **班组管理 (CalTeam)**: 管理生产班组信息,支持不同班制类型
- **排班计划 (CalPlan)**: 创建和管理排班计划,支持多种轮班方式
- **班次配置 (CalShift)**: 配置具体班次信息,包括时间段和顺序
- **条码管理 (WmBarcode)**: 统一管理各类业务条码,支持多种条码格式
- **装箱管理 (WmPackage)**: 管理产品装箱信息,支持层级结构和客户信息

### 1.2 核心业务流程

```
班组设置 → 排班计划创建 → 班次配置 → 生产任务分配
产品生产 → 条码赋码 → 产品装箱 → 出库发货
```

### 1.3 技术架构

- **后端框架**: Spring Boot 2.5.12
- **ORM框架**: MyBatis-Plus
- **数据库**: MySQL 8.0
- **权限控制**: Spring Security + @PreAuthorize
- **前端框架**: Vue.js + Element UI
- **条码生成**: ZXing / Barcode4J

---

## 2. 数据库设计

### 2.1 班组表 (cal_team)

```sql
CREATE TABLE `cal_team` (
  `team_id` bigint NOT NULL AUTO_INCREMENT COMMENT '班组ID',
  `team_code` varchar(64) NOT NULL COMMENT '班组编码',
  `team_name` varchar(255) NOT NULL COMMENT '班组名称',
  `calendar_type` varchar(64) DEFAULT NULL COMMENT '班制类型',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`team_id`)
) ENGINE=InnoDB COMMENT='班组表';
```

**字段说明**:
- `team_id`: 主键,班组唯一标识
- `team_code`: 班组编码,具有唯一性约束
- `team_name`: 班组名称
- `calendar_type`: 班制类型 (如:两班制、三班制、常日班等)

**关联表**:
- `cal_team_member`: 班组成员表,记录班组与员工的多对多关系
- `cal_plan_team`: 排班计划班组关联表

### 2.2 排班计划表 (cal_plan)

```sql
CREATE TABLE `cal_plan` (
  `plan_id` bigint NOT NULL AUTO_INCREMENT COMMENT '计划ID',
  `plan_code` varchar(64) NOT NULL COMMENT '计划编码',
  `plan_name` varchar(255) NOT NULL COMMENT '计划名称',
  `calendar_type` varchar(64) DEFAULT NULL COMMENT '班制类型',
  `start_date` datetime NOT NULL COMMENT '开始日期',
  `end_date` datetime NOT NULL COMMENT '结束日期',
  `shift_type` varchar(64) DEFAULT NULL COMMENT '轮班方式',
  `shift_method` varchar(64) DEFAULT NULL COMMENT '排班方式',
  `shift_count` int DEFAULT NULL COMMENT '班次数量',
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
) ENGINE=InnoDB COMMENT='排班计划表';
```

**字段说明**:
- `plan_id`: 主键,计划唯一标识
- `plan_code`: 计划编码,具有唯一性约束
- `start_date`, `end_date`: 计划有效期
- `shift_type`: 轮班方式 (固定班、轮班等)
- `shift_method`: 排班方式 (手动、自动等)
- `shift_count`: 班次数量 (2班制、3班制等)
- `status`: 状态 (PREPARE-草稿, CONFIRMED-已确认, FINISHED-已完成)

### 2.3 班次表 (cal_shift)

```sql
CREATE TABLE `cal_shift` (
  `shift_id` bigint NOT NULL AUTO_INCREMENT COMMENT '班次ID',
  `plan_id` bigint NOT NULL COMMENT '计划ID',
  `order_num` int NOT NULL COMMENT '顺序号',
  `shift_name` varchar(64) NOT NULL COMMENT '班次名称',
  `start_time` varchar(10) NOT NULL COMMENT '开始时间',
  `end_time` varchar(10) NOT NULL COMMENT '结束时间',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`shift_id`)
) ENGINE=InnoDB COMMENT='班次表';
```

**字段说明**:
- `shift_id`: 主键,班次唯一标识
- `plan_id`: 关联的排班计划ID
- `order_num`: 班次顺序号 (1-早班, 2-中班, 3-晚班)
- `shift_name`: 班次名称 (如:早班、中班、晚班)
- `start_time`, `end_time`: 班次时间段 (格式: HH:mm,如"08:00","16:00")

**典型配置示例**:
```
三班制:
1. 早班: 08:00-16:00
2. 中班: 16:00-00:00
3. 晚班: 00:00-08:00
```

### 2.4 条码表 (wm_barcode)

```sql
CREATE TABLE `wm_barcode` (
  `barcode_id` bigint NOT NULL AUTO_INCREMENT COMMENT '条码ID',
  `barcode_formart` varchar(64) NOT NULL COMMENT '条码格式',
  `barcode_type` varchar(64) NOT NULL COMMENT '条码类型',
  `barcode_content` varchar(255) NOT NULL COMMENT '条码内容',
  `bussiness_id` bigint NOT NULL COMMENT '业务ID',
  `bussiness_code` varchar(64) DEFAULT NULL COMMENT '业务编码',
  `bussiness_name` varchar(255) DEFAULT NULL COMMENT '业务名称',
  `barcode_url` varchar(255) DEFAULT NULL COMMENT '条码图片URL',
  `enable_flag` char(1) DEFAULT 'Y' COMMENT '是否可用',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`barcode_id`)
) ENGINE=InnoDB COMMENT='条码表';
```

**字段说明**:
- `barcode_id`: 主键,条码唯一标识
- `barcode_formart`: 条码格式 (CODE128, QR_CODE, EAN13等)
- `barcode_type`: 条码类型 (ITEM-物料, PRODUCT-产品, PACKAGE-箱码等)
- `barcode_content`: 条码内容/编码
- `bussiness_id`: 关联的业务ID (物料ID、产品ID等)
- `barcode_url`: 生成的条码图片存储路径

**条码格式类型**:
- CODE128: 工业级一维码,信息容量大
- QR_CODE: 二维码,支持大量信息
- EAN13: 商品条码
- CODE39: 工业码

### 2.5 装箱表 (wm_package)

```sql
CREATE TABLE `wm_package` (
  `package_id` bigint NOT NULL AUTO_INCREMENT COMMENT '装箱ID',
  `parent_id` bigint NOT NULL DEFAULT '0' COMMENT '父装箱ID',
  `ancestors` varchar(255) NOT NULL DEFAULT '0' COMMENT '祖级列表',
  `package_code` varchar(64) DEFAULT NULL COMMENT '装箱单号',
  `barcode_id` bigint DEFAULT NULL COMMENT '条码ID',
  `barcode_content` varchar(255) DEFAULT NULL COMMENT '条码内容',
  `barcode_url` varchar(255) DEFAULT NULL COMMENT '条码URL',
  `package_date` datetime NOT NULL COMMENT '装箱日期',
  `so_code` varchar(64) DEFAULT NULL COMMENT '销售订单号',
  `invoice_code` varchar(255) DEFAULT NULL COMMENT '发货单号',
  `client_id` bigint DEFAULT NULL COMMENT '客户ID',
  `client_code` varchar(64) DEFAULT NULL COMMENT '客户编码',
  `client_name` varchar(255) DEFAULT NULL COMMENT '客户名称',
  `client_nick` varchar(255) DEFAULT NULL COMMENT '客户简称',
  `package_length` double(12,4) DEFAULT NULL COMMENT '长度',
  `package_width` double(12,4) DEFAULT NULL COMMENT '宽度',
  `package_height` double(12,4) DEFAULT NULL COMMENT '高度',
  `size_unit` varchar(64) DEFAULT NULL COMMENT '尺寸单位',
  `net_weight` double(12,4) DEFAULT NULL COMMENT '净重',
  `cross_weight` double(12,4) DEFAULT NULL COMMENT '毛重',
  `weight_unit` varchar(64) DEFAULT NULL COMMENT '重量单位',
  `inspector` varchar(64) DEFAULT NULL COMMENT '检验员',
  `inspector_name` varchar(64) DEFAULT NULL COMMENT '检验员姓名',
  `status` varchar(64) DEFAULT 'PREPARE' COMMENT '状态',
  `enable_flag` char(1) DEFAULT 'Y' COMMENT '是否可用',
  `remark` varchar(500) DEFAULT '' COMMENT '备注',
  `attr1` varchar(64) DEFAULT NULL COMMENT '预留字段1',
  `attr2` varchar(255) DEFAULT NULL COMMENT '预留字段2',
  `attr3` int DEFAULT '0' COMMENT '预留字段3',
  `attr4` int DEFAULT '0' COMMENT '预留字段4',
  `create_by` varchar(64) DEFAULT '' COMMENT '创建者',
  `create_time` datetime DEFAULT NULL COMMENT '创建时间',
  `update_by` varchar(64) DEFAULT '' COMMENT '更新者',
  `update_time` datetime DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`package_id`)
) ENGINE=InnoDB COMMENT='装箱表';
```

**字段说明**:
- `package_id`: 主键,装箱唯一标识
- `parent_id`: 父装箱ID,支持箱中箱的层级结构
- `ancestors`: 祖级列表,格式: "0,1,2,3",便于查询整个层级
- `package_code`: 装箱单号
- `barcode_id`: 关联的箱码ID
- `package_length/width/height`: 箱子尺寸
- `net_weight/cross_weight`: 净重/毛重
- `status`: 状态 (PREPARE-草稿, CONFIRMED-已确认)

**关联表**:
- `wm_package_line`: 装箱明细表,记录箱内产品信息

---

## 3. 后端实现

### 3.1 班组管理 (CalTeam)

#### 3.1.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/cal/domain/CalTeam.java`

```java
package com.ktg.mes.cal.domain;

import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;

/**
 * 班组对象 cal_team
 *
 * @author ktg
 * @date 2025-11-27
 */
public class CalTeam extends BaseEntity
{
    private Long teamId;

    @Excel(name = "班组编码")
    private String teamCode;

    @Excel(name = "班组名称")
    private String teamName;

    @Excel(name = "班制类型")
    private String calendarType;

    // Getter and Setter methods...
}
```

#### 3.1.2 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/cal/controller/CalTeamController.java`

```java
package com.ktg.mes.cal.controller;

import java.util.List;
import com.ktg.common.constant.UserConstants;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ktg.mes.cal.domain.CalTeam;
import com.ktg.mes.cal.service.ICalTeamService;

@RestController
@RequestMapping("/mes/cal/calteam")
public class CalTeamController extends BaseController
{
    @Autowired
    private ICalTeamService calTeamService;

    @GetMapping("/list")
    public TableDataInfo list(CalTeam calTeam)
    {
        startPage();
        List<CalTeam> list = calTeamService.selectCalTeamList(calTeam);
        return getDataTable(list);
    }

    @PostMapping
    public AjaxResult add(@RequestBody CalTeam calTeam)
    {
        if(UserConstants.NOT_UNIQUE.equals(calTeamService.checkTeamCodeUnique(calTeam))){
            return AjaxResult.error("班组编码已存在");
        }
        calTeam.setCreateBy(getUsername());
        return toAjax(calTeamService.insertCalTeam(calTeam));
    }

    // 其他CRUD方法...
}
```

**API 接口说明**:

| 接口 | 方法 | 路径 | 权限 | 功能说明 |
|------|------|------|------|---------|
| 列表查询 | GET | /mes/cal/calteam/list | mes:cal:calteam:list | 分页查询班组列表 |
| 详情查询 | GET | /mes/cal/calteam/{teamId} | mes:cal:calteam:query | 根据ID查询班组详情 |
| 新增 | POST | /mes/cal/calteam | mes:cal:calteam:add | 创建新班组 |
| 修改 | PUT | /mes/cal/calteam | mes:cal:calteam:edit | 修改班组信息 |
| 删除 | DELETE | /mes/cal/calteam/{teamIds} | mes:cal:calteam:remove | 批量删除班组 |
| 导出 | POST | /mes/cal/calteam/export | mes:cal:calteam:export | 导出班组数据 |

### 3.2 排班计划 (CalPlan)

#### 3.2.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/cal/domain/CalPlan.java`

```java
package com.ktg.mes.cal.domain;

import java.util.Date;
import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;
import com.fasterxml.jackson.annotation.JsonFormat;

/**
 * 排班计划对象 cal_plan
 *
 * @author ktg
 * @date 2025-11-27
 */
public class CalPlan extends BaseEntity
{
    private Long planId;

    @Excel(name = "计划编码")
    private String planCode;

    @Excel(name = "计划名称")
    private String planName;

    @Excel(name = "班制类型")
    private String calendarType;

    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "开始日期", dateFormat = "yyyy-MM-dd")
    private Date startDate;

    @JsonFormat(pattern = "yyyy-MM-dd")
    @Excel(name = "结束日期", dateFormat = "yyyy-MM-dd")
    private Date endDate;

    @Excel(name = "轮班方式")
    private String shiftType;

    @Excel(name = "排班方式")
    private String shiftMethod;

    @Excel(name = "班次数量")
    private Integer shiftCount;

    @Excel(name = "状态")
    private String status;

    // Getter and Setter methods...
}
```

#### 3.2.2 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/cal/controller/CalPlanController.java`

```java
package com.ktg.mes.cal.controller;

import java.util.List;
import com.ktg.common.constant.UserConstants;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ktg.mes.cal.domain.CalPlan;
import com.ktg.mes.cal.service.ICalPlanService;

@RestController
@RequestMapping("/mes/cal/calplan")
public class CalPlanController extends BaseController
{
    @Autowired
    private ICalPlanService calPlanService;

    @PostMapping
    public AjaxResult add(@RequestBody CalPlan calPlan)
    {
        if(UserConstants.NOT_UNIQUE.equals(calPlanService.checkPlanCodeUnique(calPlan))){
            return AjaxResult.error("计划编码已存在");
        }
        calPlan.setCreateBy(getUsername());
        return toAjax(calPlanService.insertCalPlan(calPlan));
    }

    // 其他CRUD方法...
}
```

**业务逻辑**:
1. 计划编码唯一性校验
2. 开始日期不能晚于结束日期
3. 班次数量需与实际配置的班次数量一致
4. 状态流转: PREPARE → CONFIRMED → FINISHED

### 3.3 班次配置 (CalShift)

#### 3.3.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/cal/domain/CalShift.java`

```java
package com.ktg.mes.cal.domain;

import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;

/**
 * 班次对象 cal_shift
 *
 * @author ktg
 * @date 2025-11-27
 */
public class CalShift extends BaseEntity
{
    private Long shiftId;

    @Excel(name = "计划ID")
    private Long planId;

    @Excel(name = "顺序号")
    private Integer orderNum;

    @Excel(name = "班次名称")
    private String shiftName;

    @Excel(name = "开始时间")
    private String startTime;  // 格式: "08:00"

    @Excel(name = "结束时间")
    private String endTime;    // 格式: "16:00"

    // Getter and Setter methods...
}
```

#### 3.3.2 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/cal/controller/CalShiftController.java`

```java
package com.ktg.mes.cal.controller;

import java.util.List;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import com.ktg.mes.cal.domain.CalShift;
import com.ktg.mes.cal.service.ICalShiftService;

@RestController
@RequestMapping("/mes/cal/calshift")
public class CalShiftController extends BaseController
{
    @Autowired
    private ICalShiftService calShiftService;

    @GetMapping("/list")
    public TableDataInfo list(CalShift calShift)
    {
        startPage();
        List<CalShift> list = calShiftService.selectCalShiftList(calShift);
        return getDataTable(list);
    }

    @PostMapping
    public AjaxResult add(@RequestBody CalShift calShift)
    {
        calShift.setCreateBy(getUsername());
        return toAjax(calShiftService.insertCalShift(calShift));
    }

    // 其他CRUD方法...
}
```

**使用场景**:
1. 配置排班计划的具体班次
2. 支持跨天班次 (如晚班: 00:00-08:00)
3. 通过 order_num 控制班次顺序
4. 支持根据 plan_id 查询所有班次

### 3.4 条码管理 (WmBarcode)

#### 3.4.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/domain/WmBarcode.java`

```java
package com.ktg.mes.wm.domain;

import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;

/**
 * 条码对象 wm_barcode
 *
 * @author ktg
 * @date 2025-11-27
 */
public class WmBarcode extends BaseEntity
{
    private Long barcodeId;

    @Excel(name = "条码格式")
    private String barcodeFormart;  // CODE128, QR_CODE, EAN13

    @Excel(name = "条码类型")
    private String barcodeType;     // ITEM, PRODUCT, PACKAGE

    @Excel(name = "条码内容")
    private String barcodeContent;

    @Excel(name = "业务ID")
    private Long bussinessId;

    @Excel(name = "业务编码")
    private String bussinessCode;

    @Excel(name = "业务名称")
    private String bussinessName;

    @Excel(name = "条码URL")
    private String barcodeUrl;

    @Excel(name = "是否可用")
    private String enableFlag;

    // Getter and Setter methods...
}
```

#### 3.4.2 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmBarcodeController.java`

**核心功能**:
1. 条码生成: 根据业务信息自动生成条码
2. 条码打印: 生成可打印的条码图片
3. 条码扫描: 验证条码有效性
4. 条码追溯: 根据条码查询业务信息

**条码生成示例**:
```java
@Service
public class WmBarcodeServiceImpl implements IWmBarcodeService
{
    /**
     * 生成条码
     */
    public WmBarcode generateBarcode(String barcodeType, Long businessId, String businessCode) {
        WmBarcode barcode = new WmBarcode();
        barcode.setBarcodeType(barcodeType);
        barcode.setBussinessId(businessId);
        barcode.setBussinessCode(businessCode);

        // 生成条码内容
        String content = generateBarcodeContent(barcodeType, businessCode);
        barcode.setBarcodeContent(content);

        // 生成条码图片
        String url = generateBarcodeImage(content, "CODE128");
        barcode.setBarcodeUrl(url);
        barcode.setBarcodeFormart("CODE128");

        return barcode;
    }
}
```

### 3.5 装箱管理 (WmPackage)

#### 3.5.1 Domain 实体类

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/domain/WmPackage.java`

**关键字段**:
- `parent_id`: 父装箱ID,实现箱中箱层级结构
- `ancestors`: 祖级列表,便于查询整个装箱树
- `barcode_id`: 关联的箱码

**层级结构示例**:
```
托盘 (package_id=1, parent_id=0, ancestors="0")
  ├─ 外箱1 (package_id=2, parent_id=1, ancestors="0,1")
  │   ├─ 内箱1 (package_id=4, parent_id=2, ancestors="0,1,2")
  │   └─ 内箱2 (package_id=5, parent_id=2, ancestors="0,1,2")
  └─ 外箱2 (package_id=3, parent_id=1, ancestors="0,1")
```

#### 3.5.2 Controller 控制器

位置: `backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmPackageController.java`

**核心功能**:
1. 装箱单创建
2. 层级结构管理
3. 装箱明细管理
4. 箱码生成和打印

---

## 4. MyBatis 映射配置

### 4.1 CalTeam Mapper XML

位置: `backend/ktg-mes-master/ktg-mes/src/main/resources/mapper/cal/CalTeamMapper.xml`

```xml
<?xml version="1.0" encoding="UTF-8" ?>
<!DOCTYPE mapper
PUBLIC "-//mybatis.org//DTD Mapper 3.0//EN"
"http://mybatis.org/dtd/mybatis-3-mapper.dtd">
<mapper namespace="com.ktg.mes.cal.mapper.CalTeamMapper">

    <resultMap type="CalTeam" id="CalTeamResult">
        <result property="teamId"    column="team_id"    />
        <result property="teamCode"    column="team_code"    />
        <result property="teamName"    column="team_name"    />
        <result property="calendarType"    column="calendar_type"    />
        <!-- 其他字段... -->
    </resultMap>

    <sql id="selectCalTeamVo">
        select team_id, team_code, team_name, calendar_type, remark
        from cal_team
    </sql>

    <select id="selectCalTeamList" parameterType="CalTeam" resultMap="CalTeamResult">
        <include refid="selectCalTeamVo"/>
        <where>
            <if test="teamCode != null and teamCode != ''">
                and team_code like concat('%', #{teamCode}, '%')
            </if>
            <if test="teamName != null and teamName != ''">
                and team_name like concat('%', #{teamName}, '%')
            </if>
            <if test="calendarType != null and calendarType != ''">
                and calendar_type = #{calendarType}
            </if>
        </where>
        order by team_id desc
    </select>

    <select id="checkTeamCodeUnique" parameterType="CalTeam" resultMap="CalTeamResult">
        <include refid="selectCalTeamVo"/>
        where team_code = #{teamCode}
        <if test="teamId != null">
            and team_id != #{teamId}
        </if>
        limit 1
    </select>
</mapper>
```

### 4.2 CalPlan Mapper XML

位置: `backend/ktg-mes-master/ktg-mes/src/main/resources/mapper/cal/CalPlanMapper.xml`

**关键查询**:
```xml
<select id="selectCalPlanList" parameterType="CalPlan" resultMap="CalPlanResult">
    <include refid="selectCalPlanVo"/>
    <where>
        <if test="planCode != null and planCode != ''">
            and plan_code like concat('%', #{planCode}, '%')
        </if>
        <if test="calendarType != null and calendarType != ''">
            and calendar_type = #{calendarType}
        </if>
        <if test="params.beginStartDate != null and params.endStartDate != null">
            and start_date between #{params.beginStartDate} and #{params.endStartDate}
        </if>
        <if test="status != null and status != ''">
            and status = #{status}
        </if>
    </where>
    order by plan_id desc
</select>
```

**支持的查询条件**:
- 计划编码模糊查询
- 班制类型精确查询
- 开始日期范围查询
- 状态查询

---

## 5. 前端实现示例

### 5.1 班组列表页面

```vue
<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true">
      <el-form-item label="班组编码" prop="teamCode">
        <el-input
          v-model="queryParams.teamCode"
          placeholder="请输入班组编码"
          clearable
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="班制类型" prop="calendarType">
        <el-select v-model="queryParams.calendarType" placeholder="请选择班制类型" clearable>
          <el-option label="两班制" value="TWO_SHIFT" />
          <el-option label="三班制" value="THREE_SHIFT" />
          <el-option label="常日班" value="DAY_SHIFT" />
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
          v-hasPermi="['mes:cal:calteam:add']"
        >新增</el-button>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="teamList">
      <el-table-column label="班组编码" align="center" prop="teamCode" width="120" />
      <el-table-column label="班组名称" align="center" prop="teamName" />
      <el-table-column label="班制类型" align="center" prop="calendarType" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.cal_calendar_type" :value="scope.row.calendarType"/>
        </template>
      </el-table-column>
      <el-table-column label="备注" align="center" prop="remark" :show-overflow-tooltip="true" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:cal:calteam:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:cal:calteam:remove']"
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
import { listCalTeam, delCalTeam } from "@/api/mes/cal/calteam";

export default {
  name: "CalTeam",
  dicts: ['cal_calendar_type'],
  data() {
    return {
      loading: true,
      teamList: [],
      total: 0,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        teamCode: null,
        calendarType: null
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      listCalTeam(this.queryParams).then(response => {
        this.teamList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    handleDelete(row) {
      const teamIds = row.teamId;
      this.$confirm('是否确认删除班组编号为"' + row.teamCode + '"的数据项?', "警告", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        return delCalTeam(teamIds);
      }).then(() => {
        this.getList();
        this.msgSuccess("删除成功");
      });
    }
  }
};
</script>
```

### 5.2 排班计划编辑页面

```vue
<template>
  <div class="app-container">
    <el-form ref="form" :model="form" :rules="rules" label-width="120px">
      <el-row>
        <el-col :span="12">
          <el-form-item label="计划编码" prop="planCode">
            <el-input v-model="form.planCode" placeholder="请输入计划编码" />
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="计划名称" prop="planName">
            <el-input v-model="form.planName" placeholder="请输入计划名称" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="班制类型" prop="calendarType">
            <el-select v-model="form.calendarType" placeholder="请选择班制类型">
              <el-option label="两班制" value="TWO_SHIFT" />
              <el-option label="三班制" value="THREE_SHIFT" />
              <el-option label="常日班" value="DAY_SHIFT" />
            </el-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="班次数量" prop="shiftCount">
            <el-input-number v-model="form.shiftCount" :min="1" :max="3" />
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="开始日期" prop="startDate">
            <el-date-picker
              v-model="form.startDate"
              type="date"
              placeholder="选择开始日期"
              value-format="yyyy-MM-dd">
            </el-date-picker>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="结束日期" prop="endDate">
            <el-date-picker
              v-model="form.endDate"
              type="date"
              placeholder="选择结束日期"
              value-format="yyyy-MM-dd">
            </el-date-picker>
          </el-form-item>
        </el-col>
      </el-row>

      <!-- 班次配置 -->
      <el-divider content-position="left">班次配置</el-divider>
      <el-table :data="form.shifts" border>
        <el-table-column label="顺序" align="center" width="80">
          <template slot-scope="scope">
            <span>{{ scope.$index + 1 }}</span>
          </template>
        </el-table-column>
        <el-table-column label="班次名称" align="center">
          <template slot-scope="scope">
            <el-input v-model="scope.row.shiftName" placeholder="请输入班次名称" />
          </template>
        </el-table-column>
        <el-table-column label="开始时间" align="center">
          <template slot-scope="scope">
            <el-time-select
              v-model="scope.row.startTime"
              :picker-options="{
                start: '00:00',
                step: '00:30',
                end: '23:30'
              }"
              placeholder="选择开始时间">
            </el-time-select>
          </template>
        </el-table-column>
        <el-table-column label="结束时间" align="center">
          <template slot-scope="scope">
            <el-time-select
              v-model="scope.row.endTime"
              :picker-options="{
                start: '00:00',
                step: '00:30',
                end: '23:30'
              }"
              placeholder="选择结束时间">
            </el-time-select>
          </template>
        </el-table-column>
        <el-table-column label="操作" align="center" width="100">
          <template slot-scope="scope">
            <el-button
              size="mini"
              type="text"
              icon="el-icon-delete"
              @click="handleDeleteShift(scope.$index)">
              删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>
      <el-button type="primary" size="small" @click="handleAddShift" style="margin-top: 10px">
        添加班次
      </el-button>
    </el-form>

    <div slot="footer" class="dialog-footer">
      <el-button type="primary" @click="submitForm">确 定</el-button>
      <el-button @click="cancel">取 消</el-button>
    </div>
  </div>
</template>

<script>
import { addCalPlan, updateCalPlan } from "@/api/mes/cal/calplan";
import { addCalShift } from "@/api/mes/cal/calshift";

export default {
  name: "CalPlanEdit",
  data() {
    return {
      form: {
        planCode: null,
        planName: null,
        calendarType: null,
        startDate: null,
        endDate: null,
        shiftCount: 2,
        shifts: []
      },
      rules: {
        planCode: [
          { required: true, message: "计划编码不能为空", trigger: "blur" }
        ],
        planName: [
          { required: true, message: "计划名称不能为空", trigger: "blur" }
        ],
        startDate: [
          { required: true, message: "开始日期不能为空", trigger: "blur" }
        ],
        endDate: [
          { required: true, message: "结束日期不能为空", trigger: "blur" }
        ]
      }
    };
  },
  methods: {
    handleAddShift() {
      this.form.shifts.push({
        shiftName: "",
        startTime: "",
        endTime: "",
        orderNum: this.form.shifts.length + 1
      });
    },
    handleDeleteShift(index) {
      this.form.shifts.splice(index, 1);
      // 重新设置顺序号
      this.form.shifts.forEach((shift, idx) => {
        shift.orderNum = idx + 1;
      });
    },
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          // 1. 保存排班计划
          addCalPlan(this.form).then(response => {
            const planId = response.data;
            // 2. 保存班次
            const promises = this.form.shifts.map(shift => {
              shift.planId = planId;
              return addCalShift(shift);
            });
            Promise.all(promises).then(() => {
              this.msgSuccess("新增成功");
              this.$router.push({ path: '/cal/calplan' });
            });
          });
        }
      });
    },
    cancel() {
      this.$router.push({ path: '/cal/calplan' });
    }
  }
};
</script>
```

### 5.3 条码生成页面

```vue
<template>
  <div class="app-container">
    <el-form ref="form" :model="form" label-width="120px">
      <el-form-item label="条码类型">
        <el-select v-model="form.barcodeType" placeholder="请选择条码类型">
          <el-option label="物料条码" value="ITEM" />
          <el-option label="产品条码" value="PRODUCT" />
          <el-option label="箱码" value="PACKAGE" />
        </el-select>
      </el-form-item>
      <el-form-item label="条码格式">
        <el-select v-model="form.barcodeFormart" placeholder="请选择条码格式">
          <el-option label="CODE128" value="CODE128" />
          <el-option label="二维码" value="QR_CODE" />
          <el-option label="EAN13" value="EAN13" />
        </el-select>
      </el-form-item>
      <el-form-item label="业务编码">
        <el-input v-model="form.bussinessCode" placeholder="请输入业务编码" />
      </el-form-item>
      <el-form-item>
        <el-button type="primary" @click="generateBarcode">生成条码</el-button>
      </el-form-item>
    </el-form>

    <!-- 条码预览 -->
    <el-divider content-position="left">条码预览</el-divider>
    <div v-if="barcodeUrl" class="barcode-preview">
      <img :src="barcodeUrl" alt="条码" />
      <p>条码内容: {{ barcodeContent }}</p>
      <el-button type="success" @click="printBarcode">打印条码</el-button>
    </div>
  </div>
</template>

<script>
import { generateBarcode } from "@/api/mes/wm/barcode";

export default {
  name: "BarcodeGenerate",
  data() {
    return {
      form: {
        barcodeType: "ITEM",
        barcodeFormart: "CODE128",
        bussinessCode: ""
      },
      barcodeUrl: null,
      barcodeContent: null
    };
  },
  methods: {
    generateBarcode() {
      generateBarcode(this.form).then(response => {
        this.barcodeUrl = response.data.barcodeUrl;
        this.barcodeContent = response.data.barcodeContent;
        this.msgSuccess("条码生成成功");
      });
    },
    printBarcode() {
      // 打印条码逻辑
      window.print();
    }
  }
};
</script>

<style scoped>
.barcode-preview {
  text-align: center;
  padding: 20px;
}
.barcode-preview img {
  max-width: 400px;
  margin: 20px 0;
}
</style>
```

---

## 6. 业务流程示例

### 6.1 完整排班流程

```
1. 创建班组 (CalTeam)
   - 设置班组编码、名称
   - 选择班制类型 (两班制/三班制)
   ↓
2. 添加班组成员 (CalTeamMember)
   - 关联员工到班组
   ↓
3. 创建排班计划 (CalPlan)
   - 设置计划时间范围
   - 选择轮班方式
   - 设置班次数量
   ↓
4. 配置班次 (CalShift)
   - 早班: 08:00-16:00
   - 中班: 16:00-00:00
   - 晚班: 00:00-08:00
   ↓
5. 关联班组到计划 (CalPlanTeam)
   - 设置轮班顺序
   ↓
6. 生成排班日历 (CalTeamShift)
   - 自动生成每日班组排班表
```

### 6.2 条码生成流程

```
1. 选择条码类型
   - ITEM (物料)
   - PRODUCT (产品)
   - PACKAGE (箱码)
   ↓
2. 选择条码格式
   - CODE128 (一维码)
   - QR_CODE (二维码)
   ↓
3. 输入业务信息
   - 业务ID
   - 业务编码
   ↓
4. 生成条码内容
   - 根据规则编码
   ↓
5. 生成条码图片
   - 调用条码生成库
   - 保存图片到服务器
   ↓
6. 保存条码记录
   - 存储到 wm_barcode 表
   ↓
7. 打印条码标签
```

### 6.3 装箱流程

```
1. 创建装箱单 (WmPackage)
   - 生成装箱单号
   - 关联销售订单
   - 设置客户信息
   ↓
2. 添加装箱明细 (WmPackageL ine)
   - 选择产品
   - 输入装箱数量
   ↓
3. 生成箱码 (WmBarcode)
   - 自动生成箱码
   - 打印箱码标签
   ↓
4. 测量包装参数
   - 长宽高
   - 净重/毛重
   ↓
5. 质检确认
   - 记录检验员信息
   ↓
6. 确认装箱单
   - 状态: PREPARE → CONFIRMED
   ↓
7. 出库发货
```

---

## 7. 开发指南

### 7.1 排班日历生成算法

```java
@Service
public class CalendarGenerateService {

    /**
     * 生成排班日历
     */
    public void generateCalendar(Long planId) {
        // 1. 查询排班计划
        CalPlan plan = calPlanService.selectCalPlanByPlanId(planId);

        // 2. 查询班次配置
        CalShift param = new CalShift();
        param.setPlanId(planId);
        List<CalShift> shifts = calShiftService.selectCalShiftList(param);

        // 3. 查询关联班组
        CalPlanTeam teamParam = new CalPlanTeam();
        teamParam.setPlanId(planId);
        List<CalPlanTeam> teams = calPlanTeamService.selectCalPlanTeamList(teamParam);

        // 4. 生成日历
        LocalDate start = plan.getStartDate().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();
        LocalDate end = plan.getEndDate().toInstant().atZone(ZoneId.systemDefault()).toLocalDate();

        int teamIndex = 0;
        int shiftIndex = 0;

        for (LocalDate date = start; !date.isAfter(end); date = date.plusDays(1)) {
            for (CalShift shift : shifts) {
                CalTeamShift teamShift = new CalTeamShift();
                teamShift.setPlanId(planId);
                teamShift.setShiftId(shift.getShiftId());
                teamShift.setShiftDate(Date.from(date.atStartOfDay(ZoneId.systemDefault()).toInstant()));

                // 轮班逻辑
                CalPlanTeam currentTeam = teams.get(teamIndex % teams.size());
                teamShift.setTeamId(currentTeam.getTeamId());
                teamShift.setTeamCode(currentTeam.getTeamCode());

                calTeamShiftService.insertCalTeamShift(teamShift);

                shiftIndex++;
            }
            teamIndex++;
        }
    }
}
```

### 7.2 条码生成工具类

```java
@Component
public class BarcodeUtil {

    /**
     * 生成CODE128条码
     */
    public String generateCode128(String content, String savePath) throws Exception {
        int width = 300;
        int height = 100;

        Code128Bean bean = new Code128Bean();
        bean.setModuleWidth(0.2);
        bean.setBarHeight(15);
        bean.setFontSize(2.0);
        bean.doQuietZone(true);

        File outputFile = new File(savePath);
        OutputStream out = new FileOutputStream(outputFile);

        try {
            BitmapCanvasProvider canvas = new BitmapCanvasProvider(
                out, "image/x-png", width, height, BufferedImage.TYPE_BYTE_BINARY, false, 0);
            bean.generateBarcode(canvas, content);
            canvas.finish();
        } finally {
            out.close();
        }

        return savePath;
    }

    /**
     * 生成二维码
     */
    public String generateQRCode(String content, String savePath) throws Exception {
        int width = 300;
        int height = 300;

        Map<EncodeHintType, Object> hints = new HashMap<>();
        hints.put(EncodeHintType.CHARACTER_SET, "UTF-8");
        hints.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.H);
        hints.put(EncodeHintType.MARGIN, 1);

        BitMatrix bitMatrix = new MultiFormatWriter().encode(
            content, BarcodeFormat.QR_CODE, width, height, hints);

        Path path = FileSystems.getDefault().getPath(savePath);
        MatrixToImageWriter.writeToPath(bitMatrix, "PNG", path);

        return savePath;
    }
}
```

### 7.3 装箱层级查询

```sql
-- 查询整个装箱树
SELECT
    p1.package_id,
    p1.package_code,
    p1.parent_id,
    p1.ancestors,
    CASE
        WHEN p1.parent_id = 0 THEN 0
        WHEN LENGTH(p1.ancestors) - LENGTH(REPLACE(p1.ancestors, ',', '')) = 1 THEN 1
        WHEN LENGTH(p1.ancestors) - LENGTH(REPLACE(p1.ancestors, ',', '')) = 2 THEN 2
        ELSE 3
    END AS level
FROM wm_package p1
WHERE p1.package_id = 1
   OR FIND_IN_SET(1, p1.ancestors)
ORDER BY p1.ancestors, p1.package_id;
```

### 7.4 权限配置

| 权限标识 | 权限名称 | 说明 |
|---------|---------|------|
| mes:cal:calteam:list | 班组查询 | 查看班组列表 |
| mes:cal:calteam:add | 班组新增 | 创建新班组 |
| mes:cal:calteam:edit | 班组修改 | 修改班组信息 |
| mes:cal:calteam:remove | 班组删除 | 删除班组 |
| mes:cal:calplan:list | 排班计划查询 | 查看排班计划 |
| mes:cal:calplan:add | 排班计划新增 | 创建排班计划 |
| mes:cal:calplan:edit | 排班计划修改 | 修改排班计划 |
| mes:wm:barcode:generate | 条码生成 | 生成条码 |
| mes:wm:barcode:print | 条码打印 | 打印条码 |
| mes:wm:package:list | 装箱查询 | 查看装箱信息 |
| mes:wm:package:add | 装箱新增 | 创建装箱单 |

### 7.5 常见问题

**Q1: 排班日历生成后能否修改?**
A: 建议通过删除重新生成,避免数据不一致

**Q2: 条码重复怎么办?**
A: 在条码内容中加入时间戳或序列号确保唯一性

**Q3: 装箱层级有限制吗?**
A: 理论上无限制,但建议不超过3层,便于管理

**Q4: 跨天班次如何处理?**
A: 结束时间小于开始时间即表示跨天,如 22:00-06:00

---

## 8. 测试建议

### 8.1 单元测试

```java
@SpringBootTest
public class CalTeamServiceTest {

    @Autowired
    private ICalTeamService calTeamService;

    @Test
    public void testCreateTeam() {
        CalTeam team = new CalTeam();
        team.setTeamCode("TEAM001");
        team.setTeamName("A班组");
        team.setCalendarType("THREE_SHIFT");

        int result = calTeamService.insertCalTeam(team);
        Assert.assertEquals(1, result);
        Assert.assertNotNull(team.getTeamId());
    }

    @Test
    public void testCheckTeamCodeUnique() {
        CalTeam team = new CalTeam();
        team.setTeamCode("TEAM001");

        String result = calTeamService.checkTeamCodeUnique(team);
        Assert.assertEquals(UserConstants.NOT_UNIQUE, result);
    }
}
```

### 8.2 集成测试

```java
@SpringBootTest
@Transactional
public class CalendarGenerateTest {

    @Autowired
    private ICalPlanService calPlanService;

    @Autowired
    private ICalShiftService calShiftService;

    @Autowired
    private CalendarGenerateService calendarGenerateService;

    @Test
    public void testGenerateCalendar() {
        // 1. 创建排班计划
        CalPlan plan = new CalPlan();
        plan.setPlanCode("PLAN001");
        plan.setPlanName("2025年排班计划");
        plan.setStartDate(new Date());
        plan.setEndDate(DateUtils.addDays(new Date(), 30));
        plan.setShiftCount(3);
        calPlanService.insertCalPlan(plan);

        // 2. 创建班次
        for (int i = 1; i <= 3; i++) {
            CalShift shift = new CalShift();
            shift.setPlanId(plan.getPlanId());
            shift.setOrderNum(i);
            shift.setShiftName("班次" + i);
            shift.setStartTime(String.format("%02d:00", (i - 1) * 8));
            shift.setEndTime(String.format("%02d:00", i * 8));
            calShiftService.insertCalShift(shift);
        }

        // 3. 生成日历
        calendarGenerateService.generateCalendar(plan.getPlanId());

        // 验证
        // ... 验证逻辑
    }
}
```

---

## 9. 总结

Phase 7 (辅助功能) 模块完善了 MES 系统的排班管理、条码管理和装箱管理功能:

1. **排班管理**: 支持多班制、灵活的班次配置和自动日历生成
2. **条码管理**: 统一管理各类业务条码,支持多种格式
3. **装箱管理**: 支持层级结构,完整的装箱信息记录

所有模块均采用完整的 MVC 架构,支持权限控制、数据校验、日志记录,为生产管理提供了全方位的辅助支持。

---

## 10. 附录

### 10.1 班制类型定义

```java
public class CalConstants {
    /** 两班制 */
    public static final String CALENDAR_TYPE_TWO_SHIFT = "TWO_SHIFT";

    /** 三班制 */
    public static final String CALENDAR_TYPE_THREE_SHIFT = "THREE_SHIFT";

    /** 常日班 */
    public static final String CALENDAR_TYPE_DAY_SHIFT = "DAY_SHIFT";

    /** 固定班 */
    public static final String SHIFT_TYPE_FIXED = "FIXED";

    /** 轮班 */
    public static final String SHIFT_TYPE_ROTATION = "ROTATION";
}
```

### 10.2 数据字典

| 字典类型 | 字典标签 | 字典键值 | 说明 |
|---------|---------|---------|------|
| cal_calendar_type | 两班制 | TWO_SHIFT | 早晚两班 |
| cal_calendar_type | 三班制 | THREE_SHIFT | 早中晚三班 |
| cal_calendar_type | 常日班 | DAY_SHIFT | 正常日班 |
| barcode_format | CODE128 | CODE128 | 工业一维码 |
| barcode_format | 二维码 | QR_CODE | 二维码 |
| barcode_format | EAN13 | EAN13 | 商品条码 |
| barcode_type | 物料条码 | ITEM | 物料标识 |
| barcode_type | 产品条码 | PRODUCT | 产品标识 |
| barcode_type | 箱码 | PACKAGE | 装箱标识 |

### 10.3 相关表关系图

```
cal_team (班组)
    ↓ 1:N
cal_team_member (班组成员)

cal_plan (排班计划)
    ↓ 1:N
cal_shift (班次)

cal_plan (排班计划)
    ↓ M:N
cal_team (班组)
    ↓ through
cal_plan_team (计划班组关联)

wm_barcode (条码)
    ← 关联
wm_package (装箱)
    ↓ 1:N
wm_package_line (装箱明细)
```

---

**文档版本**: v1.0
**最后更新**: 2025-11-27
**作者**: KTG MES Development Team
