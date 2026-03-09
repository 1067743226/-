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
 * 联系反馈：(ContactFeedback)表实体类
 *
 */
@TableName("`contact_feedback`")
@Data
@EqualsAndHashCode(callSuper = false)
public class ContactFeedback implements Serializable {

    // ContactFeedback编号
    @TableId(value = "contact_feedback_id", type = IdType.AUTO)
    private Integer contact_feedback_id;

    // 注册用户
    @TableField(value = "`registered_users`")
    private Integer registered_users;
    // 用户姓名
    @TableField(value = "`user_name`")
    private String user_name;
    // 手机号码
    @TableField(value = "`mobile_phone_number`")
    private String mobile_phone_number;
    // 反馈时间
    @TableField(value = "`feedback_time`")
    private Timestamp feedback_time;
    // 反馈类型
    @TableField(value = "`feedback_type`")
    private String feedback_type;
    // 上传图片
    @TableField(value = "`upload_images`")
    private String upload_images;
    // 反馈内容
    @TableField(value = "`feedback_content`")
    private String feedback_content;
    // 回复内容
    @TableField(value = "`reply_content`")
    private String reply_content;










    // 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;







}
