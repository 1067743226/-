package com.project.demo.entity;

import com.alibaba.fastjson.annotation.JSONField;
import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.*;

import java.io.Serializable;
import java.sql.Timestamp;


/**
 * 丢失启事：(LostNotice)表实体类
 *
 */
@TableName("`lost_notice`")
@Data
@EqualsAndHashCode(callSuper = false)
public class LostNotice implements Serializable {

    // LostNotice编号
    @TableId(value = "lost_notice_id", type = IdType.AUTO)
    private Integer lost_notice_id;

    // 挂失编号
    @TableField(value = "`loss_reporting_number`")
    private String loss_reporting_number;
    // 宠物昵称
    @TableField(value = "`pet_nickname`")
    private String pet_nickname;
    // 宠物种类
    @TableField(value = "`pet_species`")
    private String pet_species;
    // 宠物照片
    @TableField(value = "`pet_photos`")
    private String pet_photos;
    // 挂失日期
    @TableField(value = "`reported_loss_date`")
    private Timestamp reported_loss_date;
    // 丢失描述
    @TableField(value = "`lost_description`")
    private String lost_description;










    // 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;







}
