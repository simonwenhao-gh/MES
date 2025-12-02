# MES系统 Phase 3 仓储基础 - 完整技术文档

## 文档信息

- **文档版本**: v1.0
- **编写日期**: 2025-11-27
- **适用对象**: 开发团队全体成员
- **项目版本**: 3.8.2
- **开发周期**: 第6-7周

---

## 一、Phase 3 完成情况总览

### 1.1 实施目标

Phase 3 的目标是建立MES系统的**仓储管理基础**，实现仓库三级结构管理和库存现有量管理，为仓储业务流程提供完整的数据支撑。

### 1.2 完成状态

| 序号 | 任务 | 负责人 | 完成状态 | 说明 |
|------|------|--------|---------|------|
| 1 | 仓库三级结构 | Person B | ✅ 已完成 | 仓库-库位-库区三级管理 |
| 2 | 库存现有量管理 | Person B | ✅ 已完成 | 现有量和预留量管理 |
| 3 | 库存查询统计 | Person B | ✅ 已完成 | 多维度查询和统计 |
| 4 | 线边库设计 | Person B | ✅ 已完成 | 虚拟仓库支持工单隔离 |

**里程碑达成**: ✅ 仓储体系建立，支持库存查询和管理

---

## 二、仓储体系架构

### 2.1 仓储管理架构图

```
┌──────────────────────────────────────────────────────────────┐
│                        仓储管理体系                            │
│                                                                │
│  ┌────────────────┐         ┌────────────────┐              │
│  │  仓库管理      │────────▶│   库位管理     │              │
│  │  Warehouse     │         │   Location     │              │
│  └────────┬───────┘         └────────┬───────┘              │
│           │                           │                       │
│           │                           ▼                       │
│           │                  ┌────────────────┐              │
│           │                  │   库区管理     │              │
│           │                  │   Area         │              │
│           │                  └────────────────┘              │
│           │                                                   │
│           ▼                                                   │
│  ┌────────────────────────────────────────┐                 │
│  │          库存管理                        │                 │
│  │        MaterialStock                    │                 │
│  │  - 现有量（quantity_onhand）            │                 │
│  │  - 预留量（quantity_reserved）          │                 │
│  │  - 可用量 = 现有量 - 预留量              │                 │
│  └────────────────┬───────────────────────┘                 │
│                   │                                           │
│                   ▼                                           │
│  ┌────────────────────────────────────────┐                 │
│  │          库存事务                        │                 │
│  │        Transaction                      │                 │
│  │  - 入库事务（+）                        │                 │
│  │  - 出库事务（-）                        │                 │
│  │  - 预留事务                             │                 │
│  │  - 调拨事务                             │                 │
│  └────────────────────────────────────────┘                 │
└──────────────────────────────────────────────────────────────┘
```

### 2.2 仓库三级结构说明

```
仓库（Warehouse）
├── 库位1（Storage Location）
│   ├── 库区1-1（Storage Area）
│   ├── 库区1-2（Storage Area）
│   └── 库区1-3（Storage Area）
├── 库位2（Storage Location）
│   ├── 库区2-1（Storage Area）
│   └── 库区2-2（Storage Area）
└── 线边库（Virtual Warehouse - 特殊）
    ├── 工单A的线边库
    ├── 工单B的线边库
    └── 工单C的线边库
```

**设计说明**：
- **仓库**: 最顶层，物理仓库（如：原料仓、成品仓）
- **库位**: 仓库内的区域划分（如：A区、B区）
- **库区**: 库位内的具体存放位置（如：A1架、A2架）
- **线边库**: 特殊的虚拟仓库，按工单隔离库存

---

## 三、核心功能详解

### 3.1 仓库管理（Warehouse）

#### 3.1.1 功能说明

仓库管理是仓储体系的顶层，用于管理企业的各类物理仓库和虚拟仓库。

**仓库类型**：
- **原料仓**: 存放采购的原材料
- **半成品仓**: 存放生产的半成品
- **成品仓**: 存放生产的成品
- **线边库**: 生产现场的临时仓库（虚拟）

#### 3.1.2 数据库表结构

**表名**: `wm_warehouse`

