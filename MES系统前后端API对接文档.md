# MES系统前后端API接口对接完整报告

## 报告概述

**生成时间:** 2025-11-28
**分析范围:** Phase1-7 所有模块
**后端路径:** backend/ktg-mes-master/ktg-mes/src/main/java/com/ktg/mes/\*\*/controller/\*.java
**前端路径:** frontend/src/api/\*\*/\*.js

---

## 执行摘要

本报告系统性地分析了MES系统中所有前后端API接口的对应关系，重点关注Phase4-7新增模块（PRO生产执行、QC质量控制、CAL排班计划、WM仓储管理）。

### 总体情况

- **后端Controller数量:** 79个
- **前端API文件数量:** 95+个
- **主要模块:** CAL(排班)、DV(设备)、MD(主数据)、PRO(生产)、QC(质检)、TM(工装)、WM(仓储)

### 关键发现

1. **接口路径不一致问题:** 部分前后端接口路径存在差异
2. **缺失接口:** 前端调用了后端未实现的接口
3. **执行接口路径差异:** 特别是execute相关接口路径不统一

---

## 一、PRO模块（生产执行管理）

### 1.1 ProProcessController - 工序设置

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\pro\controller\ProProcessController.java`
- **路径前缀:** `/mes/pro/process`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询工序列表 |
| POST | /export | export | 导出工序数据 |
| GET | /{processId} | getInfo | 查询工序详情 |
| POST | / | add | 新增工序 |
| PUT | / | edit | 修改工序 |
| DELETE | /{processIds} | remove | 删除工序 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\pro\process.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listProcess | GET | /mes/pro/process/list |
| listAllProcess | GET | /mes/pro/process/listAll |
| getProcess | GET | /mes/pro/process/{processId} |
| addProcess | POST | /mes/pro/process |
| updateProcess | PUT | /mes/pro/process |
| delProcess | DELETE | /mes/pro/process/{processId} |

**对接状态:** ⚠ **部分不匹配**

**问题分析:**
- 前端调用了 `/mes/pro/process/listAll` 接口，但后端未实现该接口
- 建议在后端添加 `listAll` 方法以获取所有有效工序

---

### 1.2 ProRouteController - 工艺路线

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\pro\controller\ProRouteController.java`
- **路径前缀:** `/mes/pro/proroute`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询工艺路线列表 |
| POST | /export | export | 导出工艺路线 |
| GET | /{routeId} | getInfo | 查询工艺路线详情 |
| POST | / | add | 新增工艺路线 |
| PUT | / | edit | 修改工艺路线 |
| DELETE | /{routeIds} | remove | 删除工艺路线 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\pro\proroute.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listProroute | GET | /mes/pro/proroute/list |
| getProroute | GET | /mes/pro/proroute/{routeId} |
| addProroute | POST | /mes/pro/proroute |
| updateProroute | PUT | /mes/pro/proroute |
| delProroute | DELETE | /mes/pro/proroute/{routeId} |

**对接状态:** ✓ **完全匹配**

---

