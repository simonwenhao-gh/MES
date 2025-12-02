# MES系统 Phase 2 核心主数据 - 完整技术文档

## 文档信息

- **文档版本**: v1.0
- **编写日期**: 2025-11-27
- **适用对象**: 开发团队全体成员
- **项目版本**: 3.8.2
- **开发周期**: 第3-5周

---

## 一、Phase 2 完成情况总览

### 1.1 实施目标

Phase 2 的目标是建立MES系统的**核心主数据体系**，为生产管理和仓储管理提供完整的基础数据支撑。

### 1.2 完成状态

| 序号 | 任务 | 负责人 | 完成状态 | 说明 |
|------|------|--------|---------|------|
| 1 | 计量单位管理 | Person A | ✅ 已完成 | 支持主单位和辅助单位，含换算率 |
| 2 | 物料产品分类 | Person A | ✅ 已完成 | 树形结构，支持无限层级 |
| 3 | 物料产品管理（含BOM） | Person A | ✅ 已完成 | 完整的物料体系+BOM关系管理 |
| 4 | 供应商/客户管理 | Person A | ✅ 已完成 | 供应商和客户信息管理 |
| 5 | 车间/工作站设置 | Person A | ✅ 已完成 | 车间-工作站二级结构 |

**里程碑达成**: ✅ BOM结构完成，物料体系建立，主数据基础夯实

---

## 二、核心主数据架构

### 2.1 主数据模块关系图

```
┌─────────────────────────────────────────────────────────┐
│                     核心主数据体系                        │
│                                                           │
│  ┌──────────────┐         ┌──────────────┐              │
│  │ 计量单位管理  │────────▶│  物料分类    │              │
│  │ UnitMeasure  │         │  ItemType    │              │
│  └──────────────┘         └──────┬───────┘              │
│         │                         │                      │
│         │                         ▼                      │
│         │                ┌──────────────┐               │
│         └───────────────▶│  物料产品    │               │
│                          │  Item        │               │
│                          └──────┬───────┘               │
│                                 │                        │
│                                 ▼                        │
│                          ┌──────────────┐               │
│                          │  产品BOM     │               │
│                          │  ProductBom  │               │
│                          └──────────────┘               │
│                                                          │
│  ┌──────────────┐         ┌──────────────┐            │
│  │  供应商管理   │         │  客户管理    │            │
│  │  Vendor      │         │  Client      │            │
│  └──────────────┘         └──────────────┘            │
│                                                         │
│  ┌──────────────┐         ┌──────────────┐           │
│  │  车间管理    │────────▶│  工作站管理  │           │
│  │  Workshop    │         │  Workstation │           │
│  └──────────────┘         └──────────────┘           │
└─────────────────────────────────────────────────────────┘
```

### 2.2 数据表结构概览

| 表名 | 中文名 | 行数 | 说明 |
|------|--------|------|------|
| md_unit_measure | 计量单位表 | 7 | 单位及换算关系 |
| md_item_type | 物料分类表 | - | 树形结构 |
| md_item | 物料产品表 | 4 | 物料和产品信息 |
| md_product_bom | 产品BOM表 | - | BOM组成关系 |
| md_product_sip | 产品SIP表 | - | 标准检验程序 |
| md_product_sop | 产品SOP表 | - | 标准作业程序 |
| md_vendor | 供应商表 | - | 供应商信息 |
| md_client | 客户表 | - | 客户信息 |
| md_workshop | 车间表 | - | 车间信息 |
| md_workstation | 工作站表 | - | 工作站信息 |
| md_workstation_machine | 工作站设备表 | - | 工作站设备关联 |
| md_workstation_worker | 工作站人员表 | - | 工作站人员关联 |
| md_workstation_tool | 工作站工装表 | - | 工作站工装关联 |

---

## 三、功能模块详解

### 3.1 计量单位管理

#### 3.1.1 功能说明

计量单位管理是主数据的基础模块，支持主单位和辅助单位的管理，以及单位之间的换算关系。

**业务场景**：
- 采购以"箱"为单位，生产以"个"为单位
- 1箱 = 100个（换算率100）
- 系统自动进行单位换算

#### 3.1.2 数据库表结构

**表名**: `md_unit_measure`

| 字段 | 类型 | 说明 |
|------|------|------|
| measure_id | bigint | 主键 |
| measure_code | varchar(64) | 单位编码 |
| measure_name | varchar(255) | 单位名称 |
| **primary_flag** | char(1) | 是否主单位（Y/N）|
| **primary_id** | bigint | 主单位ID（外键）|
| **change_rate** | double(12,4) | 换算率 |
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.1.3 数据示例

| 单位ID | 单位编码 | 单位名称 | 是否主单位 | 主单位ID | 换算率 |
|--------|---------|---------|-----------|---------|--------|
| 1 | PCS | 个 | Y | NULL | NULL |
| 2 | BOX | 箱 | N | 1 | 100.0000 |
| 3 | KG | 千克 | Y | NULL | NULL |
| 4 | G | 克 | N | 3 | 0.001 |

**换算逻辑**：
- 主单位（primary_flag='Y'）: 基准单位，primary_id和change_rate为空
- 辅助单位（primary_flag='N'）: 需要关联主单位，并设置换算率
- 换算公式: `辅助单位数量 × 换算率 = 主单位数量`
- 示例: 5箱 × 100 = 500个

#### 3.1.4 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/MdUnitMeasureController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询单位列表 | GET | /mes/md/unitmeasure/list | 分页查询 |
| 查询单位详情 | GET | /mes/md/unitmeasure/{measureId} | 根据ID查询 |
| 新增单位 | POST | /mes/md/unitmeasure | 创建单位 |
| 修改单位 | PUT | /mes/md/unitmeasure | 更新单位 |
| 删除单位 | DELETE | /mes/md/unitmeasure/{measureIds} | 批量删除 |
| 导出单位 | POST | /mes/md/unitmeasure/export | 导出Excel |