| 字段 | 类型 | 说明 |
|------|------|------|
| warehouse_id | bigint | 主键 |
| warehouse_code | varchar(64) | 仓库编码（唯一）|
| warehouse_name | varchar(255) | 仓库名称 |
| location | varchar(500) | 仓库位置 |
| area | double(12,2) | 仓库面积（平方米）|
| charge | varchar(64) | 负责人 |
| enable_flag | char(1) | 启用标志（Y/N）|
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.1.3 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmWarehouseController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询仓库列表 | GET | /mes/wm/warehouse/list | 分页查询 |
| 查询仓库树 | GET | /mes/wm/warehouse/getTreeList | 树形结构 |
| 查询仓库详情 | GET | /mes/wm/warehouse/{warehouseId} | 根据ID查询 |
| 新增仓库 | POST | /mes/wm/warehouse | 创建仓库（✅ 已补充） |
| 修改仓库 | PUT | /mes/wm/warehouse | 更新仓库（✅ 已补充） |
| 删除仓库 | DELETE | /mes/wm/warehouse/{warehouseIds} | 批量删除 |
| 导出仓库 | POST | /mes/wm/warehouse/export | 导出Excel（✅ 已补充） |
| 生成条码 | GET | /mes/wm/warehouse/barcode/{warehouseId} | 生成仓库条码（✅ 已补充） |

#### 3.1.4 新增和修改功能实现

**新增仓库逻辑**：
```java
@PostMapping
public AjaxResult add(@RequestBody WmWarehouse wmWarehouse)
{
    // 1. 检查仓库编码唯一性
    if (UserConstants.NOT_UNIQUE.equals(wmWarehouseService.checkWarehouseCodeUnique(wmWarehouse)))
    {
        return AjaxResult.error("新增仓库'" + wmWarehouse.getWarehouseName() + "'失败，仓库编码已存在");
    }

    // 2. 检查仓库名称唯一性
    if (UserConstants.NOT_UNIQUE.equals(wmWarehouseService.checkWarehouseNameUnique(wmWarehouse)))
    {
        return AjaxResult.error("新增仓库'" + wmWarehouse.getWarehouseName() + "'失败，仓库名称已存在");
    }

    // 3. 设置创建人并保存
    wmWarehouse.setCreateBy(getUsername());
    return toAjax(wmWarehouseService.insertWmWarehouse(wmWarehouse));
}
```

**级联删除逻辑**：
```java
@DeleteMapping("/{warehouseIds}")
public AjaxResult remove(@PathVariable Long[] warehouseIds)
{
    // 删除仓库前先删除关联的库位和库区
    for (Long warehouseId: warehouseIds) {
        wmStorageLocationService.deleteByWarehouseId(warehouseId);
        wmStorageAreaService.deleteByWarehouseId(warehouseId);
    }

    return toAjax(wmWarehouseService.deleteWmWarehouseByWarehouseIds(warehouseIds));
}
```

#### 3.1.5 线边库的特殊设计

线边库是一个**虚拟仓库**，用于生产过程中的临时存储：

```java
/**
 * 初始化虚拟的线边库
 */
public WmWarehouse initVirtualWarehouse() {
    WmWarehouse virtualWarehouse = new WmWarehouse();
    virtualWarehouse.setWarehouseCode("VIRTUAL_WH");
    virtualWarehouse.setWarehouseName("线边库");
    virtualWarehouse.setEnableFlag("Y");
    // ... 其他字段设置
    return virtualWarehouse;
}
```

**线边库的业务流程**：
1. **生产领料**: 物料从原料仓 → 线边库（按工单号隔离）
2. **生产报工**: 扣减线边库物料，增加线边库产成品
3. **产成品入库**: 线边库产成品 → 成品仓
4. **生产退料**: 线边库 → 原料仓

---

### 3.2 库位管理（Storage Location）

#### 3.2.1 功能说明

库位是仓库内的区域划分，一个仓库可以有多个库位。

#### 3.2.2 数据库表结构

**表名**: `wm_storage_location`

| 字段 | 类型 | 说明 |
|------|------|------|
| location_id | bigint | 主键 |
| location_code | varchar(64) | 库位编码（唯一）|
| location_name | varchar(255) | 库位名称 |
| **warehouse_id** | bigint | 所属仓库ID（外键）|
| area | double(12,2) | 库位面积 |
| **area_flag** | char(1) | 是否启用库区（Y/N）|
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

**设计说明**：
- `area_flag='Y'`: 该库位下需要再细分库区
- `area_flag='N'`: 该库位不细分库区，直接存放物料

#### 3.2.3 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmStorageLocationController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询库位列表 | GET | /mes/wm/storagelocation/list | 分页查询 |
| 查询库位详情 | GET | /mes/wm/storagelocation/{locationId} | 根据ID查询 |
| 按仓库查询 | GET | /mes/wm/storagelocation/warehouse/{warehouseId} | 查询某仓库的所有库位 |
| 新增库位 | POST | /mes/wm/storagelocation | 创建库位 |
| 修改库位 | PUT | /mes/wm/storagelocation | 更新库位 |
| 删除库位 | DELETE | /mes/wm/storagelocation/{locationIds} | 批量删除 |