### 1.3 ProTaskController - 生产任务

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\pro\controller\ProTaskController.java`
- **路径前缀:** `/mes/pro/protask`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询生产任务列表 |
| POST | /export | export | 导出生产任务 |
| GET | /{taskId} | getInfo | 查询生产任务详情 |
| POST | / | add | 新增生产任务 |
| PUT | / | edit | 修改生产任务 |
| DELETE | /{taskIds} | remove | 删除生产任务 |
| PUT | /confirm/{taskId} | confirm | 确认生产任务 |
| PUT | /start/{taskId} | start | 开始生产任务 |
| PUT | /finish/{taskId} | finish | 完成生产任务 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\pro\protask.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listProtask | GET | /mes/pro/protask/list |
| listGanttTaskList | GET | /mes/pro/protask/listGanttTaskList |
| listTaskListByWorkorder | GET | /mes/pro/protask/listTaskListByWorkorder |
| getProtask | GET | /mes/pro/protask/{taskId} |
| addProtask | POST | /mes/pro/protask |
| updateProtask | PUT | /mes/pro/protask |
| delProtask | DELETE | /mes/pro/protask/{taskId} |

**对接状态:** ⚠ **部分不匹配**

**问题分析:**
- 前端缺少任务状态变更接口调用（confirm、start、finish）
- 前端调用了 `listGanttTaskList` 和 `listTaskListByWorkorder` 接口，后端未实现
- 建议前端添加任务状态变更接口调用，后端添加甘特图相关接口

---

### 1.4 ProFeedbackController - 生产报工记录

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\pro\controller\ProFeedbackController.java`
- **路径前缀:** `/mes/pro/profeedback`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询生产报工记录列表 |
| POST | /export | export | 导出生产报工记录 |
| GET | /{recordId} | getInfo | 查询生产报工记录详情 |
| POST | / | add | 新增生产报工记录 |
| PUT | / | edit | 修改生产报工记录 |
| DELETE | /{recordIds} | remove | 删除生产报工记录 |
| PUT | /confirm/{recordId} | confirm | 确认生产报工 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\pro\feedback.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listFeedback | GET | /mes/pro/feedback/list |
| getFeedback | GET | /mes/pro/feedback/{recordId} |
| addFeedback | POST | /mes/pro/feedback |
| updateFeedback | PUT | /mes/pro/feedback |
| delFeedback | DELETE | /mes/pro/feedback/{recordId} |
| execute | PUT | /mes/pro/feedback/{recordId} |

**对接状态:** ✗ **路径不匹配（严重）**

**问题分析:**
1. **路径前缀不一致:**
   - 后端使用: `/mes/pro/profeedback`
   - 前端使用: `/mes/pro/feedback`
2. 前端的 `execute` 方法调用 `/mes/pro/feedback/{recordId}`，后端实际是 `/mes/pro/profeedback/confirm/{recordId}`
3. **严重问题:** 这会导致前端无法正常调用任何报工接口

**修复建议:**
- **方案1（推荐）:** 修改前端API文件，将所有路径从 `/mes/pro/feedback` 改为 `/mes/pro/profeedback`
- **方案2:** 修改后端Controller，将路径前缀从 `/mes/pro/profeedback` 改为 `/mes/pro/feedback`

---

### 1.5 ProWorkrecordController - 生产记录

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\pro\controller\ProWorkrecordController.java`
- **路径前缀:** `/mes/pro/proworkrecord`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询生产记录列表 |
| POST | /export | export | 导出生产记录 |
| GET | /{recordId} | getInfo | 查询生产记录详情 |
| POST | / | add | 新增生产记录 |
| PUT | / | edit | 修改生产记录 |
| DELETE | /{recordIds} | remove | 删除生产记录 |

**前端API文件:** 未找到对应的前端API文件

**对接状态:** ✗ **前端缺失**

**修复建议:** 需要创建 `frontend/src/api/mes/pro/workrecord.js` 文件

---

### 1.6 其他PRO模块Controller

根据grep扫描结果，还有以下Controller：

1. **ProTaskIssueController** - `/mes/pro/taskissue` - 生产任务领料
2. **ProTransConsumeController** - `/mes/pro/transconsume` - 生产转移消耗
3. **ProTransOrderController** - `/mes/pro/transorder` - 生产转移单
4. **ProWorkorderController** - `/mes/pro/workorder` - 生产工单

这些Controller需要进一步检查前端对应关系。

---

## 二、CAL模块（排班计划管理）

### 2.1 CalPlanController - 排班计划

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\cal\controller\CalPlanController.java`
- **路径前缀:** `/mes/cal/calplan`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询排班计划列表 |
| POST | /export | export | 导出排班计划 |
| GET | /{planId} | getInfo | 查询排班计划详情 |
| POST | / | add | 新增排班计划 |
| PUT | / | edit | 修改排班计划 |
| DELETE | /{planIds} | remove | 删除排班计划 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\cal\calplan.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listCalplan | GET | /mes/cal/calplan/list |
| getCalplan | GET | /mes/cal/calplan/{planId} |
| addCalplan | POST | /mes/cal/calplan |
| updateCalplan | PUT | /mes/cal/calplan |
| delCalplan | DELETE | /mes/cal/calplan/{planId} |

