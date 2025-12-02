# Phase 4: 业务流程核心 - 技术文档

## 文档概述

**版本**: 1.0
**日期**: 2025-11-27
**作者**: Claude
**项目**: MES 制造执行系统

本文档详细记录了 Phase 4（业务流程核心）的技术实现，包括生产流程配置和仓储业务流程两大部分。

---

## 第一部分：生产流程配置

### 1.1 工序设置（ProProcess）

#### 1.1.1 功能概述
工序是生产过程中的基本单元，定义了产品加工的各个步骤。工序设置模块提供工序的增删改查、启用禁用等功能。

#### 1.1.2 数据库表结构

**表名**: `pro_process`

| 字段名 | 类型 | 说明 | 约束 |
|--------|------|------|------|
| process_id | bigint | 工序ID | 主键，自增 |
| process_code | varchar(64) | 工序编码 | 非空，唯一 |
| process_name | varchar(255) | 工序名称 | 非空 |
| attention | varchar(1000) | 工序说明 | 可空 |
| enable_flag | char(1) | 是否启用 | 默认'Y' |
| remark | varchar(500) | 备注 | 可空 |
| attr1-attr4 | varchar/int | 预留字段 | 可空 |
| create_by | varchar(64) | 创建人 | 可空 |
| create_time | datetime | 创建时间 | 可空 |
| update_by | varchar(64) | 更新人 | 可空 |
| update_time | datetime | 更新时间 | 可空 |

#### 1.1.3 后端代码实现

**Domain 层**: `ProProcess.java`

```java
package com.ktg.mes.pro.domain;

import com.ktg.common.annotation.Excel;
import com.ktg.common.core.domain.BaseEntity;

public class ProProcess extends BaseEntity {
    private Long processId;

    @Excel(name = "工序编码")
    private String processCode;

    @Excel(name = "工序名称")
    private String processName;

    @Excel(name = "工序说明")
    private String attention;

    @Excel(name = "是否启用")
    private String enableFlag;

    // getter/setter 省略
}
```

**Mapper 接口**: `ProProcessMapper.java`

```java
package com.ktg.mes.pro.mapper;

import java.util.List;
import com.ktg.mes.pro.domain.ProProcess;

public interface ProProcessMapper {
    ProProcess selectProProcessByProcessId(Long processId);
    List<ProProcess> selectProProcessList(ProProcess proProcess);
    int insertProProcess(ProProcess proProcess);
    int updateProProcess(ProProcess proProcess);
    int deleteProProcessByProcessId(Long processId);
    int deleteProProcessByProcessIds(Long[] processIds);
    ProProcess checkProcessCodeUnique(ProProcess proProcess);
}
```

**Mapper XML**: [ProProcessMapper.xml](backend/ktg-mes-master/ktg-mes/src/main/resources/mapper/pro/ProProcessMapper.xml)

核心 SQL 包括：
- `selectProProcessList`: 支持工序编码、名称模糊查询，启用状态过滤
- `checkProcessCodeUnique`: 检查工序编码唯一性，用于新增和编辑时验证

**Service 层**: `IProProcessService.java` 和 `ProProcessServiceImpl.java`

Service 层提供业务逻辑，主要包括：
- 工序编码唯一性校验
- CRUD 基本操作
- 返回标准化结果（UserConstants.UNIQUE / NOT_UNIQUE）

**Controller 层**: [ProProcessController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/controller/ProProcessController.java)

```java
@RestController
@RequestMapping("/mes/pro/process")
public class ProProcessController extends BaseController {

    @Autowired
    private IProProcessService proProcessService;

    // 查询列表
    @GetMapping("/list")
    @PreAuthorize("@ss.hasPermi('mes:pro:process:list')")
    public TableDataInfo list(ProProcess proProcess) {
        startPage();
        List<ProProcess> list = proProcessService.selectProProcessList(proProcess);
        return getDataTable(list);
    }

    // 新增工序
    @PostMapping
    @PreAuthorize("@ss.hasPermi('mes:pro:process:add')")
    @Log(title = "工序设置", businessType = BusinessType.INSERT)
    public AjaxResult add(@RequestBody ProProcess proProcess) {
        if (UserConstants.NOT_UNIQUE.equals(proProcessService.checkProcessCodeUnique(proProcess))) {
            return AjaxResult.error("新增工序失败，工序编码已存在");
        }
        proProcess.setCreateBy(getUsername());
        return toAjax(proProcessService.insertProProcess(proProcess));
    }

    // 其他方法：edit, remove, export, getInfo
}
```

#### 1.1.4 API 接口说明

**基础路径**: `/mes/pro/process`

| 接口 | 方法 | 权限 | 说明 |
|------|------|------|------|
| /list | GET | mes:pro:process:list | 查询工序列表（分页） |
| /{processId} | GET | mes:pro:process:query | 获取工序详情 |
| / | POST | mes:pro:process:add | 新增工序 |
| / | PUT | mes:pro:process:edit | 修改工序 |
| /{processIds} | DELETE | mes:pro:process:remove | 删除工序 |
| /export | POST | mes:pro:process:export | 导出工序数据 |

**请求示例**:

```bash
# 查询工序列表
GET /mes/pro/process/list?processCode=CNC&pageNum=1&pageSize=10

# 新增工序
POST /mes/pro/process
Content-Type: application/json

{
  "processCode": "CNC001",
  "processName": "CNC加工",
  "attention": "需要精密加工",
  "enableFlag": "Y"
}
```

**响应示例**:

```json
{
  "code": 200,
  "msg": "操作成功",
  "data": {
    "processId": 1,
    "processCode": "CNC001",
    "processName": "CNC加工",
    "attention": "需要精密加工",
    "enableFlag": "Y",
    "createTime": "2025-11-27 10:00:00"
  }
}
```

---

### 1.2 工艺路线（ProRoute）