#### 3.1.5 使用示例

**前端调用**:
```javascript
// 查询单位列表（带单位换算）
this.$http.get('/mes/md/unitmeasure/list', {
  params: {
    measureName: '箱',
    pageNum: 1,
    pageSize: 10
  }
}).then(response => {
  this.unitList = response.rows;
});

// 新增辅助单位
this.$http.post('/mes/md/unitmeasure', {
  measureCode: 'BOX',
  measureName: '箱',
  primaryFlag: 'N',
  primaryId: 1,  // 主单位ID
  changeRate: 100,  // 1箱=100个
  enableFlag: 'Y'
}).then(response => {
  this.$message.success('添加成功');
});
```

---

### 3.2 物料产品分类

#### 3.2.1 功能说明

物料产品分类采用**树形结构**，支持无限层级分类，便于物料的分类管理和统计分析。

**分类类型**：
- **ITEM**: 物料（原材料、半成品等）
- **PRODUCT**: 产品（成品）
- **ITEM&PRODUCT**: 混合类型

#### 3.2.2 数据库表结构

**表名**: `md_item_type`

| 字段 | 类型 | 说明 |
|------|------|------|
| item_type_id | bigint | 主键 |
| item_type_code | varchar(64) | 分类编码（自动生成）|
| item_type_name | varchar(255) | 分类名称 |
| **parent_type_id** | bigint | 父分类ID |
| **ancestors** | varchar(255) | 祖级列表（路径）|
| **item_or_product** | varchar(20) | 分类类型 |
| order_num | int | 显示顺序 |
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.2.3 树形结构设计

**路径枚举法（ancestors字段）**：

```
分类ID=1, 名称=原材料, ancestors=0
├── 分类ID=11, 名称=电子元件, ancestors=0,1
│   ├── 分类ID=111, 名称=电阻, ancestors=0,1,11
│   └── 分类ID=112, 名称=电容, ancestors=0,1,11
└── 分类ID=12, 名称=五金件, ancestors=0,1
    ├── 分类ID=121, 名称=螺丝, ancestors=0,1,12
    └── 分类ID=122, 名称=螺母, ancestors=0,1,12
```

**优点**：
- ✅ 查询效率高，直接通过ancestors字段定位
- ✅ 支持快速查询所有子节点：`WHERE ancestors LIKE '0,1,%'`
- ✅ 支持快速查询路径：直接读取ancestors

#### 3.2.4 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/ItemTypeController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询分类树 | GET | /mes/md/itemtype/list | 树形列表 |
| 查询分类详情 | GET | /mes/md/itemtype/{itemTypeId} | 根据ID查询 |
| 新增分类 | POST | /mes/md/itemtype | 创建分类 |
| 修改分类 | PUT | /mes/md/itemtype | 更新分类 |
| 删除分类 | DELETE | /mes/md/itemtype/{itemTypeIds} | 删除分类 |
| 查询下拉树 | GET | /mes/md/itemtype/treeselect | 下拉树选择器 |

#### 3.2.5 编码规则关联

分类编码使用**编码规则引擎**自动生成：

```java
// 创建分类时自动生成编码
String itemTypeCode = autoCodeUtil.genSerialCode("ITEM_TYPE_CODE", null);
itemType.setItemTypeCode(itemTypeCode);
```

**编码示例**: `IT-20251127-0001`

#### 3.2.6 前端使用示例

**树形选择器**:
```vue
<template>
  <el-tree-select
    v-model="form.itemTypeId"
    :data="itemTypeOptions"
    :props="{ value: 'itemTypeId', label: 'itemTypeName', children: 'children' }"
    placeholder="请选择物料分类"
  />
</template>

<script>
export default {
  data() {
    return {
      itemTypeOptions: []
    };
  },
  methods: {
    getItemTypeTree() {
      this.$http.get('/mes/md/itemtype/treeselect').then(response => {
        this.itemTypeOptions = response.data;
      });
    }
  }
};
</script>
```

---

### 3.3 物料产品管理

#### 3.3.1 功能说明

物料产品管理是MES系统的核心主数据，统一管理物料（原材料、半成品）和产品（成品）信息。

**物料类型**：
- **ITEM**: 物料（采购物料、原材料）
- **PRODUCT**: 产品（生产产出的成品）
- **SEMI_PRODUCT**: 半成品

#### 3.3.2 数据库表结构

**表名**: `md_item`

| 字段 | 类型 | 说明 |
|------|------|------|
| item_id | bigint | 主键 |
| item_code | varchar(64) | 物料编码（唯一）|
| item_name | varchar(255) | 物料名称 |
| specification | varchar(500) | 规格型号 |
| **unit_of_measure** | varchar(64) | 主单位 |
| unit_name | varchar(64) | 单位名称 |
| **item_or_product** | varchar(20) | 物料类型 |
| **item_type_id** | bigint | 分类ID（外键）|
| item_type_code | varchar(64) | 分类编码 |
| item_type_name | varchar(255) | 分类名称 |
| enable_flag | char(1) | 启用标志 |
| **safe_stock_flag** | char(1) | 安全库存标志 |
| **min_stock** | double(12,4) | 最小库存 |
| **max_stock** | double(12,4) | 最大库存 |
| **high_value** | char(10) | 是否高值物料 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.3.3 安全库存管理

**安全库存预警机制**：

```java
// 库存预警逻辑
if (item.getSafeStockFlag().equals("Y")) {
    double currentStock = getCurrentStock(item.getItemId());

    if (currentStock < item.getMinStock()) {
        // 触发库存不足预警
        sendStockWarning(item, "库存不足");
    } else if (currentStock > item.getMaxStock()) {
        // 触发库存超量预警
        sendStockWarning(item, "库存超量");
    }
}
```