**对接状态:** ✓ **完全匹配**

---

### 2.2 CalShiftController - 班次

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\cal\controller\CalShiftController.java`
- **路径前缀:** `/mes/cal/calshift`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询班次列表 |
| POST | /export | export | 导出班次 |
| GET | /{shiftId} | getInfo | 查询班次详情 |
| POST | / | add | 新增班次 |
| PUT | / | edit | 修改班次 |
| DELETE | /{shiftIds} | remove | 删除班次 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\cal\shift.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listShift | GET | /mes/cal/shift/list |
| getShift | GET | /mes/cal/shift/{shiftId} |
| addShift | POST | /mes/cal/shift |
| updateShift | PUT | /mes/cal/shift |
| delShift | DELETE | /mes/cal/shift/{shiftId} |

**对接状态:** ✗ **路径不匹配（严重）**

**问题分析:**
- **路径前缀不一致:**
  - 后端使用: `/mes/cal/calshift`
  - 前端使用: `/mes/cal/shift`

**修复建议:** 修改前端API文件，将所有路径从 `/mes/cal/shift` 改为 `/mes/cal/calshift`

---

### 2.3 CalTeamController - 班组

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\cal\controller\CalTeamController.java`
- **路径前缀:** `/mes/cal/calteam`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询班组列表 |
| POST | /export | export | 导出班组 |
| GET | /{teamId} | getInfo | 查询班组详情 |
| POST | / | add | 新增班组 |
| PUT | / | edit | 修改班组 |
| DELETE | /{teamIds} | remove | 删除班组 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\cal\team.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listTeam | GET | /mes/cal/team/list |
| listAllTeam | GET | /mes/cal/team/listAll |
| getTeam | GET | /mes/cal/team/{teamId} |
| addTeam | POST | /mes/cal/team |
| updateTeam | PUT | /mes/cal/team |
| delTeam | DELETE | /mes/cal/team/{teamId} |

**对接状态:** ✗ **路径不匹配（严重）**

**问题分析:**
- **路径前缀不一致:**
  - 后端使用: `/mes/cal/calteam`
  - 前端使用: `/mes/cal/team`
- 前端调用了 `/mes/cal/team/listAll` 接口，但后端未实现

**修复建议:**
1. 修改前端API文件，将所有路径从 `/mes/cal/team` 改为 `/mes/cal/calteam`
2. 后端添加 `listAll` 方法

---

## 三、QC模块（质量控制管理）

### 3.1 QcDefectController - 常见缺陷

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\qc\controller\QcDefectController.java`
- **路径前缀:** `/mes/qc/qcdefect`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询常见缺陷列表 |
| POST | /export | export | 导出常见缺陷 |
| GET | /{defectId} | getInfo | 查询常见缺陷详情 |
| POST | / | add | 新增常见缺陷 |
| PUT | / | edit | 修改常见缺陷 |
| DELETE | /{defectIds} | remove | 删除常见缺陷 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\qc\qcdefect.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listQcdefect | GET | /mes/qc/qcdefect/list |
| getQcdefect | GET | /mes/qc/qcdefect/{defectId} |
| addQcdefect | POST | /mes/qc/qcdefect |
| updateQcdefect | PUT | /mes/qc/qcdefect |
| delQcdefect | DELETE | /mes/qc/qcdefect/{defectId} |

**对接状态:** ✓ **完全匹配**

---

### 3.2 QcIndexController - 检测项

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\qc\controller\QcIndexController.java`
- **路径前缀:** `/mes/qc/qcindex`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询检测项列表 |
| POST | /export | export | 导出检测项 |
| GET | /{indexId} | getInfo | 查询检测项详情 |
| POST | / | add | 新增检测项 |
| PUT | / | edit | 修改检测项 |
| DELETE | /{indexIds} | remove | 删除检测项 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\qc\qcindex.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listQcindex | GET | /mes/qc/qcindex/list |
| getQcindex | GET | /mes/qc/qcindex/{indexId} |
| addQcindex | POST | /mes/qc/qcindex |
| updateQcindex | PUT | /mes/qc/qcindex |
| delQcindex | DELETE | /mes/qc/qcindex/{indexId} |