#### 1.2.1 功能概述
工艺路线定义了产品的完整加工流程，是多个工序的有序组合。工艺路线可以关联多个工序，形成工序流转关系。

#### 1.2.2 数据库表结构

**主表**: `pro_route`

| 字段名 | 类型 | 说明 | 约束 |
|--------|------|------|------|
| route_id | bigint | 工艺路线ID | 主键，自增 |
| route_code | varchar(64) | 工艺路线编码 | 非空，唯一 |
| route_name | varchar(255) | 工艺路线名称 | 非空 |
| route_desc | varchar(500) | 工艺路线说明 | 可空 |
| enable_flag | char(1) | 是否启用 | 默认'Y' |
| remark | varchar(500) | 备注 | 可空 |
| attr1-attr4 | varchar/int | 预留字段 | 可空 |
| create_by | varchar(64) | 创建人 | 可空 |
| create_time | datetime | 创建时间 | 可空 |
| update_by | varchar(64) | 更新人 | 可空 |
| update_time | datetime | 更新时间 | 可空 |

**关联表**: `pro_route_process` - 工艺路线工序关联表

| 字段名 | 类型 | 说明 |
|--------|------|------|
| record_id | bigint | 记录ID（主键） |
| route_id | bigint | 工艺路线ID |
| process_id | bigint | 工序ID |
| process_code | varchar(64) | 工序编码 |
| process_name | varchar(255) | 工序名称 |
| order_num | int | 工序顺序号 |
| next_process_id | bigint | 下一工序ID |
| link_type | varchar(64) | 连接类型（SS/SF/FS/FF） |
| default_pre_time | int | 默认准备时间 |
| default_suf_time | int | 默认后续时间 |
| color_code | char(7) | 颜色代码 |
| key_flag | varchar(64) | 关键工序标志 |
| is_check | char(1) | 是否需要检验 |

**关联表**: `pro_route_product` - 工艺路线产品关联表

| 字段名 | 类型 | 说明 |
|--------|------|------|
| record_id | bigint | 记录ID（主键） |
| route_id | bigint | 工艺路线ID |
| item_id | bigint | 产品物料ID |
| item_code | varchar(64) | 产品物料编码 |
| item_name | varchar(255) | 产品物料名称 |
| specification | varchar(500) | 规格型号 |
| unit_of_measure | varchar(64) | 单位 |
| quantity | int | 数量 |
| production_time | double(12,2) | 生产时间 |
| time_unit_type | varchar(64) | 时间单位类型 |

#### 1.2.3 后端代码实现

**Domain 层**: `ProRoute.java`

与 ProProcess 类似，包含基本的实体属性和注解。

**Mapper 接口**: `ProRouteMapper.java`

```java
public interface ProRouteMapper {
    ProRoute selectProRouteByRouteId(Long routeId);
    List<ProRoute> selectProRouteList(ProRoute proRoute);
    int insertProRoute(ProRoute proRoute);
    int updateProRoute(ProRoute proRoute);
    int deleteProRouteByRouteId(Long routeId);
    int deleteProRouteByRouteIds(Long[] routeIds);
    ProRoute checkRouteCodeUnique(ProRoute proRoute);
}
```

**Controller 层**: [ProRouteController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/controller/ProRouteController.java)

```java
@RestController
@RequestMapping("/mes/pro/proroute")
public class ProRouteController extends BaseController {

    @Autowired
    private IProRouteService proRouteService;

    // CRUD 操作与 ProProcess 类似
    // 提供 list, add, edit, remove, export, getInfo 等接口
}
```

#### 1.2.4 工艺路线设计说明

**工序流转类型**:
- **SS (Start-to-Start)**: 前工序开始后，后工序才能开始
- **SF (Start-to-Finish)**: 前工序开始后，后工序才能结束
- **FS (Finish-to-Start)**: 前工序结束后，后工序才能开始
- **FF (Finish-to-Finish)**: 前工序结束后，后工序才能结束

**关键工序标志**:
- 关键工序会影响整个生产周期
- 在生产排程时需要特别关注
- 可以设置是否需要质量检验

#### 1.2.5 API 接口说明

**基础路径**: `/mes/pro/proroute`

| 接口 | 方法 | 权限 | 说明 |
|------|------|------|------|
| /list | GET | mes:pro:proroute:list | 查询工艺路线列表 |
| /{routeId} | GET | mes:pro:proroute:query | 获取工艺路线详情 |
| / | POST | mes:pro:proroute:add | 新增工艺路线 |
| / | PUT | mes:pro:proroute:edit | 修改工艺路线 |
| /{routeIds} | DELETE | mes:pro:proroute:remove | 删除工艺路线 |
| /export | POST | mes:pro:proroute:export | 导出工艺路线数据 |

---

### 1.3 生产工单（ProWorkorder）

#### 1.3.1 功能概述
生产工单是生产执行的核心单据，记录了生产任务的详细信息，包括生产产品、数量、工艺路线、客户信息等。

#### 1.3.2 数据库表结构

**主表**: `pro_workorder`

关键字段：
- `workorder_code`: 工单编码（唯一）
- `workorder_type`: 工单类型（自制、委外等）
- `order_source`: 来源类型（销售订单、计划等）
- `product_id/code/name`: 生产产品信息
- `quantity`: 生产数量
- `quantity_produced`: 已生产数量
- `quantity_scheduled`: 已排产数量
- `client_id/vendor_id`: 客户/供应商信息
- `request_date`: 需求日期
- `status`: 单据状态（PREPARE/CONFIRMED/FINISHED）

**关联表**: `pro_workorder_bom` - 工单BOM表

记录生产工单需要的物料清单。

#### 1.3.3 后端代码实现

**Controller**: [ProWorkorderController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/controller/ProWorkorderController.java)

已实现完整的 CRUD 功能，包括：
- 工单列表查询（支持多条件过滤）
- 工单详情查询
- 工单新增/修改/删除
- 工单数据导出