#### 3.3.4 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/MdItemController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询物料列表 | GET | /mes/md/mditem/list | 分页查询 |
| 查询物料详情 | GET | /mes/md/mditem/{itemId} | 根据ID查询 |
| 新增物料 | POST | /mes/md/mditem | 创建物料 |
| 修改物料 | PUT | /mes/md/mditem | 更新物料 |
| 删除物料 | DELETE | /mes/md/mditem/{itemIds} | 批量删除 |
| 导出物料 | POST | /mes/md/mditem/export | 导出Excel |
| 导入物料 | POST | /mes/md/mditem/importData | 从Excel导入 |
| 下载模板 | POST | /mes/md/mditem/importTemplate | 下载导入模板 |
| 生成条码 | GET | /mes/md/mditem/barcode/{itemId} | 生成物料条码 |

#### 3.3.5 Excel批量导入导出

**导入功能**:

系统支持通过Excel批量导入物料数据，提高数据录入效率。

```java
@Log(title = "物料管理", businessType = BusinessType.IMPORT)
@PreAuthorize("@ss.hasPermi('mes:md:mditem:import')")
@PostMapping("/importData")
public AjaxResult importData(MultipartFile file, boolean updateSupport) throws Exception {
    ExcelUtil<MdItem> util = new ExcelUtil<>(MdItem.class);
    List<MdItem> mdItemList = util.importExcel(file.getInputStream());
    String operName = getUsername();
    String message = mdItemService.importItem(mdItemList, updateSupport, operName);
    return AjaxResult.success(message);
}
```

**导入步骤**：
1. 下载导入模板（/importTemplate接口）
2. 填写物料数据
3. 上传Excel文件
4. 系统自动校验并导入
5. 返回导入结果（成功数、失败数、错误信息）

**导出功能**:

```java
@PreAuthorize("@ss.hasPermi('mes:md:mditem:export')")
@Log(title = "物料管理", businessType = BusinessType.EXPORT)
@PostMapping("/export")
public void export(HttpServletResponse response, MdItem mdItem) {
    List<MdItem> list = mdItemService.getExportList(mdItem);
    ExcelUtil<MdItem> util = new ExcelUtil<>(MdItem.class);
    util.exportExcel(response, list, "物料产品数据");
}
```

#### 3.3.6 条码生成功能

系统集成了条码生成功能，支持为每个物料生成唯一条码：

```java
@GetMapping("/barcode/{itemId}")
public void generateBarcode(@PathVariable Long itemId, HttpServletResponse response) {
    MdItem item = mdItemService.selectMdItemById(itemId);
    barcodeUtil.generateBarcode(item.getItemCode(), response);
}
```

**条码格式**：Code128（支持数字和字母）

---

### 3.4 产品BOM管理

#### 3.4.1 功能说明

BOM（Bill of Materials，物料清单）定义了产品的组成结构，是生产管理的核心数据。

**BOM类型**：
- **单层BOM**: 只定义直接组成部分
- **多层BOM**: 支持递归查询完整的物料清单

#### 3.4.2 数据库表结构

**表名**: `md_product_bom`

| 字段 | 类型 | 说明 |
|------|------|------|
| bom_id | bigint | 主键 |
| **item_id** | bigint | 产品ID（父项）|
| **bom_item_id** | bigint | 组成物料ID（子项）|
| bom_item_code | varchar(64) | 组成物料编码 |
| bom_item_name | varchar(255) | 组成物料名称 |
| bom_item_spec | varchar(500) | 组成物料规格 |
| unit_of_measure | varchar(64) | 单位 |
| item_or_product | varchar(20) | 物料类型 |
| **quantity** | double(12,4) | 用量 |
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.4.3 BOM结构示例

**产品**: 手机（item_id=1001）

| BOM_ID | 产品ID | 组成物料ID | 组成物料名称 | 用量 | 单位 |
|--------|--------|-----------|-------------|------|------|
| 1 | 1001 | 2001 | 手机屏幕 | 1 | 个 |
| 2 | 1001 | 2002 | 手机电池 | 1 | 个 |
| 3 | 1001 | 2003 | 手机壳 | 1 | 个 |
| 4 | 1001 | 2004 | 螺丝 | 8 | 个 |

**多层BOM示例**：

```
手机 (1001)
├── 手机屏幕 (2001) × 1个
│   ├── 液晶面板 (3001) × 1个
│   ├── 触摸玻璃 (3002) × 1个
│   └── 排线 (3003) × 2个
├── 手机电池 (2002) × 1个
│   ├── 电芯 (3004) × 1个
│   └── 保护板 (3005) × 1个
├── 手机壳 (2003) × 1个
└── 螺丝 (2004) × 8个
```

#### 3.4.4 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/MdProductBomController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询BOM列表 | GET | /mes/md/productbom/list | 分页查询 |
| 查询BOM详情 | GET | /mes/md/productbom/{bomId} | 根据ID查询 |
| 查询产品BOM | GET | /mes/md/productbom/item/{itemId} | 查询某产品的所有BOM |
| 新增BOM | POST | /mes/md/productbom | 添加BOM组成 |
| 修改BOM | PUT | /mes/md/productbom | 更新BOM |
| 删除BOM | DELETE | /mes/md/productbom/{bomIds} | 批量删除 |

#### 3.4.5 BOM查询优化

**单层BOM查询**:
```sql
SELECT * FROM md_product_bom
WHERE item_id = #{itemId}
AND enable_flag = 'Y'
ORDER BY bom_id
```

**多层BOM查询（递归）**:

虽然当前使用的是简单的单层BOM表结构，但可以通过应用层递归查询实现多层BOM：

```java
public List<BomTreeNode> getBomTree(Long itemId) {
    // 1. 查询第一层BOM
    List<MdProductBom> firstLevel = mdProductBomMapper.selectByItemId(itemId);

    // 2. 递归查询每个组成物料的BOM
    List<BomTreeNode> tree = new ArrayList<>();
    for (MdProductBom bom : firstLevel) {
        BomTreeNode node = new BomTreeNode();
        node.setBomInfo(bom);

        // 递归查询子BOM
        if (isProduct(bom.getBomItemId())) {
            node.setChildren(getBomTree(bom.getBomItemId()));
        }
        tree.add(node);
    }
    return tree;
}
```