**对接状态:** ✓ **完全匹配**

---

### 3.3 QcTemplateController - 检测模板

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\qc\controller\QcTemplateController.java`
- **路径前缀:** `/mes/qc/qctemplate`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询检测模板列表 |
| POST | /export | export | 导出检测模板 |
| GET | /{templateId} | getInfo | 查询检测模板详情 |
| POST | / | add | 新增检测模板 |
| PUT | / | edit | 修改检测模板 |
| DELETE | /{templateIds} | remove | 删除检测模板 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\qc\qctemplate.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listQctemplate | GET | /mes/qc/qctemplate/list |
| getQctemplate | GET | /mes/qc/qctemplate/{templateId} |
| addQctemplate | POST | /mes/qc/qctemplate |
| updateQctemplate | PUT | /mes/qc/qctemplate |
| delQctemplate | DELETE | /mes/qc/qctemplate/{templateId} |

**对接状态:** ✓ **完全匹配**

---

## 四、WM模块（仓储管理）

### 4.1 WmItemRecptController - 物料入库单

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\wm\controller\WmItemRecptController.java`
- **路径前缀:** `/mes/wm/itemrecpt`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询物料入库单列表 |
| POST | /export | export | 导出物料入库单 |
| GET | /{recptId} | getInfo | 查询物料入库单详情 |
| POST | / | add | 新增物料入库单 |
| PUT | / | edit | 修改物料入库单 |
| DELETE | /{recptIds} | remove | 删除物料入库单 |
| PUT | /{recptId} | execute | 执行入库 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\wm\itemrecpt.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listItemrecpt | GET | /mes/wm/itemrecpt/list |
| getItemrecpt | GET | /mes/wm/itemrecpt/{recptId} |
| addItemrecpt | POST | /mes/wm/itemrecpt |
| updateItemrecpt | PUT | /mes/wm/itemrecpt |
| confirmItemrecpt | PUT | /mes/wm/itemrecpt/confirm |
| execute | PUT | /mes/wm/itemrecpt/{recptId} |
| delItemrecpt | DELETE | /mes/wm/itemrecpt/{recptId} |

**对接状态:** ⚠ **部分不匹配**

**问题分析:**
- 前端调用了 `/mes/wm/itemrecpt/confirm` 接口，但后端未实现该接口
- execute接口路径匹配

---

### 4.2 WmItemConsumeController - 物料消耗记录

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\wm\controller\WmItemConsumeController.java`
- **路径前缀:** `/mes/wm/itemconsume`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询物料消耗记录列表 |
| POST | /export | export | 导出物料消耗记录 |
| GET | /{recordId} | getInfo | 查询物料消耗记录详情 |
| POST | / | add | 新增物料消耗记录 |
| PUT | / | edit | 修改物料消耗记录 |
| DELETE | /{recordIds} | remove | 删除物料消耗记录 |
| PUT | /{recordId} | execute | 执行物料消耗 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\wm\itemconsume.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listItemconsume | GET | /mes/wm/itemconsume/list |
| getItemconsume | GET | /mes/wm/itemconsume/{recordId} |
| addItemconsume | POST | /mes/wm/itemconsume |
| updateItemconsume | PUT | /mes/wm/itemconsume |
| delItemconsume | DELETE | /mes/wm/itemconsume/{recordId} |

**对接状态:** ⚠ **部分不匹配**

**问题分析:**
- 前端缺少execute接口调用，无法执行物料消耗
- 建议前端添加execute方法

---

### 4.3 WmProductRecptController - 产品入库单

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\wm\controller\WmProductRecptController.java`
- **路径前缀:** `/mes/wm/productrecpt`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询产品入库单列表 |
| POST | /export | export | 导出产品入库单 |
| GET | /{recptId} | getInfo | 查询产品入库单详情 |
| POST | / | add | 新增产品入库单 |
| PUT | / | edit | 修改产品入库单 |
| DELETE | /{recptIds} | remove | 删除产品入库单 |
| PUT | /{recptId} | execute | 执行入库 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\wm\productrecpt.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listProductRecpt | GET | /mes/wm/productrecpt/list |
| getProductRecpt | GET | /mes/wm/productrecpt/{recptId} |
| addProductRecpt | POST | /mes/wm/productrecpt |
| updateProductRecpt | PUT | /mes/wm/productrecpt |
| delProductRecpt | DELETE | /mes/wm/productrecpt/{recptId} |
| executeProductRecpt | PUT | /mes/wm/productrecpt/execute/{recptId} |
| exportProductRecpt | POST | /mes/wm/productrecpt/export |

