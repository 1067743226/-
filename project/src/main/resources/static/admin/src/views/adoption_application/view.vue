<template>
	<el-main class="bg edit_wrap comtable_e">
		<el-form ref="form" :model="form" status-icon label-width="120px" v-if="is_view()">
		<el-row class="row_ce"> 
							<el-col v-if="user_group === '管理员' || $check_field('get','applying_for_users') || $check_field('add','applying_for_users') || $check_field('set','applying_for_users')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="申请用户" prop="applying_for_users">
																		<div v-if="user_group !== '管理员'">
							{{ get_user_session_applying_for_users(form['applying_for_users']) }}
							<!--<el-input id="business_name" v-model="form['applying_for_users']" placeholder="请输入申请用户"-->
							<!--v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','applying_for_users')) || (!form['adoption_application_id'] && $check_field('add','applying_for_users'))" :disabled="disabledObj['applying_for_users_isDisabled']"></el-input>-->
							<!--<div v-else-if="$check_field('get','applying_for_users')">{{form['applying_for_users']}}</div>-->
							<el-select v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','applying_for_users')) || (!form['adoption_application_id'] && $check_field('add','applying_for_users'))" id="applying_for_users" v-model="form['applying_for_users']" :disabled="disabledObj['applying_for_users_isDisabled']">
								<el-option v-for="o in list_user_applying_for_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
							<el-select v-else-if="$check_field('get','applying_for_users')" id="applying_for_users" v-model="form['applying_for_users']" :disabled="true">
								<el-option v-for="o in list_user_applying_for_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
										   :value="o['user_id']">
								</el-option>
							</el-select>
						</div>
						<el-select v-else id="applying_for_users" v-model="form['applying_for_users']" :disabled="disabledObj['applying_for_users_isDisabled']">
							<el-option v-for="o in list_user_applying_for_users" :key="o['username']" :label="o['nickname'] + '-' + o['username']"
									   :value="o['user_id']">
							</el-option>
						</el-select>
																</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','user_name') || $check_field('add','user_name') || $check_field('set','user_name')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="用户姓名" prop="user_name">
												<el-input id="user_name" v-model="form['user_name']" placeholder="请输入用户姓名"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','user_name')) || (!form['adoption_application_id'] && $check_field('add','user_name'))" :disabled="disabledObj['user_name_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','user_name')">{{form['user_name']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','user_gender') || $check_field('add','user_gender') || $check_field('set','user_gender')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="用户性别" prop="user_gender">
												<el-input id="user_gender" v-model="form['user_gender']" placeholder="请输入用户性别"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','user_gender')) || (!form['adoption_application_id'] && $check_field('add','user_gender'))" :disabled="disabledObj['user_gender_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','user_gender')">{{form['user_gender']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','mobile_phone_number') || $check_field('add','mobile_phone_number') || $check_field('set','mobile_phone_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="手机号码" prop="mobile_phone_number">
												<el-input id="mobile_phone_number" v-model="form['mobile_phone_number']" placeholder="请输入手机号码"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','mobile_phone_number')) || (!form['adoption_application_id'] && $check_field('add','mobile_phone_number'))" :disabled="disabledObj['mobile_phone_number_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','mobile_phone_number')">{{form['mobile_phone_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','animal_number') || $check_field('add','animal_number') || $check_field('set','animal_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="动物编号" prop="animal_number">
												<el-input id="animal_number" v-model="form['animal_number']" placeholder="请输入动物编号"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','animal_number')) || (!form['adoption_application_id'] && $check_field('add','animal_number'))" :disabled="disabledObj['animal_number_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','animal_number')">{{form['animal_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','animal_nickname') || $check_field('add','animal_nickname') || $check_field('set','animal_nickname')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="动物昵称" prop="animal_nickname">
												<el-input id="animal_nickname" v-model="form['animal_nickname']" placeholder="请输入动物昵称"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','animal_nickname')) || (!form['adoption_application_id'] && $check_field('add','animal_nickname'))" :disabled="disabledObj['animal_nickname_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','animal_nickname')">{{form['animal_nickname']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','animal_species') || $check_field('add','animal_species') || $check_field('set','animal_species')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="动物种类" prop="animal_species">
												<el-input id="animal_species" v-model="form['animal_species']" placeholder="请输入动物种类"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','animal_species')) || (!form['adoption_application_id'] && $check_field('add','animal_species'))" :disabled="disabledObj['animal_species_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','animal_species')">{{form['animal_species']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','placement_location') || $check_field('add','placement_location') || $check_field('set','placement_location')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="安置地点" prop="placement_location">
												<el-input id="placement_location" v-model="form['placement_location']" placeholder="请输入安置地点"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','placement_location')) || (!form['adoption_application_id'] && $check_field('add','placement_location'))" :disabled="disabledObj['placement_location_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','placement_location')">{{form['placement_location']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','application_number') || $check_field('add','application_number') || $check_field('set','application_number')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="申请单号" prop="application_number">
												<el-input id="application_number" v-model="form['application_number']" placeholder="请输入申请单号"
							  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','application_number')) || (!form['adoption_application_id'] && $check_field('add','application_number'))" :disabled="true"></el-input>
					<div v-else-if="$check_field('get','application_number')">{{form['application_number']}}</div>
											</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','application_time') || $check_field('add','application_time') || $check_field('set','application_time')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="申请时间" prop="application_time">
								<el-date-picker :disabled="disabledObj['application_time_isDisabled']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','application_time')) || (!form['adoption_application_id'] && $check_field('add','application_time'))" id="application_time"
						v-model="form['application_time']" type="datetime" placeholder="选择日期时间">
					</el-date-picker>
					<div v-else-if="$check_field('get','application_time')">{{form['application_time']}}</div>
							</el-form-item>
			</el-col>
								<el-col v-if="user_group === '管理员' || $check_field('get','reason_for_adoption') || $check_field('add','reason_for_adoption') || $check_field('set','reason_for_adoption')" :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="领养理由" prop="reason_for_adoption">
								<el-input type="textarea" id="reason_for_adoption" v-model="form['reason_for_adoption']" placeholder="请输入领养理由"
						v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','reason_for_adoption')) || (!form['adoption_application_id'] && $check_field('add','reason_for_adoption'))" :disabled="disabledObj['reason_for_adoption_isDisabled']"></el-input>
					<div v-else-if="$check_field('get','reason_for_adoption')">{{form['reason_for_adoption']}}</div>
							</el-form-item>
			</el-col>
							<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="审核状态" prop="examine_state">
					<el-select id="examine_state" v-model="form['examine_state']"
						v-if="user_group === '管理员' || (form['examine_state'] && $check_examine()) || (!form['examine_state'] && $check_examine())">
						<el-option key="未审核" label="未审核" value="未审核"></el-option>
						<el-option key="已通过" label="已通过" value="已通过"></el-option>
						<el-option key="未通过" label="未通过" value="未通过"></el-option>
					</el-select>
					<div v-else>{{form["examine_state"]}}</div>
				</el-form-item>
			</el-col>
					<el-col :xs="24" :sm="12" :lg="8" class="el_form_item_warp">
				<el-form-item label="审核回复" prop="examine_reply">
					<el-input id="examine_reply" v-model="form['examine_reply']" placeholder="请输入审核回复"
						v-if="user_group === '管理员' || (form['examine_reply'] && $check_examine()) || (!form['examine_reply'] && $check_examine())"></el-input>
					<div v-else>{{form["examine_reply"]}}</div>
				</el-form-item>
			</el-col>
	
	
	
	
	
	
	
		</el-row>
			<el-col :xs="24" :sm="12" :lg="8" class="el_form_btn_warp">
				<el-form-item v-if="$check_action('/adoption_application/view','set') || $check_action('/adoption_application/view','add') || $check_option('/adoption_application/table','examine')">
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
				field: "adoption_application_id",
				url_add: "~/api/adoption_application/add?",
				url_set: "~/api/adoption_application/set?",
				url_get_obj: "~/api/adoption_application/get_obj?",
				url_upload: "~/api/adoption_application/upload?",

				query: {
					"adoption_application_id": 0,
				},

				form: {
								"applying_for_users": 0, // 申请用户
										"user_name":  '', // 用户姓名
										"user_gender":  '', // 用户性别
										"mobile_phone_number":  '', // 手机号码
										"animal_number":  '', // 动物编号
										"animal_nickname":  '', // 动物昵称
										"animal_species":  '', // 动物种类
										"placement_location":  '', // 安置地点
										"application_number": this.$get_stamp(), // 申请单号
										"application_time":  '', // 申请时间
										"reason_for_adoption":  '', // 领养理由
									"examine_state": "未审核",
							"examine_reply": "",
							"adoption_application_id": 0, // ID
						
				},
				disabledObj:{
								"applying_for_users_isDisabled": false,
										"user_name_isDisabled": false,
										"user_gender_isDisabled": false,
										"mobile_phone_number_isDisabled": false,
										"animal_number_isDisabled": false,
										"animal_nickname_isDisabled": false,
										"animal_species_isDisabled": false,
										"placement_location_isDisabled": false,
										"application_number_isDisabled": false,
										"application_time_isDisabled": false,
										"reason_for_adoption_isDisabled": false,
										},

	
					// 用户列表
				list_user_applying_for_users: [],
						// 用户组
				group_user_applying_for_users: "",
				
		
		
		
		
		
		
		
		
		
	
			}
		},
		methods: {


	
	
				/**
			 * 获取注册用户用户列表
			 */
			async get_list_user_applying_for_users() {
                // if(this.user_group !== "管理员" && this.form["applying_for_users"] === 0) {
                //     this.form["applying_for_users"] = this.user.user_id;
                // }
                var json = await this.$get("~/api/user/get_list?user_group=注册用户");
                if(json.result && json.result.list){
                    this.list_user_applying_for_users = json.result.list;
                }
                else if(json.error){
                    console.error(json.error);
                }
			},
					/**
			 * 获取注册用户用户组
			 */
			async get_group_user_applying_for_users() {
							this.form["applying_for_users"] = this.user.user_id;
							var json = await this.$get("~/api/user_group/get_obj?name=注册用户");
				if(json.result && json.result.obj){
					this.group_user_applying_for_users = json.result.obj;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			get_user_session_applying_for_users(id){
				var _this = this;
				var user_id = {"user_id":id}
				var url = "~/api/"+_this.group_user_applying_for_users.source_table+"/get_obj?"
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
												_this.form["applying_for_users"] = id
									_this.disabledObj['applying_for_users' + '_isDisabled'] = true
						for (var i=0;i<arr.length;i++){
						  if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
							for (var j = 0; j < arrForm.length; j++) {
							  if (arr[i] === arrForm[j]) {
								if (arr[i] !== "applying_for_users") {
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
					get_user_applying_for_users(id){
				var obj = this.list_user_applying_for_users.getObj({"user_id":id});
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
			 * 获取对象之前
			 * @param {Object} param
			 */
			get_obj_before(param) {
				var form = "";
											// 获取缓存数据附加
				form = $.db.get("form");
							$.push(this.form ,form);
							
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
																			        if (this.form["application_time"] && this.form["application_time"].indexOf("-")===-1){
            this.form["application_time"] = this.$toTime(parseInt(this.form["application_time"]),"yyyy-MM-dd hh:mm:ss")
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
																																									if(this.form["application_time"]=="0000-00-00 00:00:00"){
				  this.form["application_time"] = null;
				}
				if(parseInt(this.form["application_time"]) > 9999){
					this.form["application_time"] = this.$toTime(parseInt(this.form["application_time"]),"yyyy-MM-dd hh:mm:ss")
				}
								

			},

			/**
			 * 提交前验证事件
			 * @param {Object} 请求参数
			 * @return {String} 验证成功返回null, 失败返回错误提示
			 */
			submit_check(param) {
																																																																																									if (!param.application_time){
					return "申请时间不能为空";
				}
																						return null;
			},

			is_view(){
				var bl = this.user_group == "管理员";

				if(!bl){
					bl = this.$check_action('/adoption_application/table','add');
					console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
				}
				if(!bl){
					bl = this.$check_action('/adoption_application/table','set');
					console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
				}
				if(!bl){
					bl = this.$check_action('/adoption_application/view','add');
					console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
				}
				if(!bl){
					bl = this.$check_action('/adoption_application/view','set');
					console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
				}
				if(!bl){
					bl = this.$check_action('/adoption_application/view','get');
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
					this.get_list_user_applying_for_users();
					this.get_group_user_applying_for_users();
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