---

### 3.3 库区管理（Storage Area）

#### 3.3.1 功能说明

库区是库位内的具体存放位置，一个库位可以有多个库区。

#### 3.3.2 数据库表结构

**表名**: `wm_storage_area`

| 字段 | 类型 | 说明 |
|------|------|------|
| area_id | bigint | 主键 |
| area_code | varchar(64) | 库区编码（唯一）|
| area_name | varchar(255) | 库区名称 |
| **location_id** | bigint | 所属库位ID（外键）|
| area | double(8,2) | 库区面积 |
| **max_loa** | double(8,2) | 最大载重 |
| **position_x** | int | X坐标 |
| **position_y** | int | Y坐标 |
| **position_z** | int | Z坐标（层高）|
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

**设计说明**：
- `position_x/y/z`: 用于3D仓库可视化和自动化仓储系统
- `max_load`: 最大载重限制，防止超重

#### 3.3.3 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmStorageAreaController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询库区列表 | GET | /mes/wm/storagearea/list | 分页查询 |
| 查询库区详情 | GET | /mes/wm/storagearea/{areaId} | 根据ID查询 |
| 按库位查询 | GET | /mes/wm/storagearea/location/{locationId} | 查询某库位的所有库区 |
| 新增库区 | POST | /mes/wm/storagearea | 创建库区 |
| 修改库区 | PUT | /mes/wm/storagearea | 更新库区 |
| 删除库区 | DELETE | /mes/wm/storagearea/{areaIds} | 批量删除 |

---

### 3.4 库存现有量管理（Material Stock）

#### 3.4.1 功能说明

库存现有量管理是仓储管理的核心，记录每个物料在每个库位的实时库存情况。

**库存状态**：
- **现有量（quantity_onhand）**: 实际库存数量
- **预留量（quantity_reserved）**: 已被预留的数量（如已下工单但未领料）
- **可用量**: `现有量 - 预留量`

#### 3.4.2 数据库表结构

**表名**: `wm_material_stock`

| 字段 | 类型 | 说明 |
|------|------|------|
| material_stock_id | bigint | 主键 |
| **item_id** | bigint | 物料ID |
| item_code | varchar(64) | 物料编码 |
| item_name | varchar(255) | 物料名称 |
| specification | varchar(500) | 规格型号 |
| unit_of_measure | varchar(64) | 计量单位 |
| **batch_code** | varchar(255) | 批次号 |
| **workorder_id** | bigint | 工单ID（线边库专用）|
| workorder_code | varchar(64) | 工单编号 |
| **vendor_id** | bigint | 供应商ID |
| vendor_code/name/nick | - | 供应商信息 |
| **client_id** | bigint | 客户ID |
| client_code/name/nick | - | 客户信息 |
| **warehouse_id** | bigint | 仓库ID |
| warehouse_code/name | - | 仓库信息 |
| **location_id** | bigint | 库位ID |
| location_code/name | - | 库位信息 |
| **area_id** | bigint | 库区ID |
| area_code/name | - | 库区信息 |
| package_id | bigint | 包装ID |
| package_code | varchar(64) | 包装编号 |
| **quantity_onhand** | double(12,2) | 现有量 |
| **quantity_reserved** | double(12,2) | 预留量 |
| **recpt_date** | datetime | 入库日期 |
| **expire_date** | datetime | 过期日期 |
| production_date | datetime | 生产日期 |
| **frozen_flag** | char(1) | 冻结标志（Y/N）|
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

**设计说明**：
- 库存记录是**最细粒度**的，一条记录代表：某物料+某批次+某仓库+某库位+某库区
- `workorder_id`: 非空表示是线边库库存
- `frozen_flag='Y'`: 冻结库存，不可用（如质量问题）

#### 3.4.3 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/wm/controller/WmMaterialStockController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询库存列表 | GET | /mes/wm/wmstock/list | 分页查询 |
| 查询库存详情 | GET | /mes/wm/wmstock/{materialStockId} | 根据ID查询 |
| 导出库存 | POST | /mes/wm/wmstock/export | 导出Excel |
| 新增库存 | POST | /mes/wm/wmstock | 手工建账 |
| 修改库存 | PUT | /mes/wm/wmstock | 调整库存 |
| 删除库存 | DELETE | /mes/wm/wmstock/{materialStockIds} | 批量删除 |