#### 1.3.4 工单状态流转

```
PREPARE（草稿）→ CONFIRMED（已确认）→ APPROVED（已审核）→ FINISHED（已完成）
```

- **PREPARE**: 可以修改、删除
- **CONFIRMED**: 已确认，可以排产
- **APPROVED**: 已审核，可以开始生产
- **FINISHED**: 生产完成，不可修改

---

## 第二部分：仓储业务流程

### 2.1 业务流程概述

仓储业务流程包括以下核心单据：

1. **采购入库单（WmItemRecpt）**: 采购物料入库
2. **供应商退货单（WmRtVendor）**: 向供应商退货
3. **生产领料单（WmIssueHeader）**: 生产领用物料（已实现）
4. **产成品入库单（WmProductRecpt）**: 生产完成品入库
5. **销售出库单（WmProductSalse）**: 销售产品出库
6. **销售退货单（WmRtSalse）**: 客户退货入库

所有单据遵循统一的设计模式：
- **单头单行结构**: Header + Line
- **状态管理**: PREPARE → FINISHED
- **库存事务**: 通过 StorageCoreService 处理
- **级联删除**: 删除单头时自动删除单行

---

### 2.2 采购入库单（WmItemRecpt）

#### 2.2.1 功能概述
采购入库单用于记录外部采购物料的入库操作，支持与采购订单、来料检验单关联。

#### 2.2.2 数据库表结构

**单头表**: `wm_item_recpt`

关键字段：
- `recpt_code`: 入库单编号（唯一）
- `iqc_id/iqc_code`: 来料检验单信息
- `po_code`: 采购订单编号
- `vendor_id/code/name`: 供应商信息
- `warehouse_id/code/name`: 仓库信息
- `location_id/code/name`: 库位信息
- `area_id/code/name`: 库区信息
- `recpt_date`: 入库日期
- `status`: 单据状态

**单行表**: `wm_item_recpt_line`

记录具体入库的物料明细。

#### 2.2.3 后端代码实现

**Controller**: [WmItemRecptController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmItemRecptController.java)

```java
@RestController
@RequestMapping("/mes/wm/itemrecpt")
public class WmItemRecptController extends BaseController {

    @Autowired
    private IWmItemRecptService wmItemRecptService;

    @Autowired
    private IWmItemRecptLineService wmItemRecptLineService;

    @Autowired
    private IStorageCoreService storageCoreService;

    // 新增入库单
    @PostMapping
    public AjaxResult add(@RequestBody WmItemRecpt wmItemRecpt) {
        // 1. 检查编号唯一性
        if(UserConstants.NOT_UNIQUE.equals(wmItemRecptService.checkRecptCodeUnique(wmItemRecpt))){
            return AjaxResult.error("入库单编号已存在");
        }

        // 2. 设置仓库、库位、库区信息
        if(StringUtils.isNotNull(wmItemRecpt.getWarehouseId())){
            WmWarehouse warehouse = wmWarehouseService.selectWmWarehouseByWarehouseId(wmItemRecpt.getWarehouseId());
            wmItemRecpt.setWarehouseCode(warehouse.getWarehouseCode());
            wmItemRecpt.setWarehouseName(warehouse.getWarehouseName());
        }
        // 设置库位、库区信息（代码省略）

        wmItemRecpt.setCreateBy(getUsername());
        return toAjax(wmItemRecptService.insertWmItemRecpt(wmItemRecpt));
    }

    // 执行入库
    @PutMapping("/{recptId}")
    @Transactional
    public AjaxResult execute(@PathVariable Long recptId){
        // 1. 查询单头
        WmItemRecpt header = wmItemRecptService.selectWmItemRecptByRecptId(recptId);

        // 2. 查询单行
        WmItemRecptLine param = new WmItemRecptLine();
        param.setRecptId(recptId);
        List<WmItemRecptLine> lines = wmItemRecptLineService.selectWmItemRecptLineList(param);

        if(CollUtil.isEmpty(lines)){
            return AjaxResult.error("请指定入库的物资");
        }

        // 3. 构建事务Bean
        List<ItemRecptTxBean> beans = wmItemRecptService.getTxBeans(recptId);

        // 4. 调用库存核心处理入库
        storageCoreService.processItemRecpt(beans);

        // 5. 更新单据状态
        header.setStatus(UserConstants.ORDER_STATUS_FINISHED);
        wmItemRecptService.updateWmItemRecpt(header);

        return AjaxResult.success();
    }
}
```

#### 2.2.4 业务流程说明

**入库流程**:
1. 创建入库单头（状态：PREPARE）
2. 添加入库单行（指定物料、数量、批次等）
3. 执行入库操作
   - 校验数据完整性
   - 调用库存核心服务
   - 更新现有库存（onhand_quantity +）
   - 记录库存事务
   - 更新单据状态为 FINISHED

**删除限制**:
- 只能删除 PREPARE 状态的单据
- 删除单头时级联删除单行

#### 2.2.5 API 接口说明

**基础路径**: `/mes/wm/itemrecpt`

| 接口 | 方法 | 权限 | 说明 |
|------|------|------|------|
| /list | GET | mes:wm:itemrecpt:list | 查询入库单列表 |
| /{recptId} | GET | mes:wm:itemrecpt:query | 获取入库单详情 |
| / | POST | mes:wm:itemrecpt:add | 新增入库单 |
| / | PUT | mes:wm:itemrecpt:edit | 修改入库单 |
| /{recptIds} | DELETE | mes:wm:itemrecpt:remove | 删除入库单 |
| /{recptId} | PUT | mes:wm:itemrecpt:edit | 执行入库 |
| /export | POST | mes:wm:itemrecpt:export | 导出入库单数据 |

---

### 2.3 供应商退货单（WmRtVendor）

#### 2.3.1 功能概述
供应商退货单用于将不合格或多余的物料退还给供应商。

#### 2.3.2 数据库表结构

