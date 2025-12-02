# MES系统 Phase 1 基础设施搭建 - 完整技术文档

## 文档信息

- **文档版本**: v1.0
- **编写日期**: 2025-11-27
- **适用对象**: 开发团队全体成员
- **项目版本**: 3.8.2

---

## 一、Phase 1 完成情况总览

### 1.1 实施目标

Phase 1 的目标是搭建MES系统的基础架构，为后续业务模块开发提供完善的技术支撑。

### 1.2 完成状态

| 序号 | 任务 | 完成状态 | 说明 |
|------|------|---------|------|
| 1 | 项目框架搭建 | ✅ 已完成 | Spring Boot 2.5.12 + Maven多模块架构 |
| 2 | 用户权限管理 | ✅ 已完成 | 基于RBAC的权限系统 + JWT认证 |
| 3 | 编码规则引擎 | ✅ 已完成 | 灵活的编码生成系统，支持多种组成方式 |
| 4 | 数据字典管理 | ✅ 已完成 | 字典类型和字典数据管理 |
| 5 | 统一异常处理 | ✅ 已完成 | 全局异常拦截和统一返回格式 |
| 6 | API文档系统 | ✅ 已完成 | Swagger 3.0 接口文档 |

**里程碑达成**: ✅ 基础框架可用，支持用户登录和权限验证

---

## 二、项目架构详解

### 2.1 技术栈

| 技术 | 版本 | 用途 |
|------|------|------|
| JDK | 1.8 | 基础运行环境 |
| Spring Boot | 2.5.12 | 核心框架 |
| MyBatis | 2.2.2 | ORM框架 |
| MySQL | 8.0+ | 关系型数据库 |
| Redis | 最新版 | 缓存/分布式锁/编码生成 |
| Druid | 1.2.8 | 数据库连接池 |
| JWT | 0.9.1 | Token生成与解析 |
| Swagger | 3.0.0 | API文档 |
| PageHelper | 1.4.1 | 分页插件 |
| FastJson | 1.2.80 | JSON解析 |

### 2.2 Maven多模块架构

项目采用Maven多模块架构设计，便于代码管理和模块化开发：

```
ktg-mes-master/
├── ktg-admin          # 主应用模块（启动入口）
├── ktg-framework      # 框架核心模块（配置、安全、异常处理）
├── ktg-system         # 系统管理模块（用户、权限、字典等）
├── ktg-common         # 通用工具模块（工具类、常量、注解）
├── ktg-mes            # MES业务模块（生产、仓储、质量等）
├── ktg-quartz         # 定时任务模块
├── ktg-generator      # 代码生成模块
└── pom.xml            # 父POM配置
```

#### 模块依赖关系

```
ktg-admin (启动模块)
    ├── ktg-framework (框架核心)
    │   ├── ktg-system (系统管理)
    │   │   └── ktg-common (通用工具)
    │   └── ktg-common
    ├── ktg-mes (业务模块)
    │   └── ktg-common
    ├── ktg-quartz (定时任务)
    └── ktg-generator (代码生成)
```

### 2.3 包结构规范

```
com.ktg
├── common                      # 通用模块
│   ├── annotation              # 自定义注解
│   ├── config                  # 配置类
│   ├── constant                # 常量定义
│   ├── core                    # 核心类（BaseController、AjaxResult等）
│   ├── enums                   # 枚举类
│   ├── exception               # 异常类
│   ├── filter                  # 过滤器
│   └── utils                   # 工具类
├── framework                   # 框架模块
│   ├── aspectj                 # 切面
│   ├── config                  # 配置（安全、Swagger等）
│   ├── datasource              # 数据源配置
│   ├── interceptor             # 拦截器
│   ├── manager                 # 异步任务管理
│   ├── security                # 安全框架
│   └── web                     # Web配置（异常处理、跨域等）
└── system                      # 系统模块
    ├── domain                  # 实体类
    ├── mapper                  # MyBatis Mapper接口
    ├── service                 # 服务层
    └── strategy                # 策略模式实现（编码规则）
```

---

## 三、核心功能实现详解

### 3.1 统一返回值封装（AjaxResult）

#### 3.1.1 设计思想

所有API接口统一使用`AjaxResult`作为返回格式，保证前后端交互规范统一。

#### 3.1.2 数据结构

**文件位置**: `ktg-common/src/main/java/com/ktg/common/core/domain/AjaxResult.java`

```json
{
    "code": 200,        // 状态码：200成功，500失败
    "msg": "操作成功",   // 返回消息
    "data": {}          // 返回数据（可选）
}
```

#### 3.1.3 使用示例

```java
// 返回成功
return AjaxResult.success();
return AjaxResult.success("保存成功");
return AjaxResult.success(userList);

// 返回失败
return AjaxResult.error();
return AjaxResult.error("用户名已存在");
return AjaxResult.error(500, "系统异常");

// 自定义返回
return AjaxResult.success("查询成功", data)
    .put("total", 100)
    .put("pageNum", 1);
```

#### 3.1.4 状态码定义

**文件位置**: `ktg-common/src/main/java/com/ktg/common/constant/HttpStatus.java`

| 状态码 | 说明 |
|-------|------|
| 200 | 操作成功 |
| 401 | 未授权 |
| 403 | 无权限 |
| 500 | 系统异常 |

---