**性能优化建议**（供后续优化参考）：
- 使用缓存减少递归查询次数
- 限制BOM层级深度（如最多10层）
- 使用闭包表优化多层BOM查询

---

### 3.5 供应商管理

#### 3.5.1 功能说明

供应商管理模块用于维护供应商基本信息、联系方式、评级等数据，支撑采购业务。

#### 3.5.2 数据库表结构

**表名**: `md_vendor`

| 字段 | 类型 | 说明 |
|------|------|------|
| vendor_id | bigint | 主键 |
| vendor_code | varchar(64) | 供应商编码 |
| vendor_name | varchar(255) | 供应商名称 |
| vendor_nick | varchar(255) | 简称 |
| vendor_en | varchar(255) | 英文名 |
| vendor_des | varchar(500) | 描述 |
| vendor_logo | varchar(255) | Logo图片 |
| **vendor_level** | varchar(64) | 供应商等级 |
| **vendor_score** | int | 供应商评分 |
| address | varchar(500) | 地址 |
| website | varchar(255) | 网站 |
| email | varchar(255) | 邮箱 |
| tel | varchar(64) | 电话 |
| **contact1** | varchar(64) | 主联系人 |
| **contact1_tel** | varchar(64) | 主联系人电话 |
| **contact1_email** | varchar(255) | 主联系人邮箱 |
| contact2 | varchar(64) | 次联系人 |
| contact2_tel | varchar(64) | 次联系人电话 |
| contact2_email | varchar(255) | 次联系人邮箱 |
| **credit_code** | varchar(64) | 统一社会信用代码 |
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.5.3 供应商等级体系

| 等级 | 说明 | 评分范围 |
|------|------|---------|
| A级 | 战略合作伙伴 | 90-100分 |
| B级 | 优质供应商 | 80-89分 |
| C级 | 合格供应商 | 70-79分 |
| D级 | 待改进供应商 | 60-69分 |
| E级 | 不合格供应商 | <60分 |

**评分维度**（供后续优化参考）：
- 质量表现（40%）
- 交付及时性（30%）
- 价格竞争力（15%）
- 服务响应（15%）

#### 3.5.4 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/MdVendorController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询供应商列表 | GET | /mes/md/mdvendor/list | 分页查询 |
| 查询供应商详情 | GET | /mes/md/mdvendor/{vendorId} | 根据ID查询 |
| 新增供应商 | POST | /mes/md/mdvendor | 创建供应商 |
| 修改供应商 | PUT | /mes/md/mdvendor | 更新供应商 |
| 删除供应商 | DELETE | /mes/md/mdvendor/{vendorIds} | 批量删除 |
| 导出供应商 | POST | /mes/md/mdvendor/export | 导出Excel |
| 导入供应商 | POST | /mes/md/mdvendor/importData | 从Excel导入 |

---

### 3.6 客户管理

#### 3.6.1 功能说明

客户管理模块用于维护客户基本信息，支撑销售业务和售后服务。

#### 3.6.2 数据库表结构

**表名**: `md_client`

表结构与供应商表类似，主要字段包括：

| 字段 | 类型 | 说明 |
|------|------|------|
| client_id | bigint | 主键 |
| client_code | varchar(64) | 客户编码 |
| client_name | varchar(255) | 客户名称 |
| client_nick | varchar(255) | 简称 |
| client_en | varchar(255) | 英文名 |
| client_des | varchar(500) | 描述 |
| client_logo | varchar(255) | Logo图片 |
| client_type | varchar(64) | 客户类型 |
| address | varchar(500) | 地址 |
| website | varchar(255) | 网站 |
| email | varchar(255) | 邮箱 |
| tel | varchar(64) | 电话 |
| contact1/contact1_tel/contact1_email | - | 主联系人信息 |
| contact2/contact2_tel/contact2_email | - | 次联系人信息 |
| credit_code | varchar(64) | 统一社会信用代码 |
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.6.3 客户类型

| 类型 | 说明 |
|------|------|
| DIRECT | 直接客户 |
| DISTRIBUTOR | 经销商 |
| RETAILER | 零售商 |
| END_USER | 最终用户 |
| OEM | OEM客户 |

#### 3.6.4 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/MdClientController.java`

接口设计与供应商管理类似，提供完整的CRUD操作和导入导出功能。

---

### 3.7 车间管理

#### 3.7.1 功能说明

车间是生产场所的基本单位，包含多个工作站。车间-工作站构成生产现场的二级管理结构。

#### 3.7.2 数据库表结构

**表名**: `md_workshop`

| 字段 | 类型 | 说明 |
|------|------|------|
| workshop_id | bigint | 主键 |
| workshop_code | varchar(64) | 车间编码 |
| workshop_name | varchar(255) | 车间名称 |
| **area** | double(12,2) | 车间面积（平方米）|
| **charge** | varchar(64) | 负责人 |
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.7.3 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/MdWorkshopController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询车间列表 | GET | /mes/md/mdworkshop/list | 分页查询 |
| 查询车间详情 | GET | /mes/md/mdworkshop/{workshopId} | 根据ID查询 |
| 新增车间 | POST | /mes/md/mdworkshop | 创建车间 |
| 修改车间 | PUT | /mes/md/mdworkshop | 更新车间 |
| 删除车间 | DELETE | /mes/md/mdworkshop/{workshopIds} | 批量删除 |

---

### 3.8 工作站管理

#### 3.8.1 功能说明

工作站是生产作业的基本单元，关联设备、人员和工装，是排产和报工的基础。

#### 3.8.2 数据库表结构

**表名**: `md_workstation`

