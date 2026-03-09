<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="user_group === '管理员' || $check_field('get','loss_reporting_number') || $check_field('add','loss_reporting_number') || $check_field('set','loss_reporting_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="挂失编号" prop="loss_reporting_number">
												<el-input id="loss_reporting_number" v-model="form['loss_reporting_number']" placeholder="请输入挂失编号"
							  v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','loss_reporting_number')) || (!form['lost_notice_id'] && $check_field('add','loss_reporting_number'))" :disabled="true"></el-input>
					<div v-else-if="$check_field('get','loss_reporting_number')">{{form['loss_reporting_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','pet_nickname') || $check_field('add','pet_nickname') || $check_field('set','pet_nickname')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="宠物昵称" prop="pet_nickname">
												<el-input id="pet_nickname" v-model="form['pet_nickname']" placeholder="请输入宠物昵称"
							  v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','pet_nickname')) || (!form['lost_notice_id'] && $check_field('add','pet_nickname'))" :disabled="disabledObj['pet_nickname_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','pet_nickname')">{{form['pet_nickname']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','pet_species') || $check_field('add','pet_species') || $check_field('set','pet_species')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="宠物种类" prop="pet_species">
								<el-select id="pet_species" v-model="form['pet_species']"						v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','pet_species')) || (!form['lost_notice_id'] && $check_field('add','pet_species'))">
						<el-option v-for="o in list_pet_species" :key="o['category_name']" :label="o['category_name']"
							:value="o['category_name']">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','pet_species')">{{form['pet_species']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','pet_photos') || $check_field('add','pet_photos') || $check_field('set','pet_photos')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="宠物照片" prop="pet_photos">
								<el-upload :disabled="disabledObj['pet_photos_isDisabled']" id="pet_photos" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_pet_photos"
						:show-file-list="false" v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','pet_photos')) || (!form['lost_notice_id'] && $check_field('add','pet_photos'))">
						<img v-if="form['pet_photos']" :src="$fullUrl(form['pet_photos'])" class="avatar">
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
					<el-image v-else-if="$check_field('get','pet_photos')" style="width: 100px; height: 100px"
						:src="$fullUrl(form['pet_photos'])" :preview-src-list="[$fullUrl(form['pet_photos'])]">
						<div slot="error" class="image-slot">
							<img src="../../../public/img/error.png" style="width: 90px; height: 90px" />
						</div>
					</el-image>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','reported_loss_date') || $check_field('add','reported_loss_date') || $check_field('set','reported_loss_date')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="挂失日期" prop="reported_loss_date">
								<el-date-picker :disabled="disabledObj['reported_loss_date_isDisabled']" v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','reported_loss_date')) || (!form['lost_notice_id'] && $check_field('add','reported_loss_date'))" id="reported_loss_date"
						v-model="form['reported_loss_date']" type="date" placeholder="选择日期">
					</el-date-picker>
					<div v-else-if="$check_field('get','reported_loss_date')">{{form['reported_loss_date']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','lost_description') || $check_field('add','lost_description') || $check_field('set','lost_description')" :xs="24" :sm="24" :lg="24" class="el_form_editor_warp">
				<el-form-item label="丢失描述" prop="lost_description">
					<quill-editor v-model.number="form['lost_description']"
						v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','lost_description')) || (!form['lost_notice_id'] && $check_field('add','lost_description')) ">
					</quill-editor>
					<div v-else-if="$check_field('get','lost_description')" v-html="form['lost_description']"></div>
				</el-form-item>
			</el-col>
					
	
	
	
	
	
	
		</el-row>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/lost_notice/view','set') || $check_action('/lost_notice/view','add') || $check_option('/lost_notice/table','examine')">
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
				field: "lost_notice_id",
				url_add: "~/api/lost_notice/add?",
				url_set: "~/api/lost_notice/set?",
				url_get_obj: "~/api/lost_notice/get_obj?",
				url_upload: "~/api/lost_notice/upload?",

				query: {
					"lost_notice_id": 0,
				},

				form: {
								"loss_reporting_number": this.$get_stamp(), // 挂失编号
										"pet_nickname":  '', // 宠物昵称
										"pet_species":  '', // 宠物种类
										"pet_photos":  '', // 宠物照片
										"reported_loss_date":  '', // 挂失日期
										"lost_description":  '', // 丢失描述
											"lost_notice_id": 0, // ID
						
				},
				disabledObj:{
								"loss_reporting_number_isDisabled": false,
										"pet_nickname_isDisabled": false,
										"pet_species_isDisabled": false,
										"pet_photos_isDisabled": false,
										"reported_loss_date_isDisabled": false,
										"lost_description_isDisabled": false,
										},

	
		
								// 宠物种类选项列表
				list_pet_species: [""],
	
		
		
		
	
			}
		},
		methods: {


	
	
			
	
			
				/**
			 * 获取宠物种类列表
			 */
			async get_list_pet_species() {
				var json = await this.$get("~/api/pet_species/get_list?");
				if(json.result && json.result.list){
					this.list_pet_species = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
					
						/**
			 * 上传宠物照片
			 * @param {Object} param 图片参数
			 */
			upload_pet_photos(param){
						this.uploadFile(param.file, "pet_photos");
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
										        if (this.form["reported_loss_date"] && this.form["reported_loss_date"].indexOf("-")===-1){
          this.form["reported_loss_date"] = this.$toTime(parseInt(this.form["reported_loss_date"]),"yyyy-MM-dd")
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
																						if(this.form["reported_loss_date"]=="0000-00-00"){
				  this.form["reported_loss_date"] = null;
				}
				if(parseInt(this.form["reported_loss_date"]) > 9999){
					this.form["reported_loss_date"] = this.$toTime(parseInt(this.form["reported_loss_date"]),"yyyy-MM-dd")
				}
							

			},

			/**
			 * 提交前验证事件
			 * @param {Object} 请求参数
			 * @return {String} 验证成功返回null, 失败返回错误提示
			 */
			submit_check(param) {
																																												if (!param.reported_loss_date){
					return "挂失日期不能为空";
				}
																						return null;
			},

			is_view(){
				var bl = this.user_group == "管理员";

				if(!bl){
					bl = this.$check_action('/lost_notice/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/lost_notice/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/lost_notice/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/lost_notice/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/lost_notice/view','get');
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
								this.get_list_pet_species();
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