### 3.2 全局异常处理（GlobalExceptionHandler）

#### 3.2.1 设计思想

使用`@RestControllerAdvice`实现全局异常统一拦截处理，避免异常信息直接暴露给前端。

#### 3.2.2 实现位置

**文件位置**: `ktg-framework/src/main/java/com/ktg/framework/web/exception/GlobalExceptionHandler.java`

#### 3.2.3 支持的异常类型

| 异常类型 | 处理方式 | 返回状态码 |
|---------|---------|-----------|
| `AccessDeniedException` | 权限不足 | 403 |
| `ServiceException` | 业务异常 | 自定义 |
| `BindException` | 参数校验失败 | 500 |
| `MethodArgumentNotValidException` | 参数验证异常 | 500 |
| `RuntimeException` | 运行时异常 | 500 |
| `Exception` | 未知异常 | 500 |

#### 3.2.4 使用示例

```java
// 在Service层抛出业务异常
if (user == null) {
    throw new ServiceException("用户不存在");
}

// 全局异常处理器会自动捕获并返回统一格式
// { "code": 500, "msg": "用户不存在" }
```

---

### 3.3 用户权限管理（RBAC）

#### 3.3.1 RBAC模型说明

系统采用经典的**RBAC（基于角色的访问控制）**模型：

```
用户(User) → 角色(Role) → 菜单权限(Menu)
     ↓           ↓
   部门(Dept)   岗位(Post)
```

#### 3.3.2 数据库表结构

##### 用户表（sys_user）

**文件位置**: SQL位于 `sql/` 目录

| 字段 | 类型 | 说明 |
|------|------|------|
| user_id | bigint | 主键 |
| dept_id | bigint | 部门ID |
| user_name | varchar(30) | 用户账号 |
| nick_name | varchar(30) | 用户昵称 |
| email | varchar(50) | 邮箱 |
| phonenumber | varchar(11) | 手机号 |
| sex | char(1) | 性别（0男 1女 2未知） |
| avatar | varchar(100) | 头像 |
| password | varchar(100) | 密码（加密存储） |
| status | char(1) | 状态（0正常 1停用） |
| del_flag | char(1) | 删除标志（0存在 2删除） |
| login_ip | varchar(128) | 最后登录IP |
| login_date | datetime | 最后登录时间 |
| create_by/create_time | - | 创建信息 |
| update_by/update_time | - | 更新信息 |
| remark | varchar(500) | 备注 |

##### 角色表（sys_role）

| 字段 | 类型 | 说明 |
|------|------|------|
| role_id | bigint | 主键 |
| role_name | varchar(30) | 角色名称 |
| role_key | varchar(100) | 权限字符 |
| role_sort | int | 显示顺序 |
| data_scope | char(1) | 数据范围（1全部 2自定义 3本部门 4本部门及以下 5仅本人） |
| status | char(1) | 状态 |

##### 菜单权限表（sys_menu）

| 字段 | 类型 | 说明 |
|------|------|------|
| menu_id | bigint | 主键 |
| menu_name | varchar(50) | 菜单名称 |
| parent_id | bigint | 父菜单ID |
| order_num | int | 显示顺序 |
| path | varchar(200) | 路由地址 |
| component | varchar(255) | 组件路径 |
| menu_type | char(1) | 菜单类型（M目录 C菜单 F按钮） |
| perms | varchar(100) | 权限标识 |
| icon | varchar(100) | 菜单图标 |
| visible | char(1) | 是否显示（0显示 1隐藏） |

##### 关联表

- **sys_user_role**: 用户-角色关联表
- **sys_role_menu**: 角色-菜单关联表
- **sys_user_post**: 用户-岗位关联表
- **sys_role_dept**: 角色-部门关联表（数据权限）

#### 3.3.3 JWT认证流程

**认证配置文件**: `ktg-framework/src/main/java/com/ktg/framework/security/`

1. **登录流程**

```
用户提交账号密码
    ↓
验证用户名密码
    ↓
生成JWT Token
    ↓
返回Token给前端
```

2. **访问流程**

```
前端请求携带Token（Header: Authorization）
    ↓
JwtAuthenticationTokenFilter 拦截
    ↓
解析Token获取用户信息
    ↓
将用户信息存入SecurityContext
    ↓
进行权限校验
    ↓
执行业务逻辑
```

#### 3.3.4 Token配置

**配置文件**: `ktg-admin/src/main/resources/application.yml`

```yaml
token:
  # 令牌自定义标识
  header: Authorization
  # 令牌密钥（生产环境务必修改）
  secret: abcdefghijklmnopqrstuvwxyz
  # 令牌有效期（默认30分钟）
  expireTime: 30
```

#### 3.3.5 权限注解使用

```java
// 方法级别权限控制
@PreAuthorize("@ss.hasPermi('system:user:add')")
public AjaxResult add(@RequestBody SysUser user) {
    // 只有拥有 system:user:add 权限的用户才能访问
}

// 角色控制
@PreAuthorize("@ss.hasRole('admin')")
public AjaxResult adminOnly() {
    // 只有管理员角色才能访问
}
```

#### 3.3.6 数据权限

系统支持5种数据权限范围：

