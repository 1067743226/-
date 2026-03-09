<template>
	<view class="diy_edit page_adoption_application" id="adoption_application_edit">
		<view class='warp'>
			<view class='container'>
				<view class='row'>
							<view v-if="$check_field('set','applying_for_users') || $check_field('add','applying_for_users') || $check_field('get','applying_for_users')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								申请用户:
							</text>
						</view>
						<view class="diy_field diy_down diy_text_row diy_select_flex">
							<uni-data-select
									id="form_applying_for_users"
									v-model="form['applying_for_users']"
									:localdata="list_user_applying_for_users"
									:clear="!disabledObj['applying_for_users_isDisabled']"
									:disabled="disabledObj['applying_for_users_isDisabled']"
									v-if="(form['applying_for_users'] && $check_field('set','applying_for_users')) || (!form['applying_for_users'] && $check_field('add','applying_for_users'))"
							></uni-data-select>
							<text v-else-if="$check_field('get','applying_for_users')">{{ form['applying_for_users'] }}</text>
						</view>
					</view>
									<view v-if="$check_field('set','user_name') || $check_field('add','user_name') || $check_field('get','user_name')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								用户姓名:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_user_name" v-model="form['user_name']" placeholder="请输入用户姓名" v-if="(form['user_name'] && $check_field('set','user_name')) || (!form['user_name'] && $check_field('add','user_name'))" :disabled="disabledObj['user_name_isDisabled']" />
							<text v-else-if="$check_field('get','user_name')">{{ form['user_name'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','user_gender') || $check_field('add','user_gender') || $check_field('get','user_gender')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								用户性别:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_user_gender" v-model="form['user_gender']" placeholder="请输入用户性别" v-if="(form['user_gender'] && $check_field('set','user_gender')) || (!form['user_gender'] && $check_field('add','user_gender'))" :disabled="disabledObj['user_gender_isDisabled']" />
							<text v-else-if="$check_field('get','user_gender')">{{ form['user_gender'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','mobile_phone_number') || $check_field('add','mobile_phone_number') || $check_field('get','mobile_phone_number')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								手机号码:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_mobile_phone_number" v-model="form['mobile_phone_number']" placeholder="请输入手机号码" v-if="(form['mobile_phone_number'] && $check_field('set','mobile_phone_number')) || (!form['mobile_phone_number'] && $check_field('add','mobile_phone_number'))" :disabled="disabledObj['mobile_phone_number_isDisabled']" />
							<text v-else-if="$check_field('get','mobile_phone_number')">{{ form['mobile_phone_number'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','animal_number') || $check_field('add','animal_number') || $check_field('get','animal_number')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								动物编号:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_animal_number" v-model="form['animal_number']" placeholder="请输入动物编号" v-if="(form['animal_number'] && $check_field('set','animal_number')) || (!form['animal_number'] && $check_field('add','animal_number'))" :disabled="disabledObj['animal_number_isDisabled']" />
							<text v-else-if="$check_field('get','animal_number')">{{ form['animal_number'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','animal_nickname') || $check_field('add','animal_nickname') || $check_field('get','animal_nickname')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								动物昵称:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_animal_nickname" v-model="form['animal_nickname']" placeholder="请输入动物昵称" v-if="(form['animal_nickname'] && $check_field('set','animal_nickname')) || (!form['animal_nickname'] && $check_field('add','animal_nickname'))" :disabled="disabledObj['animal_nickname_isDisabled']" />
							<text v-else-if="$check_field('get','animal_nickname')">{{ form['animal_nickname'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','animal_species') || $check_field('add','animal_species') || $check_field('get','animal_species')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								动物种类:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_animal_species" v-model="form['animal_species']" placeholder="请输入动物种类" v-if="(form['animal_species'] && $check_field('set','animal_species')) || (!form['animal_species'] && $check_field('add','animal_species'))" :disabled="disabledObj['animal_species_isDisabled']" />
							<text v-else-if="$check_field('get','animal_species')">{{ form['animal_species'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','placement_location') || $check_field('add','placement_location') || $check_field('get','placement_location')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								安置地点:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_placement_location" v-model="form['placement_location']" placeholder="请输入安置地点" v-if="(form['placement_location'] && $check_field('set','placement_location')) || (!form['placement_location'] && $check_field('add','placement_location'))" :disabled="disabledObj['placement_location_isDisabled']" />
							<text v-else-if="$check_field('get','placement_location')">{{ form['placement_location'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','application_number') || $check_field('add','application_number') || $check_field('get','application_number')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								申请单号:
							</text>
						</view>
								<!-- 文本 -->
									<view class="diy_field diy_text diy_text_row">
							<input type="text" id="form_application_number" v-model="form['application_number']" placeholder="请输入申请单号" v-if="(form['application_number'] && $check_field('set','application_number')) || (!form['application_number'] && $check_field('add','application_number'))" :disabled="true" />
							<text v-else-if="$check_field('get','application_number')">{{ form['application_number'] }}</text>
						</view>
										</view>
								<view v-if="$check_field('set','application_time') || $check_field('add','application_time') || $check_field('get','application_time')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								申请时间:
							</text>
						</view>
								<!-- 日长 -->
						<view class="diy_field diy_datetime diy_text_row">
							<uni-datetime-picker :disabled="disabledObj['application_time_isDisabled']" type="datetime" id="form_application_time" v-model="form['application_time']" placeholder="请输入申请时间" v-if="(form['application_time'] && $check_field('set','application_time')) || (!form['application_time'] && $check_field('add','application_time'))" />
							<text v-else-if="$check_field('get','application_time')">{{ form['application_time'] }}</text>
						</view>
							</view>
								<view v-if="$check_field('set','reason_for_adoption') || $check_field('add','reason_for_adoption') || $check_field('get','reason_for_adoption')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								领养理由:
							</text>
						</view>
								<!-- 多文本 -->
						<view class="diy_field diy_desc diy_text_row">
							<textarea id="form_reason_for_adoption" v-model="form['reason_for_adoption']" v-if="(form['reason_for_adoption'] && $check_field('set','reason_for_adoption')) || (!form['reason_for_adoption'] && $check_field('add','reason_for_adoption'))" :disabled="disabledObj['reason_for_adoption_isDisabled']"/>
							<text v-else-if="$check_field('get','reason_for_adoption')">{{ form['reason_for_adoption'] }}</text>
						</view>
							</view>
						<view v-if="user_group === '管理员' || $check_examine()" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								审核状态:
							</text>
						</view>
						<view class="diy_field diy_text diy_text_row diy_select_flex">
							<uni-data-select
									v-model="form['examine_state']"
									:localdata="list_examine_state"
							></uni-data-select>
						</view>
						<view class="diy_field diy_text diy_text_row">
							<text>
								{{ form['examine_state'] }}
							</text>
						</view>
					</view>
					<view v-if="user_group === '管理员' || $check_examine()" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								审核回复:
							</text>
						</view>
						<view class="diy_field diy_text diy_text_row">
							<textarea v-model="form['examine_reply']">
							</textarea>
						</view>
						<view class="diy_field diy_text diy_text_row">
							<text>
								{{ form['examine_reply'] }}
							</text>
						</view>
					</view>

				</view>
				<view class="row">
					<view class="col-12">
						<view class="btn_box">
							<button class="btn_submit primary_btn" @click="submit()">提交</button>
						</view>
					</view>
				</view>
			</view>
		</view>
	</view>
</template>

<script>
import mixin from "@/libs/mixins/page.js";
											export default {
	mixins:[mixin],
	data(){
		return{
			url_get_obj:"~/api/adoption_application/get_obj?",
			url_add:"~/api/adoption_application/add?",
			url_set:"~/api/adoption_application/set?",

			// 登录权限
			oauth: {
				"signIn": true,
				"user_group": []
			},

			// 查询条件
			query: {
					"applying_for_users": 0,
						"user_name": "",
						"user_gender": "",
						"mobile_phone_number": "",
						"animal_number": "",
						"animal_nickname": "",
						"animal_species": "",
						"placement_location": "",
						"application_number": "",
						"application_time": "",
						"reason_for_adoption": "",
					"adoption_application_id": 0
			},

			obj: {
					"applying_for_users": 0, // 申请用户
						"user_name":  '', // 用户姓名
						"user_gender":  '', // 用户性别
						"mobile_phone_number":  '', // 手机号码
						"animal_number":  '', // 动物编号
						"animal_nickname":  '', // 动物昵称
						"animal_species":  '', // 动物种类
						"placement_location":  '', // 安置地点
						"application_number": this.$get_stamp(), // 申请单号
						"application_time": this.$toTime(new Date().getTime(), "yyyy-MM-dd hh:mm:ss"),
						"reason_for_adoption":  '', // 领养理由
					"examine_state": "未审核",
				"examine_reply": "",
				"adoption_application_id": 0,

			},

			// 表单字段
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
						"application_time": this.$toTime(new Date().getTime(), "yyyy-MM-dd hh:mm:ss"),
						"reason_for_adoption":  '', // 领养理由
					"examine_state": "未审核",
				"examine_reply": "",
				"adoption_application_id": 0,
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
																					
			field:"adoption_application_id",
			table_key:"adoption_application",

	list_examine_state:[{value:"未审核",text:"未审核"},{value:"已通过",text:"已通过"},{value:"未通过",text:"未通过"}],
		}
	},
	methods: {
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

				/**
		 * 获取注册用户用户列表
		 */
		async get_list_user_applying_for_users() {
			// if(this.user_group !== "管理员" && this.form["applying_for_users"] === 0) {
			//     this.form["applying_for_users"] = this.user.user_id;
			// }
			var json = await this.$get("~/api/user/get_list?user_group=注册用户");
			if(json.result && json.result.list){
				json.result.list.map((o) => this.list_user_applying_for_users.push({value:o.user_id,text:o.nickname + '-' + o.username}));
			}
			else if(json.error){
				console.error(json.error);
			}
		},
				async get_user_session_applying_for_users(){
			var _this = this;
			var json = await this.$get("~/api/user_group/get_obj?name=注册用户");
			if(json.result && json.result.obj){
				var source_table = json.result.obj.source_table;
				var user_id = _this.$store.state.user.user_id;
				if (user_id){
					var url = "~/api/"+source_table+"/get_obj?"
					this.$get(url, {"user_id":_this.$store.state.user.user_id}, function(res) {
						if (res.result && res.result.obj) {
							var arr = []
							for (let key in res.result.obj) {
								arr.push(key)
							}
							var arrForm = []
							for (let key in _this.form) {
								arrForm.push(key)
							}
							_this.form["applying_for_users"] = user_id
							_this.disabledObj['applying_for_users' + '_isDisabled'] = true
							for (var i=0;i<arr.length;i++){
                if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
                  for (var j = 0; j < arrForm.length; j++) {
                    if (arr[i] === arrForm[j]) {
                      if (arr[i] !== "applying_for_users") {
                        _this.form[arrForm[j]] = res.result.obj[arr[i]]
                        _this.disabledObj[arrForm[j] + '_isDisabled'] = true
                        break;
                      }
                    }
                  }
                }
							}
						}
					});
				}
			}
			else if(json.error){
				console.error(json.error);
			}
		},
	
	
				
	
				
	
				
	
				
	
				
	
				
	
				
	
				
	
				
	
				
	
			change_file(key_name){
			var _self = this;
				this.$chooseFile().then(res=>{
					console.log(res)

						const uploadTask = uni.uploadFile({
							url: _self.$fullUrl("/api/feedback/upload?"),
							filePath: res[0].path,
							name: "file",
							formData: {
								i_want_to_customize: "test",
							},
							header: {
								"x-auth-token": _self.$store.state.user.token,
							},
							success: function(uploadFileRes) {
								console.log(uploadFileRes)
								var filename = JSON.parse(uploadFileRes.data).result.url;
								_self.form[key_name] = filename;
							},
						});

						uploadTask.onProgressUpdate(function(res) {
							_self.percent = res.progress;
							console.log("上传进度" + res.progress);
							console.log("已经上传的数据长度" + res.totalBytesSent);
							console.log(
								"预期需要上传的数据总长度" + res.totalBytesExpectedToSend
							);
						});

				})
		},
		change_img(key_name) {
			var _self = this;
			_self.upload_img_flag = false
			// 选择图像方法
			uni.chooseImage({
				count: 1,
				sizeType: ['original', 'compressed'], //可以指定是原图还是压缩图，默认二者都有
				sourceType: ['album'], //从相册选择
				success: function(res) {
					const tempFilePaths = res.tempFilePaths;
					const uploadTask = uni.uploadFile({
						url: _self.$fullUrl('/api/adoption_application/upload?'),
						filePath: tempFilePaths[0],
						name: 'file',
						formData: {
							'adoption_application': 'test'
						},
						header: {
							'x-auth-token': _self.$store.state.user.token
						},
						success: function(uploadFileRes) {
							var filename = JSON.parse(uploadFileRes.data).result.url
							var img_url = filename
							_self.form[key_name] = img_url
						}
					});

					uploadTask.onProgressUpdate(function(res) {
						_self.percent = res.progress;
						console.log('上传进度' + res.progress);
						console.log('已经上传的数据长度' + res.totalBytesSent);
						console.log('预期需要上传的数据总长度' + res.totalBytesExpectedToSend);
					});
				},
				error: function(e) {
					console.log(e);
				}
			});
		},

		/**
		 * 获取对象后获取缓存表单
		 * @param {Object} json
		 * @param {Object} func
		 */
		get_obj_before(param){
			var form = uni.db.get("form");
			if (form) {
        delete(form.examine_state)
        delete(form.examine_reply)
				this.obj = uni.push(this.obj ,form);
				this.form = uni.push(this.form ,form);
			}
			var arr = []
			for (let key in form) {
				arr.push(key)
			}
			for (var i=0;i<arr.length;i++){
				this.disabledObj[arr[i] + '_isDisabled'] = true
			}
																						if (this.form["application_time"] && JSON.stringify(this.form["application_time"]).indexOf("-")===-1) {
				this.form["application_time"] = this.$toTime(parseInt(this.form["application_time"]), "yyyy-MM-dd hh:mm:ss")
			}
							uni.db.del("form");
			return param;
		},

		/**
		 * 获取对象后获取缓存表单
		 * @param {Object} json
		 * @param {Object} func
		 */
		get_obj_after(json ,func){
			var form = uni.db.get("form");
			var obj = Object.assign({} ,form ,this.obj);
			if (form) {
				this.obj = uni.push(this.obj ,obj);
			}
			if (form) {
				this.form = uni.push(this.form ,form);
			}
			if(func){
				func(json);
			}
		},

	},
	onLoad(){
				this.get_user_session_applying_for_users();
				this.get_list_user_applying_for_users();
																																},
}
</script>

<style scoped>
	input{
		font-size: 10px;
	}

	.form_edit {
		background-color: #fff;
		margin-bottom: 0.5rem;
		padding: 1rem;
		font-size: 10px;
	}

	.item {
		display: flex;
		padding: 0.2rem 0;
	}

	.left_text {
		flex: 0 0 25%;
		display: flex;
		align-items: center;
	}

	.right_text {
		flex: 0 0 75%;
		border-bottom: 1px solid #eee;
	}
	.right_text.btn_warp{
		border-bottom: 0;
	}

	.btn_submit {
		text-align: center;
		background-color: #fff;
		padding: 0.3rem;
		margin: 0.1rem 1rem;
		border: 1px solid #eee;
		border-radius: 0.5rem;
	}

	.btn_submit:hover {
		opacity: 0.5;
	}
	.btn_add_img{
		color: #D3D3D3;
		text-align: center;
		border: 1px solid #eee;
		height: 5rem;
		width: 5rem;
		position: relative;
	}
	.btn_add_img text{
		font-size: 35px;
		position: absolute;
		left: 50%;
		top: 50%;
		transform: translate(-50%,-50%);
	}




</style>
<style scoped>
/*新样式*/
.diy_text_row {
  display: inline-block;
}
.container {
	margin-top:1rem ;
	padding: 1rem;
    -webkit-box-shadow: 0px 0px 0px #888888;
    box-shadow: 0px 0px 0px #888888;
}
.primary_btn{
		background-color: #22B8B8;
		color: #FFFFFF;
	}
	.btn_submit{
		padding: 0;
		margin-top:1rem ;
	}
	.row-item {
		padding: 10px 10px;
	    background: #f8f6fc;
		margin-bottom: 1rem;
	}
	.diy_field{
		padding-left: 1rem;
	}
	.diy_title{
		align-items: center;
        font-size: 14px;
        color: #333;
	}

	.row-item{
		display: flex !important;
		align-items: baseline;
	}
	.diy_select_flex{
		flex: 1;
	}
	.query_select{
		flex: 1;
		border-color: rgb(229, 229, 229);
		background-color: rgb(255, 255, 255);
		border-radius: 4px;
		box-sizing: border-box;
		flex: 1;
		width: 100%;
		line-height: 2;
		font-size: 14px;
		height: 2.4em;
		min-height: 2.4em;
		display: block;
		outline:none;
	}
</style>