| 字段 | 类型 | 说明 |
|------|------|------|
| workstation_id | bigint | 主键 |
| workstation_code | varchar(64) | 工作站编码 |
| workstation_name | varchar(255) | 工作站名称 |
| **workshop_id** | bigint | 所属车间ID（外键）|
| workshop_code | varchar(64) | 车间编码 |
| workshop_name | varchar(255) | 车间名称 |
| **process_id** | bigint | 对应工序ID |
| **area** | double(12,2) | 面积 |
| **charge** | varchar(64) | 负责人 |
| enable_flag | char(1) | 启用标志 |
| remark | varchar(500) | 备注 |
| attr1-4 | - | 扩展字段 |
| create_by/time | - | 创建信息 |
| update_by/time | - | 更新信息 |

#### 3.8.3 工作站关联表

**1. 工作站-设备关联表（md_workstation_machine）**

| 字段 | 说明 |
|------|------|
| record_id | 主键 |
| workstation_id | 工作站ID |
| machinery_id | 设备ID |
| machinery_code | 设备编码 |
| machinery_name | 设备名称 |

**2. 工作站-人员关联表（md_workstation_worker）**

| 字段 | 说明 |
|------|------|
| record_id | 主键 |
| workstation_id | 工作站ID |
| user_id | 人员ID |
| user_name | 人员姓名 |
| post | 岗位 |

**3. 工作站-工装关联表（md_workstation_tool）**

| 字段 | 说明 |
|------|------|
| record_id | 主键 |
| workstation_id | 工作站ID |
| tool_id | 工装ID |
| tool_code | 工装编码 |
| tool_name | 工装名称 |
| quantity | 数量 |

#### 3.8.4 工作站配置示例

```
车间：装配车间
├── 工作站1：手机组装线A
│   ├── 设备：自动贴片机×2、测试台×1
│   ├── 人员：张三（组长）、李四（操作工）
│   └── 工装：组装夹具×5、测试治具×2
│
├── 工作站2：手机组装线B
│   ├── 设备：自动贴片机×2、测试台×1
│   ├── 人员：王五（组长）、赵六（操作工）
│   └── 工装：组装夹具×5、测试治具×2
```

#### 3.8.5 核心API接口

**Controller文件**: `ktg-mes/src/main/java/com/ktg/mes/md/controller/MdWorkstationController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询工作站列表 | GET | /mes/md/mdworkstation/list | 分页查询 |
| 查询工作站详情 | GET | /mes/md/mdworkstation/{workstationId} | 根据ID查询 |
| 新增工作站 | POST | /mes/md/mdworkstation | 创建工作站 |
| 修改工作站 | PUT | /mes/md/mdworkstation | 更新工作站 |
| 删除工作站 | DELETE | /mes/md/mdworkstation/{workstationIds} | 批量删除 |
| 配置设备 | POST | /mes/md/mdworkstation/machine | 关联设备 |
| 配置人员 | POST | /mes/md/mdworkstation/worker | 关联人员 |
| 配置工装 | POST | /mes/md/mdworkstation/tool | 关联工装 |

---

## 四、数据初始化与示例

### 4.1 计量单位初始化数据

系统已预置常用计量单位：

```sql
-- 查看已有计量单位
SELECT measure_id, measure_code, measure_name, primary_flag, change_rate
FROM md_unit_measure;

-- 示例数据
-- 1  PCS   个      Y    NULL
-- 2  KG    千克    Y    NULL
-- 3  M     米      Y    NULL
-- 4  L     升      Y    NULL
-- 5  BOX   箱      N    100.0000 (主单位=个)
-- 6  G     克      N    0.0010 (主单位=千克)
-- 7  CM    厘米    N    0.0100 (主单位=米)
```

### 4.2 物料分类示例数据

```sql
-- 建议的分类结构
INSERT INTO md_item_type (item_type_code, item_type_name, parent_type_id, ancestors, item_or_product, order_num, enable_flag)
VALUES
('IT-001', '原材料', 0, '0', 'ITEM', 1, 'Y'),
('IT-002', '半成品', 0, '0', 'ITEM', 2, 'Y'),
('IT-003', '成品', 0, '0', 'PRODUCT', 3, 'Y'),
('IT-001-01', '电子元件', 1, '0,1', 'ITEM', 1, 'Y'),
('IT-001-02', '五金件', 1, '0,1', 'ITEM', 2, 'Y');
```

### 4.3 物料产品示例数据

```sql
-- 示例：手机产品及组成物料
-- 成品：手机
INSERT INTO md_item (item_code, item_name, specification, unit_of_measure, item_or_product, item_type_id, enable_flag, safe_stock_flag, min_stock, max_stock)
VALUES
('PROD-001', 'XPhone 手机', '6.5寸屏，128GB', 'PCS', 'PRODUCT', 3, 'Y', 'Y', 50, 500);

-- 半成品/物料
INSERT INTO md_item (item_code, item_name, specification, unit_of_measure, item_or_product, item_type_id, enable_flag)
VALUES
('ITEM-001', '手机屏幕', '6.5寸 OLED', 'PCS', 'ITEM', 4, 'Y'),
('ITEM-002', '手机电池', '4000mAh', 'PCS', 'ITEM', 4, 'Y'),
('ITEM-003', '手机壳', '铝合金', 'PCS', 'ITEM', 5, 'Y'),
('ITEM-004', '螺丝', 'M2×5', 'PCS', 'ITEM', 5, 'Y');
```

### 4.4 BOM关系示例数据

```sql
-- 手机的BOM组成
INSERT INTO md_product_bom (item_id, bom_item_id, bom_item_code, bom_item_name, unit_of_measure, item_or_product, quantity, enable_flag)
VALUES
(1, 2, 'ITEM-001', '手机屏幕', 'PCS', 'ITEM', 1.0000, 'Y'),
(1, 3, 'ITEM-002', '手机电池', 'PCS', 'ITEM', 1.0000, 'Y'),
(1, 4, 'ITEM-003', '手机壳', 'PCS', 'ITEM', 1.0000, 'Y'),
(1, 5, 'ITEM-004', '螺丝', 'PCS', 'ITEM', 8.0000, 'Y');
```

---

## 五、前端集成说明

### 5.1 前端目录结构

```
frontend/src/views/mes/md/
├── unitmeasure/          # 计量单位管理
│   └── index.vue
├── itemtype/             # 物料分类管理
│   └── index.vue
├── item/                 # 物料产品管理
│   ├── index.vue
│   └── bom.vue          # BOM管理页面
├── vendor/              # 供应商管理
│   └── index.vue
├── client/              # 客户管理
│   └── index.vue
├── workshop/            # 车间管理
│   └── index.vue
└── workstation/         # 工作站管理
    └── index.vue
