package com.ktg.mes.pro.domain;

import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
import com.ktg.common.core.domain.BaseEntity;

/**
 * 工艺路线工序关系对象 pro_route_process
 *
 * @author ktg
 * @date 2025-11-29
 */
public class ProRouteProcess extends BaseEntity
{
    private static final long serialVersionUID = 1L;

    /** 记录ID */
    private Long recordId;

    /** 工艺路线ID */
    private Long routeId;

    /** 工序ID */
    private Long processId;

    /** 工序编码 */
    private String processCode;

    /** 工序名称 */
    private String processName;

    /** 顺序编号 */
    private Integer orderNum;

    /** 下一工序ID */
    private Long nextProcessId;

    /** 下一工序编码 */
    private String nextProcessCode;

    /** 下一工序名称 */
    private String nextProcessName;

    /** 链接类型 */
    private String linkType;

    /** 默认准备时间 */
    private Integer defaultPreTime;

    /** 默认等待时间 */
    private Integer defaultSufTime;

    /** 颜色代码 */
    private String colorCode;

    /** 关键工序标识 */
    private String keyFlag;

    /** 是否质检 */
    private String isCheck;

    /** 预留字段1 */
    private String attr1;

    /** 预留字段2 */
    private String attr2;

    /** 预留字段3 */
    private Integer attr3;

    /** 预留字段4 */
    private Integer attr4;

    public void setRecordId(Long recordId)
    {
        this.recordId = recordId;
    }

    public Long getRecordId()
    {
        return recordId;
    }

    public void setRouteId(Long routeId)
    {
        this.routeId = routeId;
    }

    public Long getRouteId()
    {
        return routeId;
    }

    public void setProcessId(Long processId)
    {
        this.processId = processId;
    }

    public Long getProcessId()
    {
        return processId;
    }

    public void setProcessCode(String processCode)
    {
        this.processCode = processCode;
    }

    public String getProcessCode()
    {
        return processCode;
    }

    public void setProcessName(String processName)
    {
        this.processName = processName;
    }

    public String getProcessName()
    {
        return processName;
    }

    public void setOrderNum(Integer orderNum)
    {
        this.orderNum = orderNum;
    }

    public Integer getOrderNum()
    {
        return orderNum;
    }

    public void setNextProcessId(Long nextProcessId)
    {
        this.nextProcessId = nextProcessId;
    }

    public Long getNextProcessId()
    {
        return nextProcessId;
    }

    public void setNextProcessCode(String nextProcessCode)
    {
        this.nextProcessCode = nextProcessCode;
    }

    public String getNextProcessCode()
    {
        return nextProcessCode;
    }

    public void setNextProcessName(String nextProcessName)
    {
        this.nextProcessName = nextProcessName;
    }

    public String getNextProcessName()
    {
        return nextProcessName;
    }

    public void setLinkType(String linkType)
    {
        this.linkType = linkType;
    }

    public String getLinkType()
    {
        return linkType;
    }

    public void setDefaultPreTime(Integer defaultPreTime)
    {
        this.defaultPreTime = defaultPreTime;
    }

    public Integer getDefaultPreTime()
    {
        return defaultPreTime;
    }

    public void setDefaultSufTime(Integer defaultSufTime)
    {
        this.defaultSufTime = defaultSufTime;
    }

    public Integer getDefaultSufTime()
    {
        return defaultSufTime;
    }

    public void setColorCode(String colorCode)
    {
        this.colorCode = colorCode;
    }

    public String getColorCode()
    {
        return colorCode;
    }

    public void setKeyFlag(String keyFlag)
    {
        this.keyFlag = keyFlag;
    }

    public String getKeyFlag()
    {
        return keyFlag;
    }

    public void setIsCheck(String isCheck)
    {
        this.isCheck = isCheck;
    }

    public String getIsCheck()
    {
        return isCheck;
    }

    public void setAttr1(String attr1)
    {
        this.attr1 = attr1;
    }

    public String getAttr1()
    {
        return attr1;
    }

    public void setAttr2(String attr2)
    {
        this.attr2 = attr2;
    }

    public String getAttr2()
    {
        return attr2;
    }

    public void setAttr3(Integer attr3)
    {
        this.attr3 = attr3;
    }

    public Integer getAttr3()
    {
        return attr3;
    }

    public void setAttr4(Integer attr4)
    {
        this.attr4 = attr4;
    }

    public Integer getAttr4()
    {
        return attr4;
    }

    @Override
    public String toString() {
        return new ToStringBuilder(this,ToStringStyle.MULTI_LINE_STYLE)
            .append("recordId", getRecordId())
            .append("routeId", getRouteId())
            .append("processId", getProcessId())
            .append("processCode", getProcessCode())
            .append("processName", getProcessName())
            .append("orderNum", getOrderNum())
            .append("nextProcessId", getNextProcessId())
            .append("nextProcessCode", getNextProcessCode())
            .append("nextProcessName", getNextProcessName())
            .append("linkType", getLinkType())
            .append("defaultPreTime", getDefaultPreTime())
            .append("defaultSufTime", getDefaultSufTime())
            .append("colorCode", getColorCode())
            .append("keyFlag", getKeyFlag())
            .append("isCheck", getIsCheck())
            .append("remark", getRemark())
            .append("attr1", getAttr1())
            .append("attr2", getAttr2())
            .append("attr3", getAttr3())
            .append("attr4", getAttr4())
            .append("createBy", getCreateBy())
            .append("createTime", getCreateTime())
            .append("updateBy", getUpdateBy())
            .append("updateTime", getUpdateTime())
            .toString();
    }
}