| 范围值 | 说明 | 应用场景 |
|-------|------|---------|
| 1 | 全部数据 | 超级管理员 |
| 2 | 自定义数据权限 | 按部门自定义 |
| 3 | 本部门数据 | 查看本部门数据 |
| 4 | 本部门及以下数据 | 部门经理 |
| 5 | 仅本人数据 | 普通员工 |

使用示例：

```java
@DataScope(deptAlias = "d", userAlias = "u")
public List<User> selectUserList(User user) {
    // SQL会自动拼接数据权限条件
}
```

---

### 3.4 编码规则引擎

#### 3.4.1 功能说明

编码规则引擎是MES系统的核心基础功能，为所有业务单据（工单、入库单、出库单等）提供自动编码生成服务。

#### 3.4.2 设计特点

- ✅ **灵活配置**: 支持图形化配置编码规则
- ✅ **多种组成**: 固定字符、日期、流水号、输入字符
- ✅ **并发安全**: 使用synchronized保证流水号唯一性
- ✅ **策略模式**: 易于扩展新的组成类型

#### 3.4.3 数据库表结构

##### sys_auto_code_rule（编码规则表）

| 字段 | 类型 | 说明 |
|------|------|------|
| rule_id | bigint | 主键 |
| rule_code | varchar(64) | 规则编码（唯一标识）|
| rule_name | varchar(255) | 规则名称 |
| rule_desc | varchar(500) | 规则描述 |
| max_length | int | 编码最大长度 |
| is_padded | char(1) | 是否补齐（Y/N）|
| padded_char | varchar(10) | 补齐字符 |
| padded_method | char(1) | 补齐方式（L左补齐/R右补齐）|
| enable_flag | char(1) | 启用标志 |

##### sys_auto_code_part（编码组成部分表）

| 字段 | 类型 | 说明 |
|------|------|------|
| part_id | bigint | 主键 |
| rule_id | bigint | 规则ID（外键）|
| part_index | int | 组成顺序 |
| part_type | varchar(64) | 组成类型 |
| part_data | varchar(64) | 组成数据 |
| part_length | int | 部分长度 |

**组成类型（part_type）**：

| 类型 | 说明 | part_data示例 |
|------|------|--------------|
| FIXED_CHAR | 固定字符 | "WO-" |
| NOW_DATE | 当前日期 | "yyyyMMdd" |
| SERIAL_NO | 流水号 | "4"（长度）|
| INPUT_CHAR | 输入字符 | - |

##### sys_auto_code_result（编码生成结果表）

| 字段 | 类型 | 说明 |
|------|------|------|
| result_id | bigint | 主键 |
| rule_id | bigint | 规则ID |
| gen_date | varchar(64) | 生成日期 |
| gen_index | int | 生成次数 |
| last_result | varchar(200) | 最后生成的编码 |
| last_serial_no | int | 最后的流水号 |
| last_input_char | varchar(64) | 最后的输入字符 |

#### 3.4.4 核心实现代码

**核心文件**: `ktg-system/src/main/java/com/ktg/system/strategy/AutoCodeUtil.java`

```java
@Service
public class AutoCodeUtil {

    @Autowired
    private IAutoCodeRuleService iAutoCodeRuleService;

    @Autowired
    private IAutoCodePartService iAutoCodePartService;

    @Autowired
    private PartTypeHandler partTypeHandler; // 策略模式处理器

    /**
     * 生成业务编号（线程安全）
     * @param ruleCode 规则编码
     * @param inputCharacter 输入字符（可选）
     * @return 生成的编码
     */
    synchronized
    public String genSerialCode(String ruleCode, String inputCharacter) {
        // 1. 查找编码规则
        SysAutoCodeRule rule = iAutoCodeRuleService.getOne(ruleCode);
        Assert.notNull(rule, "未获取到指定类型:[{}]的业务编码生成规则", ruleCode);

        // 2. 查找规则组成部分
        List<SysAutoCodePart> parts = iAutoCodePartService.listPart(
            new SysAutoCodePart().setRuleId(rule.getRuleId())
        );

        // 3. 按顺序生成各部分
        StringBuilder buff = new StringBuilder();
        parts.forEach(codePart -> {
            codePart.setInputCharacter(inputCharacter);
            String partStr = partTypeHandler.choiceExecute(codePart);
            buff.append(partStr);
        });

        // 4. 补齐操作
        String autoCode = paddingStr(rule, buff);

        // 5. 保存生成结果
        saveAutoCodeResult(rule, autoCode, inputCharacter);

        return autoCode;
    }
}
```

#### 3.4.5 策略模式实现

系统使用策略模式处理不同类型的编码组成部分：

```
PartTypeHandler (策略上下文)
    ├── PartTypeFixCharHandler (固定字符处理器)
    ├── PartTypeNowDateHandler (日期处理器)
    ├── PartTypeSerialNoHandler (流水号处理器)
    └── PartTypeInputCharHandler (输入字符处理器)
```

**文件位置**: `ktg-system/src/main/java/com/ktg/system/strategy/`

#### 3.4.6 配置示例

**示例1：工单编码规则**

| 组成顺序 | 类型 | 数据 | 示例 |
|---------|------|------|------|
| 1 | 固定字符 | "WO-" | WO- |
| 2 | 日期 | "yyyyMMdd" | 20251127 |
| 3 | 流水号 | 长度4 | 0001 |

**生成结果**: `WO-20251127-0001`

**示例2：物料编码规则**