```

### 5.2 API请求示例

**前端API封装**: `frontend/src/api/mes/md/item.js`

```javascript
import request from '@/utils/request'

// 查询物料列表
export function listItem(query) {
  return request({
    url: '/mes/md/mditem/list',
    method: 'get',
    params: query
  })
}

// 查询物料详情
export function getItem(itemId) {
  return request({
    url: '/mes/md/mditem/' + itemId,
    method: 'get'
  })
}

// 新增物料
export function addItem(data) {
  return request({
    url: '/mes/md/mditem',
    method: 'post',
    data: data
  })
}

// 修改物料
export function updateItem(data) {
  return request({
    url: '/mes/md/mditem',
    method: 'put',
    data: data
  })
}

// 删除物料
export function delItem(itemIds) {
  return request({
    url: '/mes/md/mditem/' + itemIds,
    method: 'delete'
  })
}

// 导出物料
export function exportItem(query) {
  return request({
    url: '/mes/md/mditem/export',
    method: 'post',
    params: query
  })
}

// 查询物料BOM
export function getItemBom(itemId) {
  return request({
    url: '/mes/md/productbom/item/' + itemId,
    method: 'get'
  })
}
```

### 5.3 页面组件示例

**物料列表页面**: `frontend/src/views/mes/md/item/index.vue`

```vue
<template>
  <div class="app-container">
    <!-- 搜索区域 -->
    <el-form :model="queryParams" ref="queryForm" :inline="true">
      <el-form-item label="物料编码" prop="itemCode">
        <el-input v-model="queryParams.itemCode" placeholder="请输入物料编码" clearable />
      </el-form-item>
      <el-form-item label="物料名称" prop="itemName">
        <el-input v-model="queryParams.itemName" placeholder="请输入物料名称" clearable />
      </el-form-item>
      <el-form-item label="物料类型" prop="itemOrProduct">
        <el-select v-model="queryParams.itemOrProduct" placeholder="请选择">
          <el-option label="物料" value="ITEM" />
          <el-option label="产品" value="PRODUCT" />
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
          v-hasPermi="['mes:md:mditem:add']"
        >新增</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="success"
          icon="el-icon-download"
          @click="handleExport"
          v-hasPermi="['mes:md:mditem:export']"
        >导出</el-button>
      </el-col>
      <el-col :span="1.5">
        <el-button
          type="warning"
          icon="el-icon-upload2"
          @click="handleImport"
          v-hasPermi="['mes:md:mditem:import']"
        >导入</el-button>
      </el-col>
    </el-row>

    <!-- 数据表格 -->
    <el-table v-loading="loading" :data="itemList">
      <el-table-column label="物料编码" prop="itemCode" width="150" />
      <el-table-column label="物料名称" prop="itemName" width="200" />
      <el-table-column label="规格型号" prop="specification" width="200" />
      <el-table-column label="计量单位" prop="unitName" width="100" />
      <el-table-column label="物料类型" prop="itemOrProduct" width="100">
        <template slot-scope="scope">
          <dict-tag :options="dict.type.mes_item_type" :value="scope.row.itemOrProduct" />
        </template>
      </el-table-column>
      <el-table-column label="分类" prop="itemTypeName" width="150" />
      <el-table-column label="安全库存" prop="safeStockFlag" width="100" align="center">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.safeStockFlag === 'Y'" type="success">是</el-tag>
          <el-tag v-else type="info">否</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['mes:md:mditem:edit']"
          >修改</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['mes:md:mditem:remove']"
          >删除</el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-document"
            @click="handleBom(scope.row)"
          >BOM</el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 分页 -->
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
import { listItem, getItem, addItem, updateItem, delItem, exportItem } from '@/api/mes/md/item'