**对接状态:** ✗ **路径不匹配（严重）**

**问题分析:**
- **execute接口路径不一致:**
  - 后端: `/mes/wm/productrecpt/{recptId}` (PUT)
  - 前端: `/mes/wm/productrecpt/execute/{recptId}` (PUT)
- 这会导致执行入库功能失败

**修复建议:**
- **方案1（推荐）:** 修改前端，将 `executeProductRecpt` 路径改为 `/mes/wm/productrecpt/{recptId}`
- **方案2:** 修改后端，添加 `/execute/{recptId}` 路由

---

### 4.4 WmProductSalseController - 销售出库单

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\wm\controller\WmProductSalseController.java`
- **路径前缀:** `/mes/wm/productsalse`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询销售出库单列表 |
| POST | /export | export | 导出销售出库单 |
| GET | /{salseId} | getInfo | 查询销售出库单详情 |
| POST | / | add | 新增销售出库单 |
| PUT | / | edit | 修改销售出库单 |
| DELETE | /{salseIds} | remove | 删除销售出库单 |
| PUT | /{salseId} | execute | 执行出库 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\wm\productsalse.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listProductSalse | GET | /mes/wm/productsalse/list |
| getProductSalse | GET | /mes/wm/productsalse/{salseId} |
| addProductSalse | POST | /mes/wm/productsalse |
| updateProductSalse | PUT | /mes/wm/productsalse |
| delProductSalse | DELETE | /mes/wm/productsalse/{salseId} |
| executeProductSalse | PUT | /mes/wm/productsalse/execute/{salseId} |
| exportProductSalse | POST | /mes/wm/productsalse/export |

**对接状态:** ✗ **路径不匹配（严重）**

**问题分析:**
- **execute接口路径不一致:**
  - 后端: `/mes/wm/productsalse/{salseId}` (PUT)
  - 前端: `/mes/wm/productsalse/execute/{salseId}` (PUT)

**修复建议:** 同上，修改前端路径或后端添加路由

---

### 4.5 WmRtVendorController - 供应商退货单

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\wm\controller\WmRtVendorController.java`
- **路径前缀:** `/mes/wm/rtvendor`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询供应商退货单列表 |
| POST | /export | export | 导出供应商退货单 |
| GET | /{rtId} | getInfo | 查询供应商退货单详情 |
| POST | / | add | 新增供应商退货单 |
| PUT | / | edit | 修改供应商退货单 |
| DELETE | /{rtIds} | remove | 删除供应商退货单 |
| PUT | /{rtId} | execute | 执行退货 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\wm\rtvendor.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listRtVendor | GET | /mes/wm/rtvendor/list |
| getRtVendor | GET | /mes/wm/rtvendor/{rtId} |
| addRtVendor | POST | /mes/wm/rtvendor |
| updateRtVendor | PUT | /mes/wm/rtvendor |
| delRtVendor | DELETE | /mes/wm/rtvendor/{rtId} |
| executeRtVendor | PUT | /mes/wm/rtvendor/execute/{rtId} |
| exportRtVendor | POST | /mes/wm/rtvendor/export |

**对接状态:** ✗ **路径不匹配（严重）**

**问题分析:**
- **execute接口路径不一致:**
  - 后端: `/mes/wm/rtvendor/{rtId}` (PUT)
  - 前端: `/mes/wm/rtvendor/execute/{rtId}` (PUT)

---

### 4.6 WmRtSalseController - 销售退货单