**单头表**: `wm_rt_vendor`

关键字段：
- `rt_code`: 退货单编号
- `po_code`: 原采购订单编号
- `vendor_id/code/name`: 供应商信息
- `batch_code`: 批次号
- `rt_date`: 退货日期
- `status`: 单据状态

**单行表**: `wm_rt_vendor_line`

#### 2.3.3 后端代码实现

**Controller**: [WmRtVendorController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmRtVendorController.java)

实现逻辑与采购入库类似，但库存操作相反（减少库存）。

```java
// 执行退货
@PutMapping("/{rtId}")
@Transactional
public AjaxResult execute(@PathVariable Long rtId){
    // 1. 查询退货单信息
    // 2. 调用库存核心处理退货（减少库存）
    // 3. 更新单据状态
    storageCoreService.processRtVendor(beans);
}
```

---

### 2.4 产成品入库单（WmProductRecpt）

#### 2.4.1 功能概述
产成品入库单用于记录生产完成的产品入库，与生产工单关联。

#### 2.4.2 数据库表结构

**单头表**: `wm_product_recpt`

关键字段：
- `recpt_code`: 入库单编号
- `workorder_id/code/name`: 生产工单信息
- `item_id/code/name`: 产品物料信息
- `specification`: 规格型号
- `unit_of_measure`: 单位
- `warehouse_id`: 仓库ID
- `location_id`: 库位ID
- `area_id`: 库区ID
- `recpt_date`: 入库日期
- `status`: 单据状态

**单行表**: `wm_product_recpt_line`

#### 2.4.3 后端代码实现

**Controller**: [WmProductRecptController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmProductRecptController.java)

实现了完整的 CRUD 和执行入库功能。

```java
@RestController
@RequestMapping("/mes/wm/productrecpt")
public class WmProductRecptController extends BaseController {

    // 执行入库
    @PutMapping("/{recptId}")
    @Transactional
    public AjaxResult execute(@PathVariable Long recptId){
        // 1. 查询入库单和明细行
        // 2. 调用库存核心处理产品入库
        storageCoreService.processProductRecpt(beans);
        // 3. 更新单据状态
    }
}
```

---

### 2.5 销售出库单（WmProductSalse）

#### 2.5.1 功能概述
销售出库单用于记录产品销售出库，与销售订单关联。

#### 2.5.2 数据库表结构

**单头表**: `wm_product_salse`

关键字段：
- `salse_code`: 出库单编号
- `oqc_id/oqc_code`: 出货检验单信息
- `so_code`: 销售订单编号
- `client_id/code/name`: 客户信息
- `warehouse_id`: 仓库ID
- `salse_date`: 出库日期
- `status`: 单据状态

**单行表**: `wm_product_salse_line`

#### 2.5.3 后端代码实现

**Controller**: [WmProductSalseController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmProductSalseController.java)

```java
@RestController
@RequestMapping("/mes/wm/productsalse")
public class WmProductSalseController extends BaseController {

    // 执行出库
    @PutMapping("/{salseId}")
    @Transactional
    public AjaxResult execute(@PathVariable Long salseId){
        // 1. 查询出库单和明细行
        // 2. 调用库存核心处理出库（减少库存）
        storageCoreService.processProductSalse(beans);
        // 3. 更新单据状态
    }
}
```

---

### 2.6 销售退货单（WmRtSalse）

#### 2.6.1 功能概述
销售退货单用于记录客户退回的产品入库。

#### 2.6.2 数据库表结构

**单头表**: `wm_rt_salse`

关键字段：
- `rt_code`: 退货单编号
- `so_code`: 原销售订单编号
- `client_id/code/name`: 客户信息
- `rt_date`: 退货日期
- `status`: 单据状态

**单行表**: `wm_rt_salse_line`

#### 2.6.3 后端代码实现

**Controller**: [WmRtSalseController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmRtSalseController.java)

```java
@RestController
@RequestMapping("/mes/wm/rtsalse")
public class WmRtSalseController extends BaseController {

    // 执行退货入库
    @PutMapping("/{rtId}")
    @Transactional
    public AjaxResult execute(@PathVariable Long rtId){
        // 1. 查询退货单和明细行
        // 2. 调用库存核心处理退货入库（增加库存）
        storageCoreService.processRtSalse(beans);
        // 3. 更新单据状态
    }
}
```

---

## 第三部分：库存核心服务（StorageCoreService）

### 3.1 服务概述

`IStorageCoreService` 是所有库存业务的核心服务，负责统一处理库存变更、事务记录、数据一致性。

### 3.2 核心方法

```java
public interface IStorageCoreService {

    // 处理物料入库
    void processItemRecpt(List<ItemRecptTxBean> beans);

    // 处理供应商退货
    void processRtVendor(List<RtVendorTxBean> beans);

    // 处理生产领料
    void processIssue(List<IssueTxBean> beans);

    // 处理产品入库
    void processProductRecpt(List<ProductRecptTxBean> beans);

    // 处理销售出库
    void processProductSalse(List<ProductSalseTxBean> beans);

    // 处理销售退货
    void processRtSalse(List<RtSalseTxBean> beans);
}
```

### 3.3 事务Bean设计

每种业务类型都有对应的事务Bean，例如：

```java
public class ItemRecptTxBean {
    private Long materialStockId;  // 库存记录ID
    private String transactionCode; // 事务编号
    private String itemCode;        // 物料编码
    private String itemName;        // 物料名称
    private Double quantity;        // 数量
    private String batchCode;       // 批次号
    private Long warehouseId;       // 仓库ID
    private Long locationId;        // 库位ID
    private Long areaId;            // 库区ID
    // ... 其他字段
}
```

### 3.4 库存处理流程

1. **接收事务Bean列表**
2. **数据校验**
   - 物料是否存在
   - 库存是否充足（出库时）
   - 仓库、库位、库区是否有效