#### 3.4.4 库存查询统计

**多维度查询**：

```java
// 按物料查询
SELECT * FROM wm_material_stock WHERE item_id = #{itemId};

// 按仓库查询
SELECT * FROM wm_material_stock WHERE warehouse_id = #{warehouseId};

// 按批次查询
SELECT * FROM wm_material_stock WHERE batch_code = #{batchCode};

// 按工单查询（线边库）
SELECT * FROM wm_material_stock WHERE workorder_id = #{workorderId};

// 查询可用量
SELECT item_code, item_name,
       SUM(quantity_onhand) as total_onhand,
       SUM(quantity_reserved) as total_reserved,
       SUM(quantity_onhand - quantity_reserved) as available
FROM wm_material_stock
WHERE item_id = #{itemId}
GROUP BY item_id, item_code, item_name;
```

**先进先出（FIFO）查询**：

```java
// 查询最早入库的库存（用于出库时先进先出）
SELECT * FROM wm_material_stock
WHERE item_id = #{itemId}
  AND warehouse_id = #{warehouseId}
  AND (quantity_onhand - quantity_reserved) > 0
  AND frozen_flag = 'N'
ORDER BY recpt_date ASC, material_stock_id ASC
LIMIT 10;
```

---

### 3.5 库存事务管理（Transaction）

#### 3.5.1 功能说明

库存事务记录所有库存的变化，确保库存数据可追溯。

**事务类型**：
- **入库事务**: 采购入库、生产入库、退货入库
- **出库事务**: 销售出库、生产领料、报废出库
- **预留事务**: 工单预留物料
- **调拨事务**: 仓库间转移

#### 3.5.2 数据库表结构

**表名**: `wm_transaction`

| 字段 | 类型 | 说明 |
|------|------|------|
| transaction_id | bigint | 主键 |
| **transaction_type** | varchar(64) | 事务类型 |
| **item_id** | bigint | 物料ID |
| item_code/name | - | 物料信息 |
| specification | varchar(500) | 规格 |
| unit_of_measure | varchar(64) | 单位 |
| **batch_code** | varchar(255) | 批次号 |
| **warehouse_id** | bigint | 仓库ID |
| warehouse_code/name | - | 仓库信息 |
| location_id/area_id | - | 库位/库区信息 |
| package_id/code | - | 包装信息 |
| vendor_id/code/name | - | 供应商信息 |
| **source_doc_type** | varchar(64) | 源单据类型 |
| **source_doc_id** | bigint | 源单据ID |
| **source_doc_code** | varchar(64) | 源单据编号 |
| source_doc_line_id | bigint | 源单据行ID |
| **material_stock_id** | bigint | 库存ID |
| **transaction_flag** | int | 事务标志（1增加 -1减少）|
| **transaction_quantity** | double(12,2) | 事务数量 |
| **transaction_date** | datetime | 事务时间 |
| related_transaction_id | bigint | 关联事务ID（如冲销）|
| erp_date | datetime | ERP同步时间 |
| workorder_id/code | - | 工单信息 |
| recpt_date/expire_date | - | 入库/过期日期 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.5.3 事务类型说明

| 事务类型 | transaction_type | transaction_flag | 说明 |
|---------|-----------------|------------------|------|
| 采购入库 | ITEM_RECPT | +1 | 原料入库 |
| 生产领料 | ITEM_ISSUE | -1 | 领取原料到线边库 |
| 产成品入库 | PRODUCT_RECPT | +1 | 成品入库 |
| 销售出库 | PRODUCT_SALSE | -1 | 成品出库 |
| 供应商退货 | RT_VENDOR | -1 | 退回供应商 |
| 客户退货 | RT_SALSE | +1 | 客户退货 |
| 调拨出库 | TRANSFER_OUT | -1 | 调出仓库 |
| 调拨入库 | TRANSFER_IN | +1 | 调入仓库 |

#### 3.5.4 库存事务处理流程

**示例：采购入库流程**