| 组成顺序 | 类型 | 数据 | 示例 |
|---------|------|------|------|
| 1 | 固定字符 | "MAT-" | MAT- |
| 2 | 输入字符 | 物料类型代码 | RM |
| 3 | 流水号 | 长度5 | 00001 |

**生成结果**: `MAT-RM-00001`

#### 3.4.7 API接口

**Controller文件**: `ktg-admin/src/main/java/com/ktg/web/controller/system/SysAutoCodeRuleController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询规则列表 | GET | /system/autocode/list | 分页查询 |
| 查询规则详情 | GET | /system/autocode/{ruleId} | 根据ID查询 |
| 新增规则 | POST | /system/autocode | 创建规则 |
| 修改规则 | PUT | /system/autocode | 更新规则 |
| 删除规则 | DELETE | /system/autocode/{ruleIds} | 删除规则 |
| 生成编码 | POST | /system/autocode/gen | 生成编码 |

#### 3.4.8 前端使用示例

```javascript
// 生成工单编码
genCode() {
  this.$http.post('/system/autocode/gen', {
    ruleCode: 'WORKORDER_CODE',
    inputCharacter: null
  }).then(response => {
    this.form.workorderCode = response.data;
  });
}
```

---

### 3.5 数据字典管理

#### 3.5.1 功能说明

数据字典用于管理系统中的下拉框选项、状态码等配置数据，支持前端动态获取和本地缓存。

#### 3.5.2 数据库表结构

##### sys_dict_type（字典类型表）

| 字段 | 类型 | 说明 |
|------|------|------|
| dict_id | bigint | 主键 |
| dict_name | varchar(100) | 字典名称 |
| dict_type | varchar(100) | 字典类型（唯一标识）|
| status | char(1) | 状态（0正常 1停用）|
| create_by/create_time | - | 创建信息 |
| update_by/update_time | - | 更新信息 |
| remark | varchar(500) | 备注 |

##### sys_dict_data（字典数据表）

| 字段 | 类型 | 说明 |
|------|------|------|
| dict_code | bigint | 主键 |
| dict_sort | int | 字典排序 |
| dict_label | varchar(100) | 字典标签（显示值）|
| dict_value | varchar(100) | 字典键值（实际值）|
| dict_type | varchar(100) | 字典类型（外键）|
| css_class | varchar(100) | 样式属性 |
| list_class | varchar(100) | 表格回显样式 |
| is_default | char(1) | 是否默认（Y/N）|
| status | char(1) | 状态 |

#### 3.5.3 内置字典类型示例

| 字典类型 | 字典名称 | 用途 |
|---------|---------|------|
| sys_user_sex | 用户性别 | 0男,1女,2未知 |
| sys_normal_disable | 系统状态 | 0正常,1停用 |
| sys_job_status | 任务状态 | 0正常,1暂停 |
| sys_yes_no | 系统是否 | Y是,N否 |

#### 3.5.4 API接口

**Controller文件**: `ktg-admin/src/main/java/com/ktg/web/controller/system/SysDictDataController.java`

| 接口 | 方法 | 路径 | 说明 |
|------|------|------|------|
| 查询字典类型 | GET | /system/dict/type/list | 字典类型列表 |
| 查询字典数据 | GET | /system/dict/data/list | 字典数据列表 |
| 根据类型查询 | GET | /system/dict/data/type/{dictType} | 获取字典选项 |
| 新增字典数据 | POST | /system/dict/data | 添加字典项 |
| 修改字典数据 | PUT | /system/dict/data | 更新字典项 |
| 删除字典数据 | DELETE | /system/dict/data/{dictCodes} | 删除字典项 |

#### 3.5.5 前端使用示例

```vue
<template>
  <el-select v-model="form.sex">
    <el-option
      v-for="dict in dict.type.sys_user_sex"
      :key="dict.value"
      :label="dict.label"
      :value="dict.value"
    />
  </el-select>
</template>

<script>
export default {
  dicts: ['sys_user_sex'], // 自动加载字典
  data() {
    return {
      form: {
        sex: ''
      }
    };
  }
};
</script>
```

---

### 3.6 API文档系统（Swagger）

#### 3.6.1 配置说明

系统集成了Swagger 3.0，提供可视化的API文档和在线测试功能。

**配置文件**: `ktg-admin/src/main/java/com/ktg/web/core/config/SwaggerConfig.java`

#### 3.6.2 访问地址

- **Swagger UI**: `http://localhost:8081/swagger-ui/`
- **API文档**: `http://localhost:8081/v3/api-docs`

#### 3.6.3 开关配置

**application.yml**:

```yaml
swagger:
  # 是否开启swagger（生产环境建议关闭）
  enabled: true
  # 请求前缀
  pathMapping: /dev-api
```

#### 3.6.4 注解使用示例

```java
@Api(tags = "用户管理")
@RestController
@RequestMapping("/system/user")
public class SysUserController {

    @ApiOperation("查询用户列表")
    @GetMapping("/list")
    public TableDataInfo list(SysUser user) {
        startPage();
        List<SysUser> list = userService.selectUserList(user);
        return getDataTable(list);
    }

    @ApiOperation("新增用户")
    @PreAuthorize("@ss.hasPermi('system:user:add')")
    @PostMapping
    public AjaxResult add(@Validated @RequestBody SysUser user) {
        return toAjax(userService.insertUser(user));
    }
}
```

