<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="user_group === '管理员' || $check_field('get','registered_users') || $check_field('add','registered_users') || $check_field('set','registered_users')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="注册用户" prop="registered_users">
																		<div v-if="user_group !== '管理员'">
							{{ get_user_session_registered_users(form['registered_users']) }}
							<!--<el-input id="business_name" v-model="form['registered_users']" placeholder="请输入注册用户"-->
							<!--v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','registered_users')) || (!form['contact_feedback_id'] && $check_field('add','registered_users'))" :disabled="disabledObj['registered_users_isDisabled']"></el-input>-->
							<!--<div v-else-if="$check_field('get','registered_users')">{{form['registered_users']}}</div>-->
							<el-select v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','registered_users')) || (!form['contact_feedback_id'] && $check_field('add','registered_users'))" id="registered_users" v-model="form['registered_users']" :disabled="disabledObj['registered_users_isDisabled']">
								<el-option v-for="o in list_user_registered_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
							<el-select v-else-if="$check_field('get','registered_users')" id="registered_users" v-model="form['registered_users']" :disabled="true">
								<el-option v-for="o in list_user_registered_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
						</div>
						<el-select v-else id="registered_users" v-model="form['registered_users']" :disabled="disabledObj['registered_users_isDisabled']">
							<el-option v-for="o in list_user_registered_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
																</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','user_name') || $check_field('add','user_name') || $check_field('set','user_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="用户姓名" prop="user_name">
												<el-input id="user_name" v-model="form['user_name']" placeholder="请输入用户姓名"
							  v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','user_name')) || (!form['contact_feedback_id'] && $check_field('add','user_name'))" :disabled="disabledObj['user_name_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','user_name')">{{form['user_name']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','mobile_phone_number') || $check_field('add','mobile_phone_number') || $check_field('set','mobile_phone_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="手机号码" prop="mobile_phone_number">
												<el-input id="mobile_phone_number" v-model="form['mobile_phone_number']" placeholder="请输入手机号码"
							  v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','mobile_phone_number')) || (!form['contact_feedback_id'] && $check_field('add','mobile_phone_number'))" :disabled="disabledObj['mobile_phone_number_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','mobile_phone_number')">{{form['mobile_phone_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','feedback_time') || $check_field('add','feedback_time') || $check_field('set','feedback_time')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="反馈时间" prop="feedback_time">
								<el-date-picker :disabled="disabledObj['feedback_time_isDisabled']" v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','feedback_time')) || (!form['contact_feedback_id'] && $check_field('add','feedback_time'))" id="feedback_time"
						v-model="form['feedback_time']" type="datetime" placeholder="选择日期时间">
					</el-date-picker>
					<div v-else-if="$check_field('get','feedback_time')">{{form['feedback_time']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','feedback_type') || $check_field('add','feedback_type') || $check_field('set','feedback_type')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="反馈类型" prop="feedback_type">
								<el-select id="feedback_type" v-model="form['feedback_type']"
						v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','feedback_type')) || (!form['contact_feedback_id'] && $check_field('add','feedback_type'))">
						<el-option v-for="o in list_feedback_type" :key="o" :label="o" :value="o">
						</el-option>
					</el-select>
					<div v-else-if="$check_field('get','feedback_type')">{{form['feedback_type']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','upload_images') || $check_field('add','upload_images') || $check_field('set','upload_images')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="上传图片" prop="upload_images">
								<el-upload :disabled="disabledObj['upload_images_isDisabled']" id="upload_images" class="avatar-uploader" drag
						accept="image/gif, image/jpeg, image/png, image/jpg" action="" :http-request="upload_upload_images"
						:show-file-list="false" v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','upload_images')) || (!form['contact_feedback_id'] && $check_field('add','upload_images'))">
						<img v-if="form['upload_images']" :src="$fullUrl(form['upload_images'])" class="avatar">
						<i v-else class="el-icon-plus avatar-uploader-icon"></i>
					</el-upload>
					<el-image v-else-if="$check_field('get','upload_images')" style="width: 100px; height: 100px"
						:src="$fullUrl(form['upload_images'])" :preview-src-list="[$fullUrl(form['upload_images'])]">
						<div slot="error" class="image-slot">
							<img src="../../../public/img/error.png" style="width: 90px; height: 90px" />
						</div>
					</el-image>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','feedback_content') || $check_field('add','feedback_content') || $check_field('set','feedback_content')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="反馈内容" prop="feedback_content">
								<el-input type="textarea" id="feedback_content" v-model="form['feedback_content']" placeholder="请输入反馈内容"
						v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','feedback_content')) || (!form['contact_feedback_id'] && $check_field('add','feedback_content'))" :disabled="disabledObj['feedback_content_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','feedback_content')">{{form['feedback_content']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','reply_content') || $check_field('add','reply_content') || $check_field('set','reply_content')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="回复内容" prop="reply_content">
								<el-input type="textarea" id="reply_content" v-model="form['reply_content']" placeholder="请输入回复内容"
						v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','reply_content')) || (!form['contact_feedback_id'] && $check_field('add','reply_content'))" :disabled="disabledObj['reply_content_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','reply_content')">{{form['reply_content']}}</div>
							</el-form-item>
			</el-col>
					
	
	
	
	
	
	
		</el-row>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/contact_feedback/view','set') || $check_action('/contact_feedback/view','add') || $check_option('/contact_feedback/table','examine')">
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
				field: "contact_feedback_id",
				url_add: "~/api/contact_feedback/add?",
				url_set: "~/api/contact_feedback/set?",
				url_get_obj: "~/api/contact_feedback/get_obj?",
				url_upload: "~/api/contact_feedback/upload?",

				query: {
					"contact_feedback_id": 0,
				},

				form: {
								"registered_users": 0, // 注册用户
										"user_name":  '', // 用户姓名
										"mobile_phone_number":  '', // 手机号码
										"feedback_time":  '', // 反馈时间
										"feedback_type":  '', // 反馈类型
										"upload_images":  '', // 上传图片
										"feedback_content":  '', // 反馈内容
										"reply_content":  '', // 回复内容
											"contact_feedback_id": 0, // ID
						
				},
				disabledObj:{
								"registered_users_isDisabled": false,
										"user_name_isDisabled": false,
										"mobile_phone_number_isDisabled": false,
										"feedback_time_isDisabled": false,
										"feedback_type_isDisabled": false,
										"upload_images_isDisabled": false,
										"feedback_content_isDisabled": false,
										"reply_content_isDisabled": false,
										},

	
					// 用户列表
				list_user_registered_users: [],
						// 用户组
				group_user_registered_users: "",
				
		
		
								// 反馈类型选项列表
				list_feedback_type: ['宠物挂失','流浪动物','其他'],
	
		
		
		
	
			}
		},
		methods: {


	
	
				/**
			 * 获取注册用户用户列表
			 */
			async get_list_user_registered_users() {
                // if(this.user_group !== "管理员" && this.form["registered_users"] === 0) {
                //     this.form["registered_users"] = this.user.user_id;
                // }
                var json = await this.$get("~/api/user/get_list?user_group=注册用户");
                if(json.result && json.result.list){
                    this.list_user_registered_users = json.result.list;
                }
                else if(json.error){
                    console.error(json.error);
                }
			},
					/**
			 * 获取注册用户用户组
			 */
			async get_group_user_registered_users() {
							this.form["registered_users"] = this.user.user_id;
							var json = await this.$get("~/api/user_group/get_obj?name=注册用户");
				if(json.result && json.result.obj){
					this.group_user_registered_users = json.result.obj;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			get_user_session_registered_users(id){
				var _this = this;
				var user_id = {"user_id":id}
				var url = "~/api/"+_this.group_user_registered_users.source_table+"/get_obj?"
				this.$get(url, user_id, function(res) {
					if (res.result && res.result.obj) {
						var arr = []
						for (let key in res.result.obj) {
							arr.push(key)
						}
						var arrForm = []
									for (let key in _this.form) {
							arrForm.push(key)
						}
												_this.form["registered_users"] = id
									_this.disabledObj['registered_users' + '_isDisabled'] = true
						for (var i=0;i<arr.length;i++){
						  if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
							for (var j = 0; j < arrForm.length; j++) {
							  if (arr[i] === arrForm[j]) {
								if (arr[i] !== "registered_users") {
			                      _this.form[arrForm[j]] = res.result.obj[arr[i]]
			                      _this.disabledObj[arrForm[j] + '_isDisabled'] = true
								  break;
								} else {
								  _this.disabledObj[arrForm[j] + '_isDisabled'] = true
								}
							  }
							}
						  }
						}
					}
				});
			},
					get_user_registered_users(id){
				var obj = this.list_user_registered_users.getObj({"user_id":id});
				var ret = "";
				if(obj){
					if(obj.nickname){
						ret = obj.nickname;}
					else{
						ret = obj.username;
					}
				}
				return ret;
			},
			
	
			
	
			
	
			
	
						/**
			 * 上传上传图片
			 * @param {Object} param 图片参数
			 */
			upload_upload_images(param){
						this.uploadFile(param.file, "upload_images");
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
							        if (this.form["feedback_time"] && this.form["feedback_time"].indexOf("-")===-1){
            this.form["feedback_time"] = this.$toTime(parseInt(this.form["feedback_time"]),"yyyy-MM-dd hh:mm:ss")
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
																	if(this.form["feedback_time"]=="0000-00-00 00:00:00"){
				  this.form["feedback_time"] = null;
				}
				if(parseInt(this.form["feedback_time"]) > 9999){
					this.form["feedback_time"] = this.$toTime(parseInt(this.form["feedback_time"]),"yyyy-MM-dd hh:mm:ss")
				}
																				

			},

			/**
			 * 提交前验证事件
			 * @param {Object} 请求参数
			 * @return {String} 验证成功返回null, 失败返回错误提示
			 */
			submit_check(param) {
																																			if (!param.feedback_time){
					return "反馈时间不能为空";
				}
																																																	return null;
			},

			is_view(){
				var bl = this.user_group == "管理员";

				if(!bl){
					bl = this.$check_action('/contact_feedback/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/contact_feedback/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/contact_feedback/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/contact_feedback/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/contact_feedback/view','get');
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
					this.get_list_user_registered_users();
					this.get_group_user_registered_users();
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