3. **更新库存**
   - 入库：`onhand_quantity +=`
   - 出库：`onhand_quantity -=`
   - 预留：`reserved_quantity +=/-=`
4. **记录库存事务**
   - 插入 `wm_transaction` 表
   - 记录事务类型、数量、时间、操作人等
5. **事务提交**
   - 使用 `@Transactional` 保证原子性
   - 失败时回滚

---

## 第四部分：前端实现示例

### 4.1 工序管理页面

#### 4.1.1 页面结构

```vue
<template>
  <div class="app-container">
    <!-- 查询表单 -->
    <el-form :model="queryParams" ref="queryForm" :inline="true">
      <el-form-item label="工序编码" prop="processCode">
        <el-input v-model="queryParams.processCode" placeholder="请输入工序编码" clearable />
      </el-form-item>
      <el-form-item label="工序名称" prop="processName">
        <el-input v-model="queryParams.processName" placeholder="请输入工序名称" clearable />
      </el-form-item>
      <el-form-item label="启用状态" prop="enableFlag">
        <el-select v-model="queryParams.enableFlag" placeholder="请选择">
          <el-option label="启用" value="Y" />
          <el-option label="停用" value="N" />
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
        <el-button type="primary" icon="el-icon-plus" @click="handleAdd" v-hasPermi="['mes:pro:process:add']">
          新增
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="success" icon="el-icon-edit" :disabled="single" @click="handleUpdate"
          v-hasPermi="['mes:pro:process:edit']">
          修改
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="danger" icon="el-icon-delete" :disabled="multiple" @click="handleDelete"
          v-hasPermi="['mes:pro:process:remove']">
          删除
        </el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button type="warning" icon="el-icon-download" @click="handleExport"
          v-hasPermi="['mes:pro:process:export']">
          导出
        </el-button>
      </el-col>
    </el-row>

    <!-- 数据表格 -->
    <el-table v-loading="loading" :data="processList" @selection-change="handleSelectionChange">
      <el-table-column type="selection" width="55" align="center" />
      <el-table-column label="工序编码" align="center" prop="processCode" />
      <el-table-column label="工序名称" align="center" prop="processName" />
      <el-table-column label="工序说明" align="center" prop="attention" :show-overflow-tooltip="true" />
      <el-table-column label="启用状态" align="center" prop="enableFlag">
        <template slot-scope="scope">
          <el-tag :type="scope.row.enableFlag === 'Y' ? 'success' : 'danger'">
            {{ scope.row.enableFlag === 'Y' ? '启用' : '停用' }}
          </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="创建时间" align="center" prop="createTime" width="180" />
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button size="mini" type="text" icon="el-icon-edit" @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:pro:process:edit']">
            修改
          </el-button>
          <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDelete(scope.row)"
            v-hasPermi="['mes:pro:process:remove']">
            删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 分页 -->
    <pagination v-show="total > 0" :total="total" :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize" @pagination="getList" />

    <!-- 添加或修改对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="600px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="工序编码" prop="processCode">
          <el-input v-model="form.processCode" placeholder="请输入工序编码" />
        </el-form-item>
        <el-form-item label="工序名称" prop="processName">
          <el-input v-model="form.processName" placeholder="请输入工序名称" />
        </el-form-item>
        <el-form-item label="工序说明" prop="attention">
          <el-input v-model="form.attention" type="textarea" placeholder="请输入工序说明" />
        </el-form-item>
        <el-form-item label="是否启用" prop="enableFlag">
          <el-radio-group v-model="form.enableFlag">
            <el-radio label="Y">启用</el-radio>
            <el-radio label="N">停用</el-radio>
          </el-radio-group>
        </el-form-item>
        <el-form-item label="备注" prop="remark">
          <el-input v-model="form.remark" type="textarea" placeholder="请输入备注" />
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
import { listProcess, getProcess, addProcess, updateProcess, delProcess } from "@/api/mes/pro/process";

export default {
  name: "Process",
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
      // 工序表格数据
      processList: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        processCode: null,
        processName: null,
        enableFlag: null
      },
      // 表单参数
      form: {},
      // 表单校验
      rules: {
        processCode: [
          { required: true, message: "工序编码不能为空", trigger: "blur" }
        ],
        processName: [
          { required: true, message: "工序名称不能为空", trigger: "blur" }
        ]
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询工序列表 */
    getList() {
      this.loading = true;
      listProcess(this.queryParams).then(response => {
        this.processList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    // 取消按钮
    cancel() {
      this.open = false;
      this.reset();
    },
    // 表单重置
    reset() {
      this.form = {
        processId: null,
        processCode: null,
        processName: null,
        attention: null,
        enableFlag: "Y",
        remark: null
      };
      this.resetForm("form");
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
    // 多选框选中数据
    handleSelectionChange(selection) {
      this.ids = selection.map(item => item.processId);
      this.single = selection.length !== 1;
      this.multiple = !selection.length;
    },
    /** 新增按钮操作 */
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加工序";
    },
    /** 修改按钮操作 */
    handleUpdate(row) {
      this.reset();
      const processId = row.processId || this.ids[0];
      getProcess(processId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改工序";
      });
    },
    /** 提交按钮 */
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.processId != null) {
            updateProcess(this.form).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addProcess(this.form).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    /** 删除按钮操作 */
    handleDelete(row) {
      const processIds = row.processId || this.ids;
      this.$modal.confirm('是否确认删除工序编号为"' + processIds + '"的数据项？').then(function() {
        return delProcess(processIds);
      }).then(() => {
        this.getList();
        this.$modal.msgSuccess("删除成功");
      }).catch(() => {});
    },
    /** 导出按钮操作 */
    handleExport() {
      this.download('mes/pro/process/export', {
        ...this.queryParams
      }, `process_${new Date().getTime()}.xlsx`);
    }
  }
};
</script>
```

#### 4.1.2 API 接口定义

