package com.ktg.mes.pro.domain;

import java.util.Date;
import org.apache.commons.lang3.builder.ToStringBuilder;
import org.apache.commons.lang3.builder.ToStringStyle;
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
    private static final long serialVersionUID = 1L;

    /** 记录ID */
    private Long recordId;

    /** 报工类型 */
    @Excel(name = "报工类型")
    private String feedbackType;

    /** 报工单编号 */
    @Excel(name = "报工单编号")
    private String feedbackCode;

    /** 工作站ID */
    @Excel(name = "工作站ID")
    private Long workstationId;

    /** 工作站编码 */
    @Excel(name = "工作站编码")
    private String workstationCode;

    /** 工作站名称 */
    @Excel(name = "工作站名称")
    private String workstationName;

    /** 生产工单ID */
    @Excel(name = "生产工单ID")
    private Long workorderId;

    /** 生产工单编码 */
    @Excel(name = "生产工单编码")
    private String workorderCode;

    /** 生产工单名称 */
    @Excel(name = "生产工单名称")
    private String workorderName;

    /** 工艺路线ID */
    @Excel(name = "工艺路线ID")
    private Long routeId;

    /** 工艺路线编码 */
    @Excel(name = "工艺路线编码")
    private String routeCode;

    /** 工序ID */
    @Excel(name = "工序ID")
    private Long processId;

    /** 工序编码 */
    @Excel(name = "工序编码")
    private String processCode;

    /** 工序名称 */
    @Excel(name = "工序名称")
    private String processName;

    /** 生产任务ID */
    @Excel(name = "生产任务ID")
    private Long taskId;

    /** 生产任务编码 */
    @Excel(name = "生产任务编码")
    private String taskCode;

    /** 产品物料ID */
    @Excel(name = "产品物料ID")
    private Long itemId;

    /** 产品物料编码 */
    @Excel(name = "产品物料编码")
    private String itemCode;

    /** 产品物料名称 */
    @Excel(name = "产品物料名称")
    private String itemName;

    /** 单位 */
    @Excel(name = "单位")
    private String unitOfMeasure;

    /** 规格型号 */
    @Excel(name = "规格型号")
    private String specification;

    /** 排产数量 */
    @Excel(name = "排产数量")
    private Double quantity;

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

    /** 报工人昵称 */
    @Excel(name = "报工人昵称")
    private String nickName;

    /** 报工途径 */
    @Excel(name = "报工途径")
    private String feedbackChannel;

    /** 报工时间 */
    @JsonFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    @Excel(name = "报工时间", width = 30, dateFormat = "yyyy-MM-dd HH:mm:ss")
    private Date feedbackTime;

    /** 记录人用户名 */
    @Excel(name = "记录人用户名")
    private String recordUser;

    /** 记录人昵称 */
    @Excel(name = "记录人昵称")
    private String recordNick;

    /** 单据状态 */
    @Excel(name = "单据状态")
    private String status;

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

    public void setFeedbackType(String feedbackType)
    {
        this.feedbackType = feedbackType;
    }

    public String getFeedbackType()
    {
        return feedbackType;
    }

    public void setFeedbackCode(String feedbackCode)
    {
        this.feedbackCode = feedbackCode;
    }

    public String getFeedbackCode()
    {
        return feedbackCode;
    }

    public void setWorkstationId(Long workstationId)
    {
        this.workstationId = workstationId;
    }

    public Long getWorkstationId()
    {
        return workstationId;
    }

    public void setWorkstationCode(String workstationCode)
    {
        this.workstationCode = workstationCode;
    }

    public String getWorkstationCode()
    {
        return workstationCode;
    }

    public void setWorkstationName(String workstationName)
    {
        this.workstationName = workstationName;
    }

    public String getWorkstationName()
    {
        return workstationName;
    }

    public void setWorkorderId(Long workorderId)
    {
        this.workorderId = workorderId;
    }

    public Long getWorkorderId()
    {
        return workorderId;
    }

    public void setWorkorderCode(String workorderCode)
    {
        this.workorderCode = workorderCode;
    }

    public String getWorkorderCode()
    {
        return workorderCode;
    }

    public void setWorkorderName(String workorderName)
    {
        this.workorderName = workorderName;
    }

    public String getWorkorderName()
    {
        return workorderName;
    }

    public void setRouteId(Long routeId)
    {
        this.routeId = routeId;
    }

    public Long getRouteId()
    {
        return routeId;
    }

    public void setRouteCode(String routeCode)
    {
        this.routeCode = routeCode;
    }

    public String getRouteCode()
    {
        return routeCode;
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

    public void setTaskId(Long taskId)
    {
        this.taskId = taskId;
    }

    public Long getTaskId()
    {
        return taskId;
    }

    public void setTaskCode(String taskCode)
    {
        this.taskCode = taskCode;
    }

    public String getTaskCode()
    {
        return taskCode;
    }

    public void setItemId(Long itemId)
    {
        this.itemId = itemId;
    }

    public Long getItemId()
    {
        return itemId;
    }

    public void setItemCode(String itemCode)
    {
        this.itemCode = itemCode;
    }

    public String getItemCode()
    {
        return itemCode;
    }

    public void setItemName(String itemName)
    {
        this.itemName = itemName;
    }

    public String getItemName()
    {
        return itemName;
    }

    public void setUnitOfMeasure(String unitOfMeasure)
    {
        this.unitOfMeasure = unitOfMeasure;
    }

    public String getUnitOfMeasure()
    {
        return unitOfMeasure;
    }

    public void setSpecification(String specification)
    {
        this.specification = specification;
    }

    public String getSpecification()
    {
        return specification;
    }

    public void setQuantity(Double quantity)
    {
        this.quantity = quantity;
    }

    public Double getQuantity()
    {
        return quantity;
    }

    public void setQuantityFeedback(Double quantityFeedback)
    {
        this.quantityFeedback = quantityFeedback;
    }

    public Double getQuantityFeedback()
    {
        return quantityFeedback;
    }

    public void setQuantityQualified(Double quantityQualified)
    {
        this.quantityQualified = quantityQualified;
    }

    public Double getQuantityQualified()
    {
        return quantityQualified;
    }

    public void setQuantityUnquanlified(Double quantityUnquanlified)
    {
        this.quantityUnquanlified = quantityUnquanlified;
    }

    public Double getQuantityUnquanlified()
    {
        return quantityUnquanlified;
    }

    public void setQuantityUncheck(Double quantityUncheck)
    {
        this.quantityUncheck = quantityUncheck;
    }

    public Double getQuantityUncheck()
    {
        return quantityUncheck;
    }

    public void setUserName(String userName)
    {
        this.userName = userName;
    }

    public String getUserName()
    {
        return userName;
    }

    public void setNickName(String nickName)
    {
        this.nickName = nickName;
    }

    public String getNickName()
    {
        return nickName;
    }

    public void setFeedbackChannel(String feedbackChannel)
    {
        this.feedbackChannel = feedbackChannel;
    }

    public String getFeedbackChannel()
    {
        return feedbackChannel;
    }

    public void setFeedbackTime(Date feedbackTime)
    {
        this.feedbackTime = feedbackTime;
    }

    public Date getFeedbackTime()
    {
        return feedbackTime;
    }

    public void setRecordUser(String recordUser)
    {
        this.recordUser = recordUser;
    }

    public String getRecordUser()
    {
        return recordUser;
    }

    public void setRecordNick(String recordNick)
    {
        this.recordNick = recordNick;
    }

    public String getRecordNick()
    {
        return recordNick;
    }

    public void setStatus(String status)
    {
        this.status = status;
    }

    public String getStatus()
    {
        return status;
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
            .append("feedbackType", getFeedbackType())
            .append("feedbackCode", getFeedbackCode())
            .append("workstationId", getWorkstationId())
            .append("workstationCode", getWorkstationCode())
            .append("workstationName", getWorkstationName())
            .append("workorderId", getWorkorderId())
            .append("workorderCode", getWorkorderCode())
            .append("workorderName", getWorkorderName())
            .append("routeId", getRouteId())
            .append("routeCode", getRouteCode())
            .append("processId", getProcessId())
            .append("processCode", getProcessCode())
            .append("processName", getProcessName())
            .append("taskId", getTaskId())
            .append("taskCode", getTaskCode())
            .append("itemId", getItemId())
            .append("itemCode", getItemCode())
            .append("itemName", getItemName())
            .append("unitOfMeasure", getUnitOfMeasure())
            .append("specification", getSpecification())
            .append("quantity", getQuantity())
            .append("quantityFeedback", getQuantityFeedback())
            .append("quantityQualified", getQuantityQualified())
            .append("quantityUnquanlified", getQuantityUnquanlified())
            .append("quantityUncheck", getQuantityUncheck())
            .append("userName", getUserName())
            .append("nickName", getNickName())
            .append("feedbackChannel", getFeedbackChannel())
            .append("feedbackTime", getFeedbackTime())
            .append("recordUser", getRecordUser())
            .append("recordNick", getRecordNick())
            .append("status", getStatus())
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