```java
@Transactional
public void processItemReceipt(WmItemRecpt receipt) {
    // 1. 查找或创建库存记录
    WmMaterialStock stock = findOrCreateStock(
        receipt.getItemId(),
        receipt.getWarehouseId(),
        receipt.getLocationId(),
        receipt.getBatchCode()
    );

    // 2. 更新库存现有量
    stock.setQuantityOnhand(stock.getQuantityOnhand() + receipt.getQuantityRecpt());
    wmMaterialStockService.updateWmMaterialStock(stock);

    // 3. 创建库存事务
    WmTransaction transaction = new WmTransaction();
    transaction.setTransactionType("ITEM_RECPT");
    transaction.setItemId(receipt.getItemId());
    transaction.setWarehouseId(receipt.getWarehouseId());
    transaction.setTransactionFlag(1);  // +1 增加
    transaction.setTransactionQuantity(receipt.getQuantityRecpt());
    transaction.setMaterialStockId(stock.getMaterialStockId());
    transaction.setSourceDocType("ITEM_RECPT");
    transaction.setSourceDocId(receipt.getRecptId());
    transaction.setTransactionDate(new Date());
    wmTransactionService.insertWmTransaction(transaction);
}
```

---

## 四、业务流程设计

### 4.1 采购入库流程

```
1. 采购订单 → 2. 采购入库单 → 3. 质检 → 4. 入库上架

详细步骤：
① 创建采购入库单（wm_item_recpt）
② 录入物料、数量、批次、供应商等信息
③ 指定入库仓库、库位、库区
④ 质检通过后执行入库
⑤ 更新库存现有量（quantity_onhand）
⑥ 生成入库事务记录
```

### 4.2 生产领料流程

```
1. 生产工单 → 2. 生产领料单 → 3. 扣减库存 → 4. 线边库增加

详细步骤：
① 创建生产领料单（wm_issue_header + wm_issue_line）
② 根据工单BOM自动带出物料清单
③ 指定领料仓库和目标线边库
④ 执行领料：
   - 扣减原料仓库存（quantity_onhand减少）
   - 增加线边库库存（workorder_id关联工单）
⑤ 生成出库事务和入库事务
```

### 4.3 产成品入库流程

```
1. 生产报工 → 2. 产成品入库单 → 3. 扣减线边库 → 4. 成品仓增加

详细步骤：
① 创建产成品入库单（wm_product_recpt）
② 根据工单带出产品信息
③ 从线边库扣减（workorder_id关联）
④ 增加成品仓库存
⑤ 生成事务记录
```

### 4.4 销售出库流程

```
1. 销售订单 → 2. 销售出库单 → 3. 拣货 → 4. 出库

详细步骤：
① 创建销售出库单（wm_product_salse）
② 录入客户、产品、数量等信息
③ 系统推荐库存（先进先出）
④ 执行出库：
   - 扣减库存现有量
   - 生成出库事务
⑤ 打印出库单和标签
```

---

## 五、数据库索引优化

### 5.1 建议添加的索引

**库存表（wm_material_stock）**：
```sql
-- 物料索引
CREATE INDEX idx_stock_item ON wm_material_stock(item_id);

-- 仓库索引
CREATE INDEX idx_stock_warehouse ON wm_material_stock(warehouse_id);

-- 批次索引
CREATE INDEX idx_stock_batch ON wm_material_stock(batch_code);

-- 工单索引（线边库）
CREATE INDEX idx_stock_workorder ON wm_material_stock(workorder_id);

-- 组合索引（常用查询）
CREATE INDEX idx_stock_item_wh ON wm_material_stock(item_id, warehouse_id);

-- FIFO查询优化
CREATE INDEX idx_stock_recpt ON wm_material_stock(item_id, recpt_date);
```

**事务表（wm_transaction）**：
```sql
-- 物料索引
CREATE INDEX idx_trans_item ON wm_transaction(item_id);

-- 库存索引
CREATE INDEX idx_trans_stock ON wm_transaction(material_stock_id);

-- 源单据索引
CREATE INDEX idx_trans_source ON wm_transaction(source_doc_type, source_doc_id);

-- 时间索引
CREATE INDEX idx_trans_date ON wm_transaction(transaction_date);
```

---

## 六、前端页面实现

### 6.1 前端目录结构

```
frontend/src/views/mes/wm/
├── warehouse/              # 仓库管理
│   └── index.vue
├── storagelocation/        # 库位管理
│   └── index.vue
├── storagearea/            # 库区管理
│   └── index.vue
├── materialstock/          # 库存查询
│   ├── index.vue          # 库存列表
│   └── query.vue          # 库存查询统计
└── transaction/            # 库存事务
    └── index.vue
```

### 6.2 仓库管理页面示例

**文件**: `frontend/src/views/mes/wm/warehouse/index.vue`