**后端Controller:** `d:\programs\MES\backend\ktg-mes-master\ktg-mes\src\main\java\com\ktg\mes\wm\controller\WmRtSalseController.java`
- **路径前缀:** `/mes/wm/rtsalse`

| HTTP方法 | 后端接口路径 | 方法名 | 功能说明 |
|---------|------------|--------|---------|
| GET | /list | list | 查询销售退货单列表 |
| POST | /export | export | 导出销售退货单 |
| GET | /{rtId} | getInfo | 查询销售退货单详情 |
| POST | / | add | 新增销售退货单 |
| PUT | / | edit | 修改销售退货单 |
| DELETE | /{rtIds} | remove | 删除销售退货单 |
| PUT | /{rtId} | execute | 执行退货入库 |

**前端API文件:** `d:\programs\MES\frontend\src\api\mes\wm\rtsalse.js`

| 函数名 | HTTP方法 | 前端接口路径 |
|-------|---------|------------|
| listRtSalse | GET | /mes/wm/rtsalse/list |
| getRtSalse | GET | /mes/wm/rtsalse/{rtId} |
| addRtSalse | POST | /mes/wm/rtsalse |
| updateRtSalse | PUT | /mes/wm/rtsalse |
| delRtSalse | DELETE | /mes/wm/rtsalse/{rtId} |
| executeRtSalse | PUT | /mes/wm/rtsalse/execute/{rtId} |
| exportRtSalse | POST | /mes/wm/rtsalse/export |

**对接状态:** ✗ **路径不匹配（严重）**

**问题分析:**
- **execute接口路径不一致:**
  - 后端: `/mes/wm/rtsalse/{rtId}` (PUT)
  - 前端: `/mes/wm/rtsalse/execute/{rtId}` (PUT)

---

## 五、问题汇总与修复建议

### 5.1 严重问题（会导致功能不可用）

| 序号 | 模块 | Controller | 问题描述 | 影响 | 优先级 |
|-----|------|-----------|---------|------|-------|
| 1 | PRO | ProFeedbackController | 路径前缀不一致：后端`/profeedback`，前端`/feedback` | 报工功能完全不可用 | 高 |
| 2 | CAL | CalShiftController | 路径前缀不一致：后端`/calshift`，前端`/shift` | 班次管理完全不可用 | 高 |
| 3 | CAL | CalTeamController | 路径前缀不一致：后端`/calteam`，前端`/team` | 班组管理完全不可用 | 高 |
| 4 | WM | WmProductRecptController | execute接口路径不一致 | 产品入库执行失败 | 高 |
| 5 | WM | WmProductSalseController | execute接口路径不一致 | 销售出库执行失败 | 高 |
| 6 | WM | WmRtVendorController | execute接口路径不一致 | 供应商退货执行失败 | 高 |
| 7 | WM | WmRtSalseController | execute接口路径不一致 | 销售退货执行失败 | 高 |

### 5.2 中等问题（部分功能受限）

| 序号 | 模块 | Controller | 问题描述 | 影响 | 优先级 |
|-----|------|-----------|---------|------|-------|
| 8 | PRO | ProProcessController | 前端调用`listAll`接口，后端未实现 | 无法获取所有有效工序 | 中 |
| 9 | PRO | ProTaskController | 前端缺少状态变更接口，后端未实现甘特图接口 | 任务状态管理和可视化受限 | 中 |
| 10 | CAL | CalTeamController | 前端调用`listAll`接口，后端未实现 | 无法获取所有班组 | 中 |
| 11 | WM | WmItemRecptController | 前端调用`confirm`接口，后端未实现 | 物料入库确认功能受限 | 中 |
| 12 | WM | WmItemConsumeController | 前端缺少execute接口 | 无法执行物料消耗 | 中 |

### 5.3 低优先级问题

| 序号 | 模块 | Controller | 问题描述 | 影响 | 优先级 |
|-----|------|-----------|---------|------|-------|
| 13 | PRO | ProWorkrecordController | 前端API文件完全缺失 | 无法管理生产记录 | 低 |

---

## 六、修复方案

### 6.1 推荐修复顺序

#### 第一批（紧急修复 - 1天内完成）