**实体类注解**:

```java
@ApiModel("用户对象")
public class SysUser {

    @ApiModelProperty("用户ID")
    private Long userId;

    @ApiModelProperty(value = "用户账号", required = true)
    private String userName;

    @ApiModelProperty("手机号码")
    private String phonenumber;
}
```

#### 3.6.5 认证配置

Swagger已配置支持JWT Token认证：

1. 点击右上角 `Authorize` 按钮
2. 输入Token值（格式：`Bearer <token>`）
3. 点击确认后即可测试需要认证的接口

---

## 四、数据库设计规范

### 4.1 命名规范

#### 表名规范

```
模块前缀_表名

示例:
- sys_user         # 系统用户
- md_item          # 主数据-物料
- pro_workorder    # 生产-工单
- wm_warehouse     # 仓储-仓库
```

#### 模块前缀约定

| 前缀 | 模块 | 示例 |
|------|------|------|
| sys_ | 系统管理 | sys_user, sys_role |
| md_ | 主数据 | md_item, md_vendor |
| wm_ | 仓储管理 | wm_warehouse, wm_inventory |
| pro_ | 生产管理 | pro_workorder, pro_process |
| qc_ | 质量管理 | qc_template, qc_iqc |
| cal_ | 排班管理 | cal_shift, cal_plan |
| eq_ | 设备管理 | eq_machinery, eq_repair |
| dv_ | 设备管理 | dv_machinery, dv_repair |
| tm_ | 工装管理 | tm_tool, tm_tool_type |

#### 字段命名规范

- 使用小写字母和下划线分隔
- 主键统一为 `表名_id`
- 布尔类型字段建议以 `is_`、`has_`、`enable_` 开头
- 日期字段以 `_date` 或 `_time` 结尾

```sql
CREATE TABLE md_item (
    item_id BIGINT PRIMARY KEY,           -- 主键
    item_code VARCHAR(64) NOT NULL,       -- 物料编码
    item_name VARCHAR(255) NOT NULL,      -- 物料名称
    is_enable CHAR(1) DEFAULT '1',        -- 是否启用
    create_time DATETIME,                 -- 创建时间
    update_time DATETIME                  -- 更新时间
);
```

### 4.2 通用字段

所有业务表建议包含以下通用字段：

```sql
create_by VARCHAR(64),          -- 创建人
create_time DATETIME,            -- 创建时间
update_by VARCHAR(64),           -- 更新人
update_time DATETIME,            -- 更新时间
remark VARCHAR(500)              -- 备注
```

### 4.3 数据库索引规范

- 主键自动创建聚集索引
- 外键字段建议创建普通索引
- 频繁查询的字段（如编码、状态）创建索引
- 唯一约束字段创建唯一索引

```sql
-- 唯一索引
CREATE UNIQUE INDEX uk_item_code ON md_item(item_code);

-- 普通索引
CREATE INDEX idx_item_type ON md_item(item_type_id);
CREATE INDEX idx_create_time ON md_item(create_time);

-- 复合索引
CREATE INDEX idx_warehouse_location
    ON wm_inventory(warehouse_id, location_id);
```

---

## 五、开发规范与最佳实践

### 5.1 代码分层规范

```
Controller (控制层)
    ↓ 调用
Service (业务层)
    ↓ 调用
Mapper (数据访问层)
    ↓ 映射
XML (SQL映射文件)
```

#### 各层职责

| 层次 | 职责 | 规范 |
|------|------|------|
| Controller | 接收请求、参数校验、返回结果 | 不包含业务逻辑 |
| Service | 业务逻辑处理、事务控制 | 一个Service对应一个业务领域 |
| Mapper | 数据库CRUD操作 | 只负责数据访问 |

### 5.2 RESTful API设计规范

| 操作 | HTTP方法 | URL示例 | 说明 |
|------|---------|---------|------|
| 查询列表 | GET | /system/user/list | 分页查询 |
| 查询详情 | GET | /system/user/{id} | 根据ID查询 |
| 新增 | POST | /system/user | 创建资源 |
| 修改 | PUT | /system/user | 更新资源 |
| 删除 | DELETE | /system/user/{ids} | 删除资源（支持批量）|

### 5.3 参数校验

使用JSR-303注解进行参数校验：

```java
public class SysUser {

    @NotBlank(message = "用户账号不能为空")
    @Size(min = 1, max = 30, message = "用户账号长度不能超过30个字符")
    private String userName;

    @Email(message = "邮箱格式不正确")
    private String email;

    @Pattern(regexp = "^1[3-9]\\d{9}$", message = "手机号格式不正确")
    private String phonenumber;
}

// Controller中使用@Validated触发校验
@PostMapping
public AjaxResult add(@Validated @RequestBody SysUser user) {
    return toAjax(userService.insertUser(user));
}
```

### 5.4 日志规范

使用`@Log`注解记录操作日志：

```java
@Log(title = "用户管理", businessType = BusinessType.INSERT)
@PostMapping
public AjaxResult add(@RequestBody SysUser user) {
    // 日志会自动记录到sys_oper_log表
    return toAjax(userService.insertUser(user));
}
```

**业务类型枚举**:

| 类型 | 说明 |
|------|------|
| OTHER | 其它 |
| INSERT | 新增 |
| UPDATE | 修改 |
| DELETE | 删除 |
| GRANT | 授权 |
| EXPORT | 导出 |
| IMPORT | 导入 |

