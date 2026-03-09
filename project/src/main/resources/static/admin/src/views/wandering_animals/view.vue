<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="user_group === '管理员' || $check_field('get','animal_number') || $check_field('add','animal_number') || $check_field('set','animal_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="动物编号" prop="animal_number">
												<el-input id="animal_number" v-model="form['animal_number']" placeholder="请输入动物编号"
							  v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_number')) || (!form['wandering_animals_id'] && $check_field('add','animal_number'))" :disabled="true"></el-input>
					<div v-else-if="$check_field('get','animal_number')">{{form['animal_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','animal_nickname') || $check_field('add','animal_nickname') || $check_field('set','animal_nickname')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="动物昵称" prop="animal_nickname">
												<el-input id="animal_nickname" v-model="form['animal_nickname']" placeholder="请输入动物昵称"
							  v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_nickname')) || (!form['wandering_animals_id'] && $check_field('add','animal_nickname'))" :disabled="disabledObj['animal_nickname_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','animal_nickname')">{{form['animal_nickname']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','animal_species') || $check_field('add','animal_species') || $check_field('set','animal_species')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="动物种类" prop="animal_species">
								<el-select id="animal_species" v-model="form['animal_species']"						v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_species')) || (!form['wandering_animals_id'] && $check_field('add','animal_species'))">
						<el-option v-for="o in list_animal_species" :key="o['category_name']" :label="o['category_name']"
							:value="o['category_name']">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','animal_species')">{{form['animal_species']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','animal_photos') || $check_field('add','animal_photos') || $check_field('set','animal_photos')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="动物照片" prop="animal_photos">
								<el-upload :disabled="disabledObj['animal_photos_isDisabled']" id="animal_photos" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_animal_photos"
						:show-file-list="false" v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_photos')) || (!form['wandering_animals_id'] && $check_field('add','animal_photos'))">
						<img v-if="form['animal_photos']" :src="$fullUrl(form['animal_photos'])" class="avatar">
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
					<el-image v-else-if="$check_field('get','animal_photos')" style="width: 100px; height: 100px"
						:src="$fullUrl(form['animal_photos'])" :preview-src-list="[$fullUrl(form['animal_photos'])]">
						<div slot="error" class="image-slot">
							<img src="../../../public/img/error.png" style="width: 90px; height: 90px" />
						</div>
					</el-image>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','discovery_date') || $check_field('add','discovery_date') || $check_field('set','discovery_date')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="发现日期" prop="discovery_date">
								<el-date-picker :disabled="disabledObj['discovery_date_isDisabled']" v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','discovery_date')) || (!form['wandering_animals_id'] && $check_field('add','discovery_date'))" id="discovery_date"
						v-model="form['discovery_date']" type="date" placeholder="选择日期">
					</el-date-picker>
					<div v-else-if="$check_field('get','discovery_date')">{{form['discovery_date']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','placement_location') || $check_field('add','placement_location') || $check_field('set','placement_location')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="安置地点" prop="placement_location">
												<el-input id="placement_location" v-model="form['placement_location']" placeholder="请输入安置地点"
							  v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','placement_location')) || (!form['wandering_animals_id'] && $check_field('add','placement_location'))" :disabled="disabledObj['placement_location_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','placement_location')">{{form['placement_location']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','animal_details') || $check_field('add','animal_details') || $check_field('set','animal_details')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
				<el-form-item label="动物详情" prop="animal_details">
					<quill-editor v-model.number="form['animal_details']"
						v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_details')) || (!form['wandering_animals_id'] && $check_field('add','animal_details')) ">
					</quill-editor>
					<div v-else-if="$check_field('get','animal_details')" v-html="form['animal_details']"></div>
				</el-form-item>
			</el-col>
					
	
	
	
	
	
	
		</el-row>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/wandering_animals/view','set') || $check_action('/wandering_animals/view','add') || $check_option('/wandering_animals/table','examine')">
					<el-button type="primary" @click="submit()">提交</el-button>
					<el-button @click="cancel()">取消</el-button>
				</el-form-item>
				<el-form-item v-else>
					<el-button @click="cancel()">返回</el-button>
				</el-form-item>
			</el-col>

		</el-form>
	</el-main>
</template>

<script>
	import mixin from "@/mixins/page.js";

	export default {
		mixins: [mixin],
		data() {
			return {
				field: "wandering_animals_id",
				url_add: "~/api/wandering_animals/add?",
				url_set: "~/api/wandering_animals/set?",
				url_get_obj: "~/api/wandering_animals/get_obj?",
				url_upload: "~/api/wandering_animals/upload?",

				query: {
					"wandering_animals_id": 0,
				},

				form: {
								"animal_number": this.$get_stamp(), // 动物编号
										"animal_nickname":  '', // 动物昵称
										"animal_species":  '', // 动物种类
										"animal_photos":  '', // 动物照片
										"discovery_date":  '', // 发现日期
										"placement_location":  '', // 安置地点
										"animal_details":  '', // 动物详情
											"wandering_animals_id": 0, // ID
						
				},
				disabledObj:{
								"animal_number_isDisabled": false,
										"animal_nickname_isDisabled": false,
										"animal_species_isDisabled": false,
										"animal_photos_isDisabled": false,
										"discovery_date_isDisabled": false,
										"placement_location_isDisabled": false,
										"animal_details_isDisabled": false,
										},

	
		
								// 动物种类选项列表
				list_animal_species: [""],
	
		
		
		
		
	
			}
		},
		methods: {


	
	
			
	
			
				/**
			 * 获取动物种类列表
			 */
			async get_list_animal_species() {
				var json = await this.$get("~/api/pet_species/get_list?");
				if(json.result && json.result.list){
					this.list_animal_species = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
					
						/**
			 * 上传动物照片
			 * @param {Object} param 图片参数
			 */
			upload_animal_photos(param){
						this.uploadFile(param.file, "animal_photos");
					},
	
	
			
	
			
	
			
	
		
			/**
			 * 获取对象之前
			 * @param {Object} param
			 */
			get_obj_before(param) {
				var form = "";
									
				if(this.form && form){
					Object.keys(this.form).forEach(key => {
						Object.keys(form).forEach(dbKey => {
							// if(dbKey === "charging_standard"){
							// 	this.form['charging_rules'] = form[dbKey];
							// 	this.disabledObj['charging_rules_isDisabled'] = true;
							// };
							if(key === dbKey){
								this.disabledObj[key+'_isDisabled'] = true;
							}
						})
					})
				}
										        if (this.form["discovery_date"] && this.form["discovery_date"].indexOf("-")===-1){
          this.form["discovery_date"] = this.$toTime(parseInt(this.form["discovery_date"]),"yyyy-MM-dd")
        }
									$.db.del("form");

				return param;
			},

			/**
			 * 获取对象之后
			 * @param {Object} json
			 * @param {Object} func
			 */
			get_obj_after(json, func){
																						if(this.form["discovery_date"]=="0000-00-00"){
				  this.form["discovery_date"] = null;
				}
				if(parseInt(this.form["discovery_date"]) > 9999){
					this.form["discovery_date"] = this.$toTime(parseInt(this.form["discovery_date"]),"yyyy-MM-dd")
				}
											

			},

			/**
			 * 提交前验证事件
			 * @param {Object} 请求参数
			 * @return {String} 验证成功返回null, 失败返回错误提示
			 */
			submit_check(param) {
																																												if (!param.discovery_date){
					return "发现日期不能为空";
				}
																															return null;
			},

			is_view(){
				var bl = this.user_group == "管理员";

				if(!bl){
					bl = this.$check_action('/wandering_animals/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/wandering_animals/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/wandering_animals/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/wandering_animals/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/wandering_animals/view','get');
					console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
				}

				console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

				return bl;
			},
			/**
			 * 上传文件
			 * @param {Object} param
			 */
			uploadimg(param) {
				this.uploadFile(param.file, "avatar");
			},

		},
		created() {
								this.get_list_animal_species();
												},
	}
</script>

<style>
	.avatar-uploader .el-upload {
		border: 1px dashed #d9d9d9;
		border-radius: 6px;
		cursor: pointer;
		position: relative;
		overflow: hidden;
	}

	.avatar-uploader .el-upload:hover {
		border-color: #409EFF;
	}

	.avatar-uploader-icon {
		font-size: 28px;
		color: #8c939d;
		width: 178px;
		height: 178px;
		line-height: 178px;
		text-align: center;
	}

	.avatar {
		width: 178px;
		height: 178px;
		display: block;
	}




</style>