export default {
  name: "MdItem",
  dicts: ['mes_item_type'],
  data() {
    return {
      loading: false,
      itemList: [],
      total: 0,
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        itemCode: null,
        itemName: null,
        itemOrProduct: null
      }
    };
  },
  created() {
    this.getList();
  },
  methods: {
    getList() {
      this.loading = true;
      listItem(this.queryParams).then(response => {
        this.itemList = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    handleAdd() {
      this.$router.push('/mes/md/item/add');
    },
    handleUpdate(row) {
      this.$router.push('/mes/md/item/edit/' + row.itemId);
    },
    handleDelete(row) {
      this.$confirm('是否确认删除物料编码为"' + row.itemCode + '"的数据项?', "警告", {
        confirmButtonText: "确定",
        cancelButtonText: "取消",
        type: "warning"
      }).then(() => {
        return delItem(row.itemId);
      }).then(() => {
        this.getList();
        this.$message.success("删除成功");
      });
    },
    handleBom(row) {
      this.$router.push('/mes/md/item/bom/' + row.itemId);
    },
    handleExport() {
      this.download('/mes/md/mditem/export', {
        ...this.queryParams
      }, `item_${new Date().getTime()}.xlsx`);
    },
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    }
  }
};
</script>
```

---

## 六、开发规范与最佳实践

### 6.1 编码规则使用

所有主数据的编码都应该使用编码规则引擎自动生成：

```java
// 在Service层新增数据时自动生成编码
@Autowired
private AutoCodeUtil autoCodeUtil;

public int insertMdItem(MdItem mdItem) {
    // 自动生成物料编码
    String itemCode = autoCodeUtil.genSerialCode("ITEM_CODE", mdItem.getItemOrProduct());
    mdItem.setItemCode(itemCode);

    // 插入数据
    return mdItemMapper.insertMdItem(mdItem);
}
```

### 6.2 数据校验

**必填字段校验**:
```java
@NotBlank(message = "物料名称不能为空")
private String itemName;

@NotBlank(message = "计量单位不能为空")
private String unitOfMeasure;
```

**唯一性校验**:
```java
// 检查物料编码唯一性
public String checkItemCodeUnique(MdItem mdItem) {
    MdItem item = mdItemMapper.checkItemCodeUnique(mdItem.getItemCode());
    if (StringUtils.isNotNull(item) &&
        !item.getItemId().equals(mdItem.getItemId())) {
        return UserConstants.NOT_UNIQUE;
    }
    return UserConstants.UNIQUE;
}
```

### 6.3 级联删除控制

**删除前检查关联数据**:

```java
public int deleteMdItemByItemIds(Long[] itemIds) {
    for (Long itemId : itemIds) {
        // 1. 检查是否有BOM关联
        int bomCount = mdProductBomMapper.countByItemId(itemId);
        if (bomCount > 0) {
            throw new ServiceException("物料存在BOM关联，不能删除");
        }

        // 2. 检查是否有库存
        double stock = wmInventoryService.getStockByItemId(itemId);
        if (stock > 0) {
            throw new ServiceException("物料存在库存，不能删除");
        }

        // 3. 检查是否有在制工单
        int workorderCount = proWorkorderMapper.countByItemId(itemId);
        if (workorderCount > 0) {
            throw new ServiceException("物料存在在制工单，不能删除");
        }
    }

    // 安全删除
    return mdItemMapper.deleteMdItemByItemIds(itemIds);
}
```

### 6.4 树形结构维护

**添加分类时自动维护ancestors**:

```java
public int insertItemType(ItemType itemType) {
    ItemType parentType = itemTypeMapper.selectItemTypeById(itemType.getParentTypeId());

    if (StringUtils.isNotNull(parentType)) {
        // 设置祖级列表
        itemType.setAncestors(parentType.getAncestors() + "," + itemType.getParentTypeId());
    } else {
        itemType.setAncestors("0");
    }

    // 自动生成分类编码
    String typeCode = autoCodeUtil.genSerialCode("ITEM_TYPE_CODE", null);
    itemType.setItemTypeCode(typeCode);

    return itemTypeMapper.insertItemType(itemType);
}
```

**修改分类时更新子分类的ancestors**:

```java
public int updateItemType(ItemType itemType) {
    ItemType oldType = itemTypeMapper.selectItemTypeById(itemType.getItemTypeId());
    ItemType newParent = itemTypeMapper.selectItemTypeById(itemType.getParentTypeId());

    if (StringUtils.isNotNull(newParent) && StringUtils.isNotNull(oldType)) {
        String newAncestors = newParent.getAncestors() + "," + newParent.getItemTypeId();
        String oldAncestors = oldType.getAncestors();
        itemType.setAncestors(newAncestors);

        // 更新子分类的ancestors
        updateChildrenAncestors(itemType.getItemTypeId(), newAncestors, oldAncestors);
    }

    return itemTypeMapper.updateItemType(itemType);
}
```

---

## 七、性能优化建议

### 7.1 数据库索引优化

**建议添加的索引**:

```sql
-- 物料表索引
CREATE INDEX idx_item_code ON md_item(item_code);
CREATE INDEX idx_item_type_id ON md_item(item_type_id);
CREATE INDEX idx_item_name ON md_item(item_name);

-- BOM表索引
CREATE INDEX idx_bom_item_id ON md_product_bom(item_id);
CREATE INDEX idx_bom_item_id ON md_product_bom(bom_item_id);

-- 供应商表索引
CREATE INDEX idx_vendor_code ON md_vendor(vendor_code);
CREATE INDEX idx_vendor_name ON md_vendor(vendor_name);

-- 工作站表索引
CREATE INDEX idx_workstation_workshop ON md_workstation(workshop_id);
CREATE INDEX idx_workstation_code ON md_workstation(workstation_code);
```

### 7.2 BOM查询优化

**问题**: 多层BOM递归查询性能差

**优化方案1**: 使用缓存

```java
@Cacheable(cacheNames = "bomTree", key = "#itemId")
public List<BomTreeNode> getBomTree(Long itemId) {
    // 递归查询BOM树
    return buildBomTree(itemId);
}
```

**优化方案2**: 限制递归深度

```java
public List<BomTreeNode> getBomTree(Long itemId, int maxDepth) {
    if (maxDepth <= 0) {
        return new ArrayList<>();
    }
    // 递归查询，depth-1
    return buildBomTree(itemId, maxDepth - 1);
}
```

**优化方案3**: 使用闭包表（供后续优化参考）

创建BOM闭包表存储所有祖先-后代关系：

```sql
CREATE TABLE md_product_bom_closure (
    ancestor_id BIGINT,      -- 祖先物料ID
    descendant_id BIGINT,    -- 后代物料ID
    depth INT,               -- 层级深度
    PRIMARY KEY (ancestor_id, descendant_id)
);
```

### 7.3 分页查询优化

对于大数据量表，避免使用OFFSET分页：

```sql
-- 不推荐（OFFSET性能差）
SELECT * FROM md_item
ORDER BY item_id
LIMIT 10000, 10;

-- 推荐（使用游标）
SELECT * FROM md_item
WHERE item_id > #{lastItemId}
ORDER BY item_id
LIMIT 10;
```

---

## 八、常见问题与解决方案

### 8.1 BOM循环引用问题

**问题**: 产品A的BOM包含产品B，产品B的BOM又包含产品A，形成循环

**解决方案**: 在添加BOM时检测循环引用

```java
public int insertMdProductBom(MdProductBom bom) {
    // 检查是否会形成循环引用
    if (checkCircularReference(bom.getItemId(), bom.getBomItemId())) {
        throw new ServiceException("添加失败：检测到BOM循环引用");
    }
    return mdProductBomMapper.insertMdProductBom(bom);
}

private boolean checkCircularReference(Long itemId, Long bomItemId) {
    // 检查bomItemId的BOM中是否包含itemId
    List<MdProductBom> bomList = getBomTree(bomItemId);
    for (MdProductBom bom : bomList) {
        if (bom.getBomItemId().equals(itemId)) {
            return true;  // 发现循环引用
        }
    }
    return false;
}
```

### 8.2 计量单位换算精度问题

**问题**: 单位换算时出现精度丢失

**解决方案**: 使用BigDecimal进行计算

```java
public BigDecimal convertUnit(BigDecimal quantity, Long fromUnitId, Long toUnitId) {
    if (fromUnitId.equals(toUnitId)) {
        return quantity;
    }

    MdUnitMeasure fromUnit = unitMeasureMapper.selectById(fromUnitId);
    MdUnitMeasure toUnit = unitMeasureMapper.selectById(toUnitId);

    // 先转换为主单位
    BigDecimal primaryQuantity = quantity.multiply(
        new BigDecimal(fromUnit.getChangeRate())
    );

    // 再转换为目标单位
    return primaryQuantity.divide(
        new BigDecimal(toUnit.getChangeRate()),
        4,  // 保留4位小数
        RoundingMode.HALF_UP
    );
}
```

### 8.3 物料分类移动问题

**问题**: 移动分类时，子分类的ancestors未更新

**解决方案**: 参考6.4节的树形结构维护代码

### 8.4 供应商/客户重复录入

**问题**: 同一个供应商被重复录入

**解决方案**: 添加统一社会信用代码唯一性约束

```sql
ALTER TABLE md_vendor ADD UNIQUE INDEX uk_credit_code(credit_code);
```

---

## 九、测试建议

### 9.1 单元测试

**测试覆盖重点**:

1. **BOM递归查询**: 测试多层BOM展开
2. **单位换算**: 测试各种换算场景
3. **树形结构**: 测试ancestors维护
4. **数据校验**: 测试必填项、唯一性

**测试示例**:

```java
@Test
public void testBomTree() {
    // 准备测试数据
    Long productId = 1001L;

    // 执行查询
    List<BomTreeNode> tree = mdProductBomService.getBomTree(productId);

    // 断言
    Assert.assertNotNull(tree);
    Assert.assertTrue(tree.size() > 0);
    Assert.assertEquals("手机屏幕", tree.get(0).getBomItemName());
}

@Test
public void testUnitConvert() {
    // 100个 = 1箱
    BigDecimal result = unitMeasureService.convertUnit(
        new BigDecimal("1"),  // 1箱
        2L,  // 箱的ID
        1L   // 个的ID
    );

    Assert.assertEquals(new BigDecimal("100.0000"), result);
}
```

### 9.2 集成测试

**测试场景**:

1. **完整物料录入流程**: 分类→单位→物料→BOM
2. **物料导入导出**: 导出→修改→导入→验证
3. **级联删除**: 删除有关联的数据，验证提示
4. **树形结构操作**: 添加→移动→删除分类

### 9.3 性能测试

**测试指标**:

| 操作 | 数据量 | 性能目标 |
|------|--------|---------|
| 物料列表查询 | 10万条 | <500ms |
| BOM三层展开 | 50个组件 | <1s |
| 树形分类查询 | 10层100节点 | <300ms |
| 批量导入 | 1000条 | <30s |

---

## 十、后续优化方向

### 10.1 功能扩展

1. **物料替代料**: 支持定义物料的替代料
2. **BOM版本管理**: 支持BOM历史版本管理
3. **物料生命周期**: 设计→试制→量产→停产
4. **供应商评估**: 自动化供应商评分系统
5. **客户分级**: 客户价值分析和分级管理

### 10.2 性能优化

1. **BOM闭包表**: 优化多层BOM查询
2. **数据分表**: 物料数据量大时分表存储
3. **读写分离**: 主从数据库架构
4. **ElasticSearch集成**: 物料全文检索

### 10.3 集成扩展

1. **ERP对接**: 与ERP系统物料数据同步
2. **PLM集成**: 从PLM导入BOM数据
3. **条码扫描**: 移动端扫码查询物料
4. **3D模型**: 关联物料3D模型展示

---

## 十一、总结

### 11.1 Phase 2 成果

✅ **已完成**:
- 计量单位管理系统（支持主辅单位换算）
- 物料分类管理（树形结构，无限层级）
- 物料产品管理（完整的物料体系）
- 产品BOM管理（支持单层和多层BOM）
- 供应商管理（完整的供应商信息）
- 客户管理（客户基础信息）
- 车间管理（生产现场管理）
- 工作站管理（含设备、人员、工装关联）

✅ **技术亮点**:
- 树形结构采用路径枚举法（ancestors字段）
- 集成编码规则引擎自动生成编码
- 支持Excel批量导入导出
- 完善的数据校验和级联删除控制
- 条码生成集成

✅ **质量保证**:
- 数据库表结构规范，包含完整的扩展字段
- API接口遵循RESTful规范
- 前端页面组件化，易于维护
- 完善的错误提示和操作日志

### 11.2 Phase 3 准备

**下一阶段目标**: 仓储基础（第6-7周）

需要实现的功能：
1. 仓库三级结构（仓库-库区-库位）
2. 库存现有量管理
3. 库存查询统计
4. 线边库设计

**依赖关系**:
- 仓储管理依赖物料主数据
- 库存管理依赖计量单位
- 线边库依赖车间工作站

**关键技术点**:
- 库存并发控制（分布式锁）
- 库存事务一致性
- 批次号管理
- 先进先出（FIFO）算法

---

**文档编制人**: Claude
**审核状态**: 待审核
**最后更新**: 2025-11-27

---

**版权说明**: 本文档为MES项目内部技术文档，仅供团队成员使用。