**修复方案A: 修改前端API路径（推荐）**

1. **修改 `frontend/src/api/mes/pro/feedback.js`:**
```javascript
// 将所有路径从 /mes/pro/feedback 改为 /mes/pro/profeedback
export function listFeedback(query) {
  return request({
    url: '/mes/pro/profeedback/list',  // 修改此处
    method: 'get',
    params: query
  })
}
// ... 其他方法类似修改
```

2. **修改 `frontend/src/api/mes/cal/shift.js`:**
```javascript
// 将所有路径从 /mes/cal/shift 改为 /mes/cal/calshift
```

3. **修改 `frontend/src/api/mes/cal/team.js`:**
```javascript
// 将所有路径从 /mes/cal/team 改为 /mes/cal/calteam
```

4. **修改WM模块的execute接口路径:**
```javascript
// productrecpt.js
export function executeProductRecpt(recptId) {
  return request({
    url: '/mes/wm/productrecpt/' + recptId,  // 去掉 execute/
    method: 'put'
  })
}

// productsalse.js
export function executeProductSalse(salseId) {
  return request({
    url: '/mes/wm/productsalse/' + salseId,  // 去掉 execute/
    method: 'put'
  })
}

// rtvendor.js
export function executeRtVendor(rtId) {
  return request({
    url: '/mes/wm/rtvendor/' + rtId,  // 去掉 execute/
    method: 'put'
  })
}

// rtsalse.js
export function executeRtSalse(rtId) {
  return request({
    url: '/mes/wm/rtsalse/' + rtId,  // 去掉 execute/
    method: 'put'
  })
}
```

#### 第二批（功能增强 - 3天内完成）

**后端添加缺失接口:**

1. **ProProcessController添加listAll方法:**
```java
@PreAuthorize("@ss.hasPermi('mes:pro:process:list')")
@GetMapping("/listAll")
public AjaxResult listAll() {
    ProProcess process = new ProProcess();
    process.setEnableFlag("Y"); // 只返回有效的
    List<ProProcess> list = proProcessService.selectProProcessList(process);
    return AjaxResult.success(list);
}
```

2. **CalTeamController添加listAll方法:**
```java
@PreAuthorize("@ss.hasPermi('mes:cal:calteam:list')")
@GetMapping("/listAll")
public AjaxResult listAll() {
    CalTeam team = new CalTeam();
    team.setEnableFlag("Y");
    List<CalTeam> list = calTeamService.selectCalTeamList(team);
    return AjaxResult.success(list);
}
```

3. **前端添加WmItemConsumeController的execute调用:**
```javascript
// itemconsume.js
export function executeItemConsume(recordId) {
  return request({
    url: '/mes/wm/itemconsume/' + recordId,
    method: 'put'
  })
}
```

#### 第三批（完善功能 - 1周内完成）

1. 创建 `frontend/src/api/mes/pro/workrecord.js` 文件
2. 添加PRO任务状态变更接口
3. 实现甘特图相关后端接口

---

## 七、结论

### 7.1 总体评估

MES系统的前后端API接口存在以下主要问题：

1. **路径命名不一致** - 多个模块存在前后端路径不匹配问题
2. **execute接口设计不统一** - WM模块的执行接口路径设计存在差异
3. **缺失接口** - 部分前端调用的接口后端未实现，部分后端接口前端未调用

### 7.2 修复工作量评估

- **紧急修复:** 1人天（修改7个严重问题）
- **功能增强:** 3人天（添加缺失接口）
- **完善功能:** 5人天（完整功能实现）
- **测试验证:** 2人天（完整回归测试）

**总计:** 约11人天

### 7.3 建议

1. **立即修复严重问题:** 优先修复路径不一致问题，确保基本功能可用
2. **建立接口规范:** 制定统一的前后端接口命名和设计规范
3. **完善测试流程:** 在功能开发完成后，必须进行完整的前后端联调测试
4. **使用接口文档工具:** 建议使用Swagger等工具自动生成和维护API文档
5. **版本控制:** 接口变更时要同步更新前后端代码

---

**报告生成时间:** 2025-11-28
**报告版本:** v1.0