### 5.5 事务管理

```java
@Service
public class UserServiceImpl implements IUserService {

    @Transactional(rollbackFor = Exception.class)
    public int insertUser(SysUser user) {
        // 插入用户
        int rows = userMapper.insertUser(user);
        // 插入用户与角色关联
        insertUserRole(user);
        return rows;
    }
}
```

### 5.6 分页查询

使用PageHelper插件：

```java
@GetMapping("/list")
public TableDataInfo list(SysUser user) {
    startPage();  // 开启分页（自动读取pageNum和pageSize参数）
    List<SysUser> list = userService.selectUserList(user);
    return getDataTable(list);  // 返回分页结果
}
```

---

## 六、项目配置文件详解

### 6.1 application.yml 核心配置

**文件位置**: `ktg-admin/src/main/resources/application.yml`

```yaml
# 服务器配置
server:
  port: 8081                    # 服务端口
  servlet:
    context-path: /             # 应用访问路径
  tomcat:
    uri-encoding: UTF-8
    threads:
      max: 800                  # 最大线程数
      min-spare: 100            # 最小空闲线程数

# Spring配置
spring:
  # 数据源配置（在application-druid.yml中）
  profiles:
    active: druid

  # Redis配置
  redis:
    host: localhost
    port: 6379
    database: 0
    timeout: 10s
    lettuce:
      pool:
        max-active: 8
        max-idle: 8
        min-idle: 0

# MyBatis配置
mybatis:
  typeAliasesPackage: com.ktg.**.domain
  mapperLocations: classpath*:mapper/**/*Mapper.xml
  configLocation: classpath:mybatis/mybatis-config.xml

# PageHelper分页配置
pagehelper:
  helperDialect: mysql
  supportMethodsArguments: true
  params: count=countSql

# Token配置
token:
  header: Authorization
  secret: abcdefghijklmnopqrstuvwxyz  # 生产环境务必修改
  expireTime: 30                      # 过期时间（分钟）

# Swagger配置
swagger:
  enabled: true                       # 生产环境建议关闭
  pathMapping: /dev-api
```

### 6.2 数据源配置

**文件位置**: `ktg-admin/src/main/resources/application-druid.yml`

```yaml
spring:
  datasource:
    type: com.alibaba.druid.pool.DruidDataSource
    driverClassName: com.mysql.cj.jdbc.Driver
    druid:
      # 主数据源
      master:
        url: jdbc:mysql://localhost:3306/messys?useUnicode=true&characterEncoding=utf8&zeroDateTimeBehavior=convertToNull&useSSL=true&serverTimezone=GMT%2B8
        username: root
        password: 123456
      # 连接池配置
      initialSize: 5
      minIdle: 10
      maxActive: 20
      maxWait: 60000
```

---

## 七、前端架构说明

### 7.1 技术栈

**前端目录**: `c:\Users\31591\Desktop\MES\frontend`

| 技术 | 版本 | 说明 |
|------|------|------|
| Vue | 2.x | 前端框架 |
| Element UI | 2.x | UI组件库 |
| Axios | - | HTTP请求库 |
| Vue Router | - | 路由管理 |
| Vuex | - | 状态管理 |

### 7.2 目录结构

```
frontend/
├── public/                 # 静态资源
├── src/
│   ├── api/               # API接口定义
│   ├── assets/            # 资源文件
│   ├── components/        # 公共组件
│   ├── directive/         # 自定义指令
│   ├── layout/            # 布局组件
│   ├── router/            # 路由配置
│   ├── store/             # Vuex状态管理
│   ├── utils/             # 工具类
│   ├── views/             # 页面组件
│   ├── App.vue            # 根组件
│   └── main.js            # 入口文件
├── vue.config.js          # Vue配置文件
└── package.json           # 依赖配置
```

### 7.3 API请求封装

```javascript
// src/api/system/user.js
import request from '@/utils/request'

// 查询用户列表
export function listUser(query) {
  return request({
    url: '/system/user/list',
    method: 'get',
    params: query
  })
}

// 新增用户
export function addUser(data) {
  return request({
    url: '/system/user',
    method: 'post',
    data: data
  })
}
```

### 7.4 请求拦截器

```javascript
// src/utils/request.js
import axios from 'axios'
import { getToken } from '@/utils/auth'

const service = axios.create({
  baseURL: process.env.VUE_APP_BASE_API,
  timeout: 10000
})

// 请求拦截器
service.interceptors.request.use(
  config => {
    // 自动携带Token
    if (getToken()) {
      config.headers['Authorization'] = 'Bearer ' + getToken()
    }
    return config
  },
  error => {
    return Promise.reject(error)
  }
)

// 响应拦截器
service.interceptors.response.use(
  response => {
    const res = response.data
    if (res.code !== 200) {
      Message.error(res.msg)
      return Promise.reject(new Error(res.msg))
    }
    return res
  },
  error => {
    Message.error(error.message)
    return Promise.reject(error)
  }
)

export default service
```

### 7.5 字典数据使用