```javascript
// api/mes/pro/process.js
import request from '@/utils/request'

// 查询工序列表
export function listProcess(query) {
  return request({
    url: '/mes/pro/process/list',
    method: 'get',
    params: query
  })
}

// 查询工序详细
export function getProcess(processId) {
  return request({
    url: '/mes/pro/process/' + processId,
    method: 'get'
  })
}

// 新增工序
export function addProcess(data) {
  return request({
    url: '/mes/pro/process',
    method: 'post',
    data: data
  })
}

// 修改工序
export function updateProcess(data) {
  return request({
    url: '/mes/pro/process',
    method: 'put',
    data: data
  })
}

// 删除工序
export function delProcess(processId) {
  return request({
    url: '/mes/pro/process/' + processId,
    method: 'delete'
  })
}
```

---

### 4.2 采购入库单页面

采购入库单页面采用主子表结构，需要同时维护单头和单行数据。

#### 4.2.1 页面结构

```vue
<template>
  <div class="app-container">
    <!-- 单头表单 -->
    <el-card class="box-card" shadow="never">
      <div slot="header" class="clearfix">
        <span>入库单信息</span>
      </div>
      <el-form ref="form" :model="form" :rules="rules" label-width="120px">
        <el-row>
          <el-col :span="8">
            <el-form-item label="入库单编号" prop="recptCode">
              <el-input v-model="form.recptCode" placeholder="系统自动生成" disabled />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="入库单名称" prop="recptName">
              <el-input v-model="form.recptName" placeholder="请输入入库单名称" />
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="采购订单号" prop="poCode">
              <el-input v-model="form.poCode" placeholder="请输入采购订单号" />
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="8">
            <el-form-item label="供应商" prop="vendorId">
              <el-select v-model="form.vendorId" placeholder="请选择供应商" filterable @change="handleVendorChange">
                <el-option v-for="vendor in vendorList" :key="vendor.vendorId"
                  :label="vendor.vendorName" :value="vendor.vendorId" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="仓库" prop="warehouseId">
              <el-select v-model="form.warehouseId" placeholder="请选择仓库" @change="handleWarehouseChange">
                <el-option v-for="warehouse in warehouseList" :key="warehouse.warehouseId"
                  :label="warehouse.warehouseName" :value="warehouse.warehouseId" />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <el-form-item label="入库日期" prop="recptDate">
              <el-date-picker v-model="form.recptDate" type="date" placeholder="选择日期"
                value-format="yyyy-MM-dd" />
            </el-form-item>
          </el-col>
        </el-row>
      </el-form>
    </el-card>

    <!-- 单行列表 -->
    <el-card class="box-card" shadow="never" style="margin-top: 10px;">
      <div slot="header" class="clearfix">
        <span>入库明细</span>
        <el-button style="float: right;" type="primary" icon="el-icon-plus" size="mini"
          @click="handleAddLine">添加物料</el-button>
      </div>
      <el-table :data="lineList" border>
        <el-table-column label="序号" type="index" width="50" />
        <el-table-column label="物料编码" prop="itemCode" width="150" />
        <el-table-column label="物料名称" prop="itemName" width="200" />
        <el-table-column label="规格型号" prop="specification" width="150" />
        <el-table-column label="单位" prop="unitOfMeasure" width="80" />
        <el-table-column label="入库数量" prop="quantityRecived" width="120">
          <template slot-scope="scope">
            <el-input-number v-model="scope.row.quantityRecived" :min="0" :precision="2" size="small" />
          </template>
        </el-table-column>
        <el-table-column label="批次号" prop="batchCode" width="150">
          <template slot-scope="scope">
            <el-input v-model="scope.row.batchCode" size="small" />
          </template>
        </el-table-column>
        <el-table-column label="操作" align="center" width="100">
          <template slot-scope="scope">
            <el-button size="mini" type="text" icon="el-icon-delete" @click="handleDeleteLine(scope.$index)">
              删除
            </el-button>
          </template>
        </el-table-column>
      </el-table>
    </el-card>

    <!-- 操作按钮 -->
    <div style="margin-top: 20px; text-align: center;">
      <el-button type="primary" @click="submitForm">保存</el-button>
      <el-button type="success" @click="handleExecute" v-if="form.status === 'PREPARE'">执行入库</el-button>
      <el-button @click="handleCancel">取消</el-button>
    </div>

    <!-- 物料选择对话框 -->
    <el-dialog title="选择物料" :visible.sync="itemDialogVisible" width="80%" append-to-body>
      <el-table :data="itemList" @row-click="handleSelectItem" highlight-current-row>
        <el-table-column label="物料编码" prop="itemCode" />
        <el-table-column label="物料名称" prop="itemName" />
        <el-table-column label="规格型号" prop="specification" />
        <el-table-column label="单位" prop="unitOfMeasure" />
      </el-table>
    </el-dialog>
  </div>
</template>

<script>
import { getRecpt, addRecpt, updateRecpt, executeRecpt } from "@/api/mes/wm/itemrecpt";
import { listVendor } from "@/api/mes/md/vendor";
import { listWarehouse } from "@/api/mes/wm/warehouse";
import { listItem } from "@/api/mes/md/item";

export default {
  name: "ItemRecptDetail",
  data() {
    return {
      form: {
        recptId: null,
        recptCode: null,
        recptName: null,
        poCode: null,
        vendorId: null,
        vendorCode: null,
        vendorName: null,
        warehouseId: null,
        warehouseCode: null,
        warehouseName: null,
        recptDate: new Date(),
        status: 'PREPARE'
      },
      lineList: [],
      vendorList: [],
      warehouseList: [],
      itemList: [],
      itemDialogVisible: false,
      rules: {
        recptName: [{ required: true, message: "入库单名称不能为空", trigger: "blur" }],
        vendorId: [{ required: true, message: "供应商不能为空", trigger: "change" }],
        warehouseId: [{ required: true, message: "仓库不能为空", trigger: "change" }]
      }
    };
  },
  created() {
    this.loadVendors();
    this.loadWarehouses();
    this.loadItems();

    const recptId = this.$route.params.recptId;
    if (recptId) {
      this.loadRecpt(recptId);
    }
  },
  methods: {
    // 加载供应商列表
    loadVendors() {
      listVendor({}).then(response => {
        this.vendorList = response.rows;
      });
    },
    // 加载仓库列表
    loadWarehouses() {
      listWarehouse({}).then(response => {
        this.warehouseList = response.rows;
      });
    },
    // 加载物料列表
    loadItems() {
      listItem({ itemOrProduct: '0' }).then(response => {
        this.itemList = response.rows;
      });
    },
    // 加载入库单
    loadRecpt(recptId) {
      getRecpt(recptId).then(response => {
        this.form = response.data;
        this.lineList = response.data.lines || [];
      });
    },
    // 供应商变更
    handleVendorChange(vendorId) {
      const vendor = this.vendorList.find(v => v.vendorId === vendorId);
      if (vendor) {
        this.form.vendorCode = vendor.vendorCode;
        this.form.vendorName = vendor.vendorName;
      }
    },
    // 仓库变更
    handleWarehouseChange(warehouseId) {
      const warehouse = this.warehouseList.find(w => w.warehouseId === warehouseId);
      if (warehouse) {
        this.form.warehouseCode = warehouse.warehouseCode;
        this.form.warehouseName = warehouse.warehouseName;
      }
    },
    // 添加物料行
    handleAddLine() {
      this.itemDialogVisible = true;
    },
    // 选择物料
    handleSelectItem(row) {
      const existingLine = this.lineList.find(line => line.itemId === row.itemId);
      if (existingLine) {
        this.$message.warning('该物料已添加');
        return;
      }

      this.lineList.push({
        itemId: row.itemId,
        itemCode: row.itemCode,
        itemName: row.itemName,
        specification: row.specification,
        unitOfMeasure: row.unitOfMeasure,
        quantityRecived: 0,
        batchCode: ''
      });

      this.itemDialogVisible = false;
    },
    // 删除物料行
    handleDeleteLine(index) {
      this.lineList.splice(index, 1);
    },
    // 提交表单
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.lineList.length === 0) {
            this.$message.warning('请至少添加一条入库明细');
            return;
          }

          const data = {
            ...this.form,
            lines: this.lineList
          };

          if (this.form.recptId != null) {
            updateRecpt(data).then(response => {
              this.$modal.msgSuccess("修改成功");
              this.$router.push('/mes/wm/itemrecpt');
            });
          } else {
            addRecpt(data).then(response => {
              this.$modal.msgSuccess("新增成功");
              this.$router.push('/mes/wm/itemrecpt');
            });
          }
        }
      });
    },
    // 执行入库
    handleExecute() {
      this.$modal.confirm('确认要执行入库操作吗？执行后将更新库存数据。').then(() => {
        executeRecpt(this.form.recptId).then(response => {
          this.$modal.msgSuccess("入库成功");
          this.loadRecpt(this.form.recptId);
        });
      });
    },
    // 取消
    handleCancel() {
      this.$router.push('/mes/wm/itemrecpt');
    }
  }
};
</script>
```