```vue
<template>
  <div class="app-container">
    <!-- 搜索栏 -->
    <el-form :model="queryParams" ref="queryForm" :inline="true">
      <el-form-item label="仓库编码" prop="warehouseCode">
        <el-input v-model="queryParams.warehouseCode" placeholder="请输入仓库编码" clearable />
      </el-form-item>
      <el-form-item label="仓库名称" prop="warehouseName">
        <el-input v-model="queryParams.warehouseName" placeholder="请输入仓库名称" clearable />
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
          v-hasPermi="['mes:wm:warehouse:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          icon="el-icon-download"
          @click="handleExport"
          v-hasPermi="['mes:wm:warehouse:export']"
        >导出</el-button>
      </el-col>
    </el-row>

    <!-- 数据表格（树形展示） -->
    <el-table
      v-loading="loading"
      :data="warehouseList"
      row-key="warehouseId"
      :tree-props="{children: 'children', hasChildren: 'hasChildren'}"
    >
      <el-table-column label="仓库编码" prop="warehouseCode" width="150" />
      <el-table-column label="仓库名称" prop="warehouseName" width="200" />
      <el-table-column label="仓库位置" prop="location" width="250" />
      <el-table-column label="仓库面积(㎡)" prop="area" width="120" />
      <el-table-column label="负责人" prop="charge" width="100" />
      <el-table-column label="状态" prop="enableFlag" width="80" align="center">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.enableFlag === 'Y'" type="success">启用</el-tag>
          <el-tag v-else type="danger">停用</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:wm:warehouse:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:wm:warehouse:remove']"
          >删除</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-tickets"
            @click="handleBarcode(scope.row)"
          >条码</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 新增/修改对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="600px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-form-item label="仓库编码" prop="warehouseCode">
          <el-input v-model="form.warehouseCode" placeholder="请输入仓库编码" maxlength="64" />
        </el-form-item>
        <el-form-item label="仓库名称" prop="warehouseName">
          <el-input v-model="form.warehouseName" placeholder="请输入仓库名称" maxlength="255" />
        </el-form-item>
        <el-form-item label="仓库位置" prop="location">
          <el-input v-model="form.location" type="textarea" placeholder="请输入仓库位置" />
        </el-form-item>
        <el-form-item label="仓库面积" prop="area">
          <el-input-number v-model="form.area" :min="0" :precision="2" controls-position="right" />
          <span class="ml10">平方米</span>
        </el-form-item>
        <el-form-item label="负责人" prop="charge">
          <el-input v-model="form.charge" placeholder="请输入负责人" />
        </el-form-item>
        <el-form-item label="启用标志" prop="enableFlag">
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
import { listWarehouse, getWarehouse, addWarehouse, updateWarehouse, delWarehouse } from '@/api/mes/wm/warehouse'

export default {
  name: "Warehouse",
  data() {
    return {
      loading: false,
      warehouseList: [],
      title: "",
      open: false,
      queryParams: {
        warehouseCode: null,
        warehouseName: null
      },
      form: {},
      rules: {
        warehouseCode: [
          { required: true, message: "仓库编码不能为空", trigger: "blur" }
        ],
        warehouseName: [
          { required: true, message: "仓库名称不能为空", trigger: "blur" }
        ]
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      listWarehouse(this.queryParams).then(response => {
        this.warehouseList = response.data;
        this.loading = false;
      });
    },
    handleAdd() {
      this.reset();
      this.open = true;
      this.title = "添加仓库";
    },
    handleUpdate(row) {
      this.reset();
      const warehouseId = row.warehouseId;
      getWarehouse(warehouseId).then(response => {
        this.form = response.data;
        this.open = true;
        this.title = "修改仓库";
      });
    },
    submitForm() {
      this.$refs["form"].validate(valid => {
        if (valid) {
          if (this.form.warehouseId != null) {
            updateWarehouse(this.form).then(response => {
              this.$message.success("修改成功");
              this.open = false;
              this.getList();
            });
          } else {
            addWarehouse(this.form).then(response => {
              this.$message.success("新增成功");
              this.open = false;
              this.getList();
            });
          }
        }
      });
    },
    handleDelete(row) {
      this.$confirm('是否确认删除仓库编码为"' + row.warehouseCode + '"的数据项?', "警告", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        return delWarehouse(row.warehouseId);
      }).then(() => {
        this.getList();
        this.$message.success("删除成功");
      });
    },
    handleBarcode(row) {
      // 生成条码
      this.$http.get('/mes/wm/warehouse/barcode/' + row.warehouseId).then(response => {
        this.$message.success("条码生成成功");
      });
    },
    handleQuery() {
      this.getList();
    },
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    },
    reset() {
      this.form = {
        warehouseId: null,
        warehouseCode: null,
        warehouseName: null,
        location: null,
        area: null,
        charge: null,
        enableFlag: "Y",
        remark: null
      };
      this.resetForm("form");
    },
    cancel() {
      this.open = false;
      this.reset();
    }
  }
};
</script>
```