```vue
<template>
  <div>
    <el-select v-model="form.sex">
      <el-option
        v-for="dict in dict.type.sys_user_sex"
        :key="dict.value"
        :label="dict.label"
        :value="dict.value"
      />
    </el-select>
  </div>
</template>

<script>
export default {
  dicts: ['sys_user_sex'],  // 自动加载字典
  data() {
    return {
      form: { sex: '' }
    }
  }
}
</script>
```

### 7.6 权限指令

```vue
<template>
  <div>
    <!-- 按钮权限控制 -->
    <el-button
      v-hasPermi="['system:user:add']"
      @click="handleAdd">
      新增
    </el-button>

    <!-- 角色权限控制 -->
    <el-button
      v-hasRole="['admin']"
      @click="handleDelete">
      删除
    </el-button>
  </div>
</template>
```

---

## 八、启动与部署

### 8.1 开发环境准备

#### 必需软件

| 软件 | 版本要求 | 下载地址 |
|------|---------|---------|
| JDK | 1.8+ | https://www.oracle.com/java/technologies/javase-downloads.html |
| Maven | 3.6+ | https://maven.apache.org/download.cgi |
| MySQL | 8.0+ | https://dev.mysql.com/downloads/mysql/ |
| Redis | 最新版 | https://redis.io/download |
| Node.js | 14+ | https://nodejs.org/ |
| IDE | IDEA/Eclipse | https://www.jetbrains.com/idea/ |

### 8.2 数据库初始化

1. **创建数据库**

```sql
CREATE DATABASE messys DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
```

2. **导入SQL脚本**

执行 `sql/` 目录下的SQL文件（按顺序执行）

3. **验证表结构**

```sql
USE messys;
SHOW TABLES;
-- 应该看到140+张表
```

### 8.3 后端启动步骤

#### 方式一：IDEA启动

1. 打开项目 `ktg-mes-master`
2. Maven导入依赖（等待下载完成）
3. 修改数据库配置 `application-druid.yml`
4. 修改Redis配置 `application.yml`
5. 运行 `RuoYiApplication.java` 主类
6. 看到启动成功提示：
```
(♥◠‿◠)ﾉﾞ  KTM-MES启动成功   ლ(´ڡ`ლ)ﾞ
```

#### 方式二：Maven命令启动

```bash
cd c:\Users\31591\Desktop\MES\backend\ktg-mes-master

# 清理编译
mvn clean install

# 启动项目
cd ktg-admin
mvn spring-boot:run
```

#### 方式三：打包部署

```bash
# 打包
mvn clean package

# 运行jar包
cd ktg-admin/target
java -jar ktg-admin.jar
```

### 8.4 前端启动步骤

```bash
cd c:\Users\31591\Desktop\MES\frontend

# 安装依赖（首次）
npm install

# 启动开发服务器
npm run dev

# 编译生产环境
npm run build:prod
```

访问地址: `http://localhost:80`

### 8.5 默认账号

| 角色 | 账号 | 密码 | 说明 |
|------|------|------|------|
| 超级管理员 | admin | admin123 | 拥有所有权限 |

### 8.6 接口测试

访问Swagger文档: `http://localhost:8081/swagger-ui/`

---

## 九、常见问题与解决方案

### 9.1 数据库连接失败

**问题**: `Communications link failure`

**解决方案**:
1. 检查MySQL服务是否启动
2. 确认数据库地址、端口、账号密码正确
3. 检查防火墙设置
4. 检查MySQL是否允许远程连接

```sql
-- 授权远程访问（如需要）
GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' IDENTIFIED BY 'password';
FLUSH PRIVILEGES;
```

### 9.2 Redis连接失败

**问题**: `Unable to connect to Redis`

**解决方案**:
1. 确认Redis服务已启动
2. 检查Redis配置文件中的bind地址
3. 如有密码，确保配置文件中已设置

```bash
# Windows启动Redis
redis-server.exe redis.windows.conf

# Linux启动Redis
redis-server /etc/redis/redis.conf
```

### 9.3 Maven依赖下载慢

**解决方案**: 配置阿里云镜像

编辑 `settings.xml`:

```xml
<mirrors>
  <mirror>
    <id>aliyun</id>
    <mirrorOf>central</mirrorOf>
    <name>aliyun maven</name>
    <url>https://maven.aliyun.com/repository/public</url>
  </mirror>
</mirrors>
```

### 9.4 Token过期问题

**问题**: 频繁提示登录过期

**解决方案**: 调整Token过期时间

```yaml
# application.yml
token:
  expireTime: 720  # 改为12小时
```

### 9.5 跨域问题

**问题**: `CORS policy: No 'Access-Control-Allow-Origin'`

**解决方案**: 已配置跨域支持

```java
// CorsConfig.java（框架已实现）
@Configuration
public class CorsConfig {
    @Bean
    public CorsFilter corsFilter() {
        CorsConfiguration config = new CorsConfiguration();
        config.setAllowCredentials(true);
        config.addAllowedOriginPattern("*");
        config.addAllowedHeader("*");
        config.addAllowedMethod("*");
        // ...
    }
}
```

---

## 十、性能优化建议

### 10.1 数据库优化

1. **索引优化**
   - 为常用查询字段添加索引
   - 避免过多索引影响写入性能
   - 定期分析慢查询日志

2. **SQL优化**
   - 避免SELECT *
   - 使用分页查询
   - 合理使用JOIN
   - 避免N+1查询

### 10.2 缓存策略

