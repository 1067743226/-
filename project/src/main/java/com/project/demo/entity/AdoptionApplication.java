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
 * 领养申请：(AdoptionApplication)表实体类
 *
 */
@TableName("`adoption_application`")
@Data
@EqualsAndHashCode(callSuper = false)
public class AdoptionApplication implements Serializable {

    // AdoptionApplication编号
    @TableId(value = "adoption_application_id", type = IdType.AUTO)
    private Integer adoption_application_id;

    // 申请用户
    @TableField(value = "`applying_for_users`")
    private Integer applying_for_users;
    // 用户姓名
    @TableField(value = "`user_name`")
    private String user_name;
    // 用户性别
    @TableField(value = "`user_gender`")
    private String user_gender;
    // 手机号码
    @TableField(value = "`mobile_phone_number`")
    private String mobile_phone_number;
    // 动物编号
    @TableField(value = "`animal_number`")
    private String animal_number;
    // 动物昵称
    @TableField(value = "`animal_nickname`")
    private String animal_nickname;
    // 动物种类
    @TableField(value = "`animal_species`")
    private String animal_species;
    // 安置地点
    @TableField(value = "`placement_location`")
    private String placement_location;
    // 申请单号
    @TableField(value = "`application_number`")
    private String application_number;
    // 申请时间
    @TableField(value = "`application_time`")
    private Timestamp application_time;
    // 领养理由
    @TableField(value = "`reason_for_adoption`")
    private String reason_for_adoption;



    // 审核状态
    @TableField(value = "examine_state")
    private String examine_state;



    // 审核回复
    @TableField(value = "examine_reply")
    private String examine_reply;




    // 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;







}