### 6.3 API封装

**文件**: `frontend/src/api/mes/wm/warehouse.js`

```javascript
import request from '@/utils/request'

// 查询仓库列表
export function listWarehouse(query) {
  return request({
    url: '/mes/wm/warehouse/getTreeList',
    method: 'get',
    params: query
  })
}

// 查询仓库详情
export function getWarehouse(warehouseId) {
  return request({
    url: '/mes/wm/warehouse/' + warehouseId,
    method: 'get'
  })
}

// 新增仓库
export function addWarehouse(data) {
  return request({
    url: '/mes/wm/warehouse',
    method: 'post',
    data: data
  })
}

// 修改仓库
export function updateWarehouse(data) {
  return request({
    url: '/mes/wm/warehouse',
    method: 'put',
    data: data
  })
}

// 删除仓库
export function delWarehouse(warehouseId) {
  return request({
    url: '/mes/wm/warehouse/' + warehouseId,
    method: 'delete'
  })
}

// 导出仓库
export function exportWarehouse(query) {
  return request({
    url: '/mes/wm/warehouse/export',
    method: 'post',
    params: query
  })
}
```

---

## 七、性能优化建议

### 7.1 库存并发控制

**问题**: 多个事务同时修改同一库存记录，可能导致数据不一致

**解决方案1**: 数据库行锁

```java
@Transactional
public void updateStock(Long stockId, double quantity) {
    // 使用 FOR UPDATE 锁定记录
    WmMaterialStock stock = wmMaterialStockMapper.selectByIdForUpdate(stockId);
    stock.setQuantityOnhand(stock.getQuantityOnhand() + quantity);
    wmMaterialStockMapper.updateById(stock);
}
```

**对应SQL**:
```sql
SELECT * FROM wm_material_stock
WHERE material_stock_id = #{stockId}
FOR UPDATE;
```

**解决方案2**: Redis分布式锁

```java
@Autowired
private RedisCache redisCache;

public void updateStockWithLock(Long stockId, double quantity) {
    String lockKey = "stock:lock:" + stockId;

    try {
        // 获取锁（30秒超时）
        Boolean locked = redisCache.setCacheObject(lockKey, "1", 30, TimeUnit.SECONDS);
        if (!locked) {
            throw new ServiceException("库存正在被其他用户操作，请稍后重试");
        }

        // 更新库存
        updateStock(stockId, quantity);

    } finally {
        // 释放锁
        redisCache.deleteObject(lockKey);
    }
}
```

### 7.2 库存查询性能优化

**问题**: 汇总查询大量库存记录很慢

**优化方案**: 使用物化视图或定时汇总表

```sql
-- 创建库存汇总表
CREATE TABLE wm_material_stock_summary (
    item_id BIGINT PRIMARY KEY,
    item_code VARCHAR(64),
    item_name VARCHAR(255),
    total_onhand DECIMAL(12,2),
    total_reserved DECIMAL(12,2),
    available_quantity DECIMAL(12,2),
    last_update_time DATETIME
);

-- 定时任务更新汇总表
INSERT INTO wm_material_stock_summary
SELECT
    item_id,
    MAX(item_code),
    MAX(item_name),
    SUM(quantity_onhand),
    SUM(quantity_reserved),
    SUM(quantity_onhand - quantity_reserved),
    NOW()
FROM wm_material_stock
GROUP BY item_id
ON DUPLICATE KEY UPDATE
    total_onhand = VALUES(total_onhand),
    total_reserved = VALUES(total_reserved),
    available_quantity = VALUES(available_quantity),
    last_update_time = VALUES(last_update_time);
```

### 7.3 批次号性能优化

**问题**: 按批次号查询慢

**优化**: 添加批次号索引

```sql
CREATE INDEX idx_batch_code ON wm_material_stock(batch_code);
```

---

## 八、常见问题与解决方案

### 8.1 库存负数问题

**问题**: 出库时可能出现库存负数

**解决方案**: 添加库存检查

```java
public void checkStockAvailable(Long stockId, double quantity) {
    WmMaterialStock stock = wmMaterialStockMapper.selectById(stockId);

    double available = stock.getQuantityOnhand() - stock.getQuantityReserved();
    if (available < quantity) {
        throw new ServiceException(
            String.format("库存不足！物料[%s]可用量%.2f，需要%.2f",
                stock.getItemName(), available, quantity)
        );
    }
}
```

