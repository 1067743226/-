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
 * 流浪动物：(WanderingAnimals)表实体类
 *
 */
@TableName("`wandering_animals`")
@Data
@EqualsAndHashCode(callSuper = false)
public class WanderingAnimals implements Serializable {

    // WanderingAnimals编号
    @TableId(value = "wandering_animals_id", type = IdType.AUTO)
    private Integer wandering_animals_id;

    // 动物编号
    @TableField(value = "`animal_number`")
    private String animal_number;
    // 动物昵称
    @TableField(value = "`animal_nickname`")
    private String animal_nickname;
    // 动物种类
    @TableField(value = "`animal_species`")
    private String animal_species;
    // 动物照片
    @TableField(value = "`animal_photos`")
    private String animal_photos;
    // 发现日期
    @TableField(value = "`discovery_date`")
    private Timestamp discovery_date;
    // 安置地点
    @TableField(value = "`placement_location`")
    private String placement_location;
    // 动物详情
    @TableField(value = "`animal_details`")
    private String animal_details;


    // 点赞数
    @TableField(value = "praise_len")
    private Integer praise_len;








    // 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;







}
