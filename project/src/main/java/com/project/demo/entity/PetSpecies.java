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
 * 宠物种类：(PetSpecies)表实体类
 *
 */
@TableName("`pet_species`")
@Data
@EqualsAndHashCode(callSuper = false)
public class PetSpecies implements Serializable {

    // PetSpecies编号
    @TableId(value = "pet_species_id", type = IdType.AUTO)
    private Integer pet_species_id;

    // 种类名称
    @TableField(value = "`category_name`")
    private String category_name;










    // 更新时间
    @TableField(value = "update_time")
    private Timestamp update_time;

    // 创建时间
    @TableField(value = "create_time")
    private Timestamp create_time;







}