---

## 第五部分：开发指南

### 5.1 新增单据类型开发步骤

如果需要新增其他类型的单据（如调拨单、盘点单等），请按以下步骤开发：

#### 步骤 1: 设计数据库表
```sql
-- 单头表
CREATE TABLE wm_xxx_header (
    xxx_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    xxx_code VARCHAR(64) NOT NULL UNIQUE,
    xxx_name VARCHAR(255) NOT NULL,
    -- 其他业务字段
    status VARCHAR(64) DEFAULT 'PREPARE',
    remark VARCHAR(500),
    create_by VARCHAR(64),
    create_time DATETIME,
    update_by VARCHAR(64),
    update_time DATETIME
);

-- 单行表
CREATE TABLE wm_xxx_line (
    line_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    xxx_id BIGINT NOT NULL,
    item_id BIGINT NOT NULL,
    quantity DOUBLE(12,4),
    -- 其他明细字段
    create_by VARCHAR(64),
    create_time DATETIME
);
```

#### 步骤 2: 创建 Domain 实体类
```java
// WmXxxHeader.java
@Excel(name = "XXX单")
public class WmXxxHeader extends BaseEntity {
    private Long xxxId;
    @Excel(name = "单据编号")
    private String xxxCode;
    // ... 其他字段
}

// WmXxxLine.java
public class WmXxxLine extends BaseEntity {
    private Long lineId;
    private Long xxxId;
    // ... 其他字段
}
```

#### 步骤 3: 创建 Mapper 接口和 XML
```java
public interface WmXxxHeaderMapper {
    WmXxxHeader selectByXxxId(Long xxxId);
    List<WmXxxHeader> selectList(WmXxxHeader header);
    int insert(WmXxxHeader header);
    int update(WmXxxHeader header);
    int deleteByIds(Long[] xxxIds);
    WmXxxHeader checkCodeUnique(WmXxxHeader header);
}
```

#### 步骤 4: 创建 Service 接口和实现
```java
public interface IWmXxxHeaderService {
    // CRUD 方法
    // 唯一性校验方法
    // 事务Bean生成方法
}

@Service
public class WmXxxHeaderServiceImpl implements IWmXxxHeaderService {
    // 实现业务逻辑
}
```

#### 步骤 5: 创建 Controller
```java
@RestController
@RequestMapping("/mes/wm/xxx")
public class WmXxxController extends BaseController {
    // 实现 REST API
}
```

#### 步骤 6: 创建前端页面
- 列表页面：`views/mes/wm/xxx/index.vue`
- 详情页面：`views/mes/wm/xxx/detail.vue`
- API 接口：`api/mes/wm/xxx.js`