1. **Redis缓存**
   - 字典数据缓存（已实现）
   - 用户权限缓存
   - 热点数据缓存

2. **缓存示例**

```java
@Cacheable(cacheNames = "dict", key = "#dictType")
public List<SysDictData> selectDictDataByType(String dictType) {
    return dictDataMapper.selectDictDataByType(dictType);
}
```

### 10.3 代码优化

1. **避免重复查询**
```java
// 不推荐
for (WorkOrder wo : workOrders) {
    Item item = itemService.getById(wo.getItemId());
    // ...
}

// 推荐
List<Long> itemIds = workOrders.stream()
    .map(WorkOrder::getItemId)
    .collect(Collectors.toList());
List<Item> items = itemService.listByIds(itemIds);
Map<Long, Item> itemMap = items.stream()
    .collect(Collectors.toMap(Item::getItemId, i -> i));
```

2. **异步处理**
```java
@Async
public void sendNotification(String message) {
    // 异步发送通知
}
```

---

## 十一、安全建议

### 11.1 生产环境配置

1. **修改默认密码**
   - 数据库密码
   - Redis密码
   - 管理员密码

2. **修改Token密钥**

```yaml
token:
  secret: 使用复杂的随机字符串（至少32位）
```

3. **关闭Swagger**

```yaml
swagger:
  enabled: false
```

4. **开启HTTPS**

### 11.2 SQL注入防护

使用MyBatis预编译（已实现）：

```xml
<!-- 推荐：使用#{}预编译 -->
<select id="selectUserById" resultType="SysUser">
    SELECT * FROM sys_user WHERE user_id = #{userId}
</select>

<!-- 避免：使用${}拼接 -->
<select id="selectUserByName" resultType="SysUser">
    SELECT * FROM sys_user WHERE user_name = '${userName}'
</select>
```

### 11.3 XSS防护

系统已配置XSS过滤器（已实现）：

```java
@Configuration
public class FilterConfig {
    @Bean
    public FilterRegistrationBean xssFilterRegistration() {
        FilterRegistrationBean registration = new FilterRegistrationBean();
        registration.setFilter(new XssFilter());
        registration.addUrlPatterns("/*");
        return registration;
    }
}
```

---

## 十二、后续开发指引

### 12.1 新增业务模块步骤

1. **创建数据库表**
   - 遵循命名规范
   - 添加通用字段
   - 创建必要索引

2. **使用代码生成器**
   - 访问菜单：系统工具 → 代码生成
   - 导入数据表
   - 配置生成信息
   - 生成代码并下载

3. **实现业务逻辑**
   - 在Service层编写业务代码
   - 添加事务控制
   - 实现复杂查询

4. **编写接口文档**
   - 添加Swagger注解
   - 测试接口
   - 编写前端页面

### 12.2 Phase 2开发准备

**下一阶段目标**: 核心主数据（第3-5周）

需要实现的功能：
1. ✅ 计量单位管理
2. ✅ 物料产品分类
3. ✅ 物料产品管理（含BOM）
4. ✅ 供应商/客户管理
5. ✅ 车间/工作站设置

**注意**: 数据库表已存在，大部分功能已实现，需重点关注：
- BOM多级结构的递归查询优化
- 主数据的级联删除控制
- 数据权限的应用

---

## 十三、附录

### 13.1 相关文档

| 文档 | 位置 |
|------|------|
| 数据库设计文档 | `sql/数据库设计.md` |
| 接口文档 | `http://localhost:8081/swagger-ui/` |
| 开发手册 | `docs/开发手册.md` |

### 13.2 技术支持

- **阿里巴巴Java开发手册**: https://github.com/alibaba/p3c
- **Spring Boot官方文档**: https://spring.io/projects/spring-boot
- **MyBatis官方文档**: https://mybatis.org/mybatis-3/zh/index.html
- **Element UI文档**: https://element.eleme.cn/#/zh-CN

### 13.3 代码仓库

- **项目地址**: `c:\Users\31591\Desktop\MES`
- **后端目录**: `backend\ktg-mes-master`
- **前端目录**: `frontend`

---

## 十四、总结

### 14.1 Phase 1成果

✅ **已完成**:
- 完整的Spring Boot项目架构
- 基于RBAC的用户权限系统
- 灵活的编码规则引擎
- 数据字典管理系统
- 全局异常处理和统一返回格式
- Swagger API文档系统
- 完善的开发规范和最佳实践

✅ **技术亮点**:
- Maven多模块架构，代码组织清晰
- 策略模式实现编码规则，易于扩展
- JWT + Spring Security 安全认证
- MyBatis + PageHelper 高效数据访问
- Redis缓存提升性能

✅ **质量保证**:
- 统一的异常处理机制
- 完善的参数校验
- 操作日志记录
- 代码规范遵循阿里巴巴开发手册

### 14.2 下一步工作

**Phase 2: 核心主数据（第3-5周）**

重点任务：
1. 完善物料BOM多级结构的性能优化
2. 实现主数据之间的关联关系
3. 添加数据权限控制
4. 编写单元测试

**建议**:
- 每周进行代码评审
- 定期进行数据库备份
- 关注系统性能指标
- 及时更新技术文档

---

**文档编制人**: Claude
**审核状态**: 待审核
**最后更新**: 2025-11-27

---

**版权说明**: 本文档为MES项目内部技术文档，仅供团队成员使用。
