#!/bin/bash
# 前后端API对接检查脚本

echo "=== MES系统前后端API对接检查 ==="
echo ""

# 定义模块路径映射
declare -A modules
modules["主数据-客户"]="md/client"
modules["主数据-供应商"]="md/vendor"
modules["主数据-物料"]="md/mditem"
modules["主数据-BOM"]="md/bom"
modules["主数据-工位"]="md/workstation"
modules["主数据-车间"]="md/workshop"
modules["主数据-计量单位"]="md/unitmeasure"
modules["主数据-物料分类"]="md/itemtype"
modules["仓储-仓库设置"]="wm/warehouse"
modules["仓储-库区设置"]="wm/location"
modules["仓储-库位设置"]="wm/area"
modules["仓储-库存现有量"]="wm/wmstock"
modules["仓储-物料入库"]="wm/itemrecpt"
modules["仓储-产品入库"]="wm/productrecpt"
modules["仓储-产品销售出库"]="wm/productsalse"
modules["仓储-生产退料"]="wm/rtissue"
modules["仓储-销售退货"]="wm/rtsalse"
modules["仓储-退供应商"]="wm/rtvendor"
modules["设备-设备台账"]="dv/machinery"
modules["设备-设备分类"]="dv/machinerytype"
modules["设备-点检项目"]="dv/subject"
modules["设备-点检计划"]="dv/checkplan"
modules["设备-维修记录"]="dv/repair"
modules["工装夹具-工装设置"]="tm/tool"
modules["工装夹具-工装分类"]="tm/tooltype"
modules["质量-来料检验"]="qc/ipqc"
modules["质量-过程检验"]="qc/pendinginspect"
modules["质量-出货检验"]="qc/oqc"
modules["质量-缺陷记录"]="qc/defectrecord"

check_count=0
pass_count=0
fail_count=0

for module_name in "${!modules[@]}"; do
    module_path="${modules[$module_name]}"
    vue_file="/d/programs/MES/frontend/src/views/mes/${module_path}/index.vue"
    api_file="/d/programs/MES/frontend/src/api/mes/${module_path}.js"

    # 只检查存在的文件(排除占位页面)
    if [ -f "$vue_file" ] && ! grep -q "开发中" "$vue_file" 2>/dev/null; then
        check_count=$((check_count + 1))

        # 检查是否有API文件
        if [ ! -f "$api_file" ]; then
            echo "❌ $module_name: 缺少API文件"
            fail_count=$((fail_count + 1))
            continue
        fi

        # 检查新增按钮是否有@click
        if grep -q "icon=\"el-icon-plus\"" "$vue_file"; then
            if grep -B5 "icon=\"el-icon-plus\"" "$vue_file" | grep -q "@click="; then
                pass_count=$((pass_count + 1))
            else
                echo "❌ $module_name: 新增按钮缺少@click事件"
                fail_count=$((fail_count + 1))
            fi
        fi
    fi
done

echo ""
echo "=== 检查完成 ==="
echo "总检查模块: $check_count"
echo "通过: $pass_count"
echo "失败: $fail_count"