### 8.2 线边库库存混乱

**问题**: 不同工单的物料混在一起

**解决方案**: 严格按工单隔离

```sql
-- 查询某工单的线边库库存
SELECT * FROM wm_material_stock
WHERE workorder_id = #{workorderId}
  AND warehouse_code = 'VIRTUAL_WH';

-- 插入线边库库存时必须指定工单
INSERT INTO wm_material_stock (item_id, warehouse_id, workorder_id, quantity_onhand, ...)
VALUES (#{itemId}, #{warehouseId}, #{workorderId}, #{quantity}, ...);
```

### 8.3 批次号管理混乱

**问题**: 批次号命名不规范

**解决方案**: 统一批次号生成规则

```java
/**
 * 生成批次号: BATCH-yyyyMMdd-0001
 */
public String generateBatchCode() {
    String dateStr = DateUtil.format(new Date(), "yyyyMMdd");
    String prefix = "BATCH-" + dateStr + "-";

    // 查询当天最大批次号
    String maxBatchCode = wmMaterialStockMapper.selectMaxBatchCode(prefix);

    int serialNo = 1;
    if (StringUtils.isNotEmpty(maxBatchCode)) {
        String serialStr = maxBatchCode.substring(prefix.length());
        serialNo = Integer.parseInt(serialStr) + 1;
    }

    return prefix + String.format("%04d", serialNo);
}
```

---

## 九、测试建议

### 9.1 单元测试

**测试重点**:
1. 库存更新逻辑
2. 库存锁定机制
3. FIFO算法
4. 批次号生成

```java
@Test
public void testStockUpdate() {
    // 准备测试数据
    Long stockId = 1L;
    double quantity = 100.0;

    // 执行更新
    WmMaterialStock stock = wmMaterialStockService.selectById(stockId);
    double oldQuantity = stock.getQuantityOnhand();

    wmMaterialStockService.updateStock(stockId, quantity);

    // 验证结果
    stock = wmMaterialStockService.selectById(stockId);
    Assert.assertEquals(oldQuantity + quantity, stock.getQuantityOnhand(), 0.01);
}
```

### 9.2 并发测试

**测试场景**: 100个线程同时对同一库存记录进行出库操作

```java
@Test
public void testConcurrentStockUpdate() throws InterruptedException {
    int threadCount = 100;
    CountDownLatch latch = new CountDownLatch(threadCount);

    for (int i = 0; i < threadCount; i++) {
        new Thread(() -> {
            try {
                wmMaterialStockService.updateStock(1L, -10.0);
            } finally {
                latch.countDown();
            }
        }).start();
    }

    latch.await();

    // 验证库存准确性
    WmMaterialStock stock = wmMaterialStockService.selectById(1L);
    // 预期：初始库存 - (100 * 10) = 最终库存
}
```

---

## 十、总结

### 10.1 Phase 3 成果

✅ **已完成**:
- 仓库三级结构管理（仓库-库位-库区）
- 库存现有量管理（现有量、预留量）
- 库存查询统计（多维度查询）
- 线边库设计（虚拟仓库+工单隔离）
- 库存事务管理（完整的事务记录）
- 仓库管理接口完善（✅ 新增/修改/导出/条码）

✅ **技术亮点**:
- 三级仓储结构，灵活适配不同规模
- 现有量和预留量分离，精确库存控制
- 完整的事务记录，库存可追溯
- 线边库设计支持生产过程管理
- 支持批次号、先进先出（FIFO）
- 并发控制确保数据一致性

✅ **质量保证**:
- 完善的数据校验和唯一性检查
- 级联删除控制，防止数据孤岛
- 数据库索引优化，查询性能良好
- 支持库存锁定和冻结功能

### 10.2 Phase 4 准备

**下一阶段目标**: 业务流程核心（第8-11周）

需要实现的功能：
- **生产流程配置**: 工序设置、工艺流程配置、生产工单管理
- **仓储业务流程**: 采购入库单、供应商退货单、生产领料单、产成品入库单、销售出库单、销售退货单

**依赖关系**:
- 仓储业务依赖仓储基础（Phase 3）
- 生产工单依赖主数据（Phase 2）
- 生产领料依赖物料BOM

**关键技术点**:
- 单据审批流程
- 库存事务处理
- 工单与仓储的联调

---

**文档编制人**: Claude
**审核状态**: 待审核
**最后更新**: 2025-11-27

---

**版权说明**: 本文档为MES项目内部技术文档，仅供团队成员使用。