#### 步骤 7: 配置权限
在菜单管理中添加对应的权限标识：
- `mes:wm:xxx:list`
- `mes:wm:xxx:query`
- `mes:wm:xxx:add`
- `mes:wm:xxx:edit`
- `mes:wm:xxx:remove`
- `mes:wm:xxx:export`

### 5.2 代码规范

#### 5.2.1 命名规范
- **类名**: 大驼峰，如 `ProProcess`、`WmItemRecpt`
- **方法名**: 小驼峰，如 `selectByProcessId`、`checkCodeUnique`
- **变量名**: 小驼峰，如 `processId`、`warehouseCode`
- **常量名**: 全大写下划线，如 `ORDER_STATUS_PREPARE`

#### 5.2.2 注释规范
```java
/**
 * 查询工序设置列表
 *
 * @param proProcess 工序设置查询条件
 * @return 工序设置集合
 */
public List<ProProcess> selectProProcessList(ProProcess proProcess);
```

#### 5.2.3 异常处理
```java
try {
    // 业务逻辑
} catch (Exception e) {
    log.error("操作失败：{}", e.getMessage());
    throw new ServiceException("操作失败：" + e.getMessage());
}
```

### 5.3 测试建议

#### 5.3.1 单元测试
```java
@RunWith(SpringRunner.class)
@SpringBootTest
public class ProProcessServiceTest {

    @Autowired
    private IProProcessService proProcessService;

    @Test
    public void testInsert() {
        ProProcess process = new ProProcess();
        process.setProcessCode("TEST001");
        process.setProcessName("测试工序");
        process.setEnableFlag("Y");

        int result = proProcessService.insertProProcess(process);
        Assert.assertEquals(1, result);
    }
}
```

#### 5.3.2 接口测试
使用 Postman 或 Swagger UI 测试 REST API：

1. **测试查询列表**
   ```
   GET http://localhost:8080/mes/pro/process/list
   ```

2. **测试新增**
   ```
   POST http://localhost:8080/mes/pro/process
   Body: { "processCode": "TEST001", "processName": "测试工序" }
   ```

3. **测试唯一性校验**
   ```
   POST http://localhost:8080/mes/pro/process
   Body: { "processCode": "TEST001", "processName": "重复工序" }
   Expected: 返回错误提示
   ```

---

## 第六部分：常见问题

### 6.1 编译问题

**问题**: Service 接口方法未找到

**解决方案**:
1. 检查 Service 接口是否定义了方法
2. 检查方法签名是否匹配
3. 重新构建项目：`mvn clean install`

### 6.2 数据库问题

**问题**: 表不存在

**解决方案**:
1. 执行数据库初始化脚本
2. 检查数据库连接配置
3. 确认表名大小写

### 6.3 权限问题

**问题**: 403 权限不足

**解决方案**:
1. 检查用户角色是否分配了对应权限
2. 检查权限标识是否正确
3. 检查 `@PreAuthorize` 注解

### 6.4 事务问题

**问题**: 数据不一致

**解决方案**:
1. 确保使用 `@Transactional` 注解
2. 检查异常是否被正确抛出
3. 检查事务传播级别

---

## 附录

### A. 数据字典

**单据状态（status）**:
- `PREPARE`: 草稿
- `CONFIRMED`: 已确认
- `APPROVED`: 已审核
- `FINISHED`: 已完成
- `CANCELLED`: 已取消

**启用标志（enable_flag）**:
- `Y`: 启用
- `N`: 停用

**物料类型（item_or_product）**:
- `0`: 物料
- `1`: 产品

### B. 相关文件清单

**生产流程配置**:
- [ProProcess.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/domain/ProProcess.java)
- [ProProcessMapper.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/mapper/ProProcessMapper.java)
- [ProProcessMapper.xml](backend/ktg-mes-master/ktg-mes/src/main/resources/mapper/pro/ProProcessMapper.xml)
- [IProProcessService.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/service/IProProcessService.java)
- [ProProcessServiceImpl.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/service/impl/ProProcessServiceImpl.java)
- [ProProcessController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/pro/controller/ProProcessController.java)

**仓储业务流程**:
- [WmItemRecptController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmItemRecptController.java)
- [WmRtVendorController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmRtVendorController.java)
- [WmProductRecptController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmProductRecptController.java)
- [WmProductSalseController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmProductSalseController.java)
- [WmRtSalseController.java](backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmRtSalseController.java)

---

## 总结

Phase 4（业务流程核心）完成了以下功能：

### 已实现功能

1. **生产流程配置**
   - ✅ 工序设置（ProProcess）完整 MVC 结构
   - ✅ 工艺路线（ProRoute）完整 MVC 结构
   - ✅ 生产工单（ProWorkorder）基础功能

2. **仓储业务流程**
   - ✅ 采购入库单（WmItemRecpt）Controller
   - ✅ 供应商退货单（WmRtVendor）Controller
   - ✅ 产成品入库单（WmProductRecpt）Controller
   - ✅ 销售出库单（WmProductSalse）Controller
   - ✅ 销售退货单（WmRtSalse）Controller
   - ✅ 生产领料单（WmIssueHeader）已存在

### 待完善功能

以下功能框架已搭建，需要后期完善具体业务逻辑：

1. **Service 实现类**
   - 部分 Service 接口需要补充实现类
   - Mapper XML 需要补充具体 SQL

2. **库存核心服务**
   - StorageCoreService 的具体实现逻辑
   - 库存事务记录细节

3. **前端页面**
   - 完整的 Vue 页面开发
   - 表单校验和用户体验优化

4. **单元测试**
   - Controller 单元测试
   - Service 单元测试
   - 集成测试

### 后续开发建议

1. 按照本文档的开发指南补充 Service 实现
2. 完善前端页面和用户交互
3. 添加完整的单元测试覆盖
4. 进行集成测试和性能优化
5. 完善异常处理和日志记录

---

**文档结束**
