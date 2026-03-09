<template>
	<view class="diy_edit page_contact_feedback" id="contact_feedback_edit">
		<view class='warp'>
			<view class='container'>
				<view class='row'>
							<view v-if="$check_field('set','registered_users') || $check_field('add','registered_users') || $check_field('get','registered_users')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								注册用户:
							</text>
						</view>
						<view class="diy_field diy_down diy_text_row diy_select_flex">
							<uni-data-select
									id="form_registered_users"
									v-model="form['registered_users']"
									:localdata="list_user_registered_users"
									:clear="!disabledObj['registered_users_isDisabled']"
									:disabled="disabledObj['registered_users_isDisabled']"
									v-if="(form['registered_users'] && $check_field('set','registered_users')) || (!form['registered_users'] && $check_field('add','registered_users'))"
							></uni-data-select>
							<text v-else-if="$check_field('get','registered_users')">{{ form['registered_users'] }}</text>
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
								<view v-if="$check_field('set','feedback_time') || $check_field('add','feedback_time') || $check_field('get','feedback_time')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								反馈时间:
							</text>
						</view>
								<!-- 日长 -->
						<view class="diy_field diy_datetime diy_text_row">
							<uni-datetime-picker :disabled="disabledObj['feedback_time_isDisabled']" type="datetime" id="form_feedback_time" v-model="form['feedback_time']" placeholder="请输入反馈时间" v-if="(form['feedback_time'] && $check_field('set','feedback_time')) || (!form['feedback_time'] && $check_field('add','feedback_time'))" />
							<text v-else-if="$check_field('get','feedback_time')">{{ form['feedback_time'] }}</text>
						</view>
							</view>
								<view v-if="$check_field('set','feedback_type') || $check_field('add','feedback_type') || $check_field('get','feedback_type')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								反馈类型:
							</text>
						</view>
								<!-- 选项 -->
						<view class="diy_field diy_down diy_text_row diy_select_flex">
							<uni-data-select
									id="form_feedback_type"
									v-model="form['feedback_type']"
									:localdata="list_feedback_type"
									v-if="(form['feedback_type'] && $check_field('set','feedback_type')) || (!form['feedback_type'] && $check_field('add','feedback_type'))"
							></uni-data-select>
							<text v-else-if="$check_field('get','feedback_type')">{{ form['feedback_type'] }}</text>
						</view>
							</view>
								<view v-if="$check_field('set','upload_images') || $check_field('add','upload_images') || $check_field('get','upload_images')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								上传图片:
							</text>
						</view>
								<!-- 图片 -->
						<!-- 修改权限 -->
						<view class="diy_field diy_img diy_text_row" v-if="form['upload_images'] && $check_field('set','upload_images')">
							<image v-if="disabledObj['upload_images_isDisabled']" :src="$fullUrl(form['upload_images'])" />
							<image v-if="!disabledObj['upload_images_isDisabled']" :src="$fullUrl(form['upload_images'])" @click="change_img('upload_images')" />
						</view>
						<!-- 添加权限 -->
						<view class="diy_field diy_img diy_text_row" v-else-if="!form['upload_images'] && $check_field('add','upload_images')">
							<view v-if="disabledObj['upload_images_isDisabled']" class="btn_add_img">
								<text>+</text>
							</view>
							<view v-if="!disabledObj['upload_images_isDisabled']" class="btn_add_img diy_text_row" @click="change_img('upload_images')">
								<text>+</text>
							</view>
						</view>
						<!-- 查询权限 -->
						<view class="diy_field diy_img diy_text_row" v-else-if="$check_field('get','upload_images')">
							<image :src="$fullUrl(form['upload_images'])" />
						</view>
						<uni-icons style="display: none;" class="forward" type="forward" id="form_img_upload_images"></uni-icons>
							</view>
								<view v-if="$check_field('set','feedback_content') || $check_field('add','feedback_content') || $check_field('get','feedback_content')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								反馈内容:
							</text>
						</view>
								<!-- 多文本 -->
						<view class="diy_field diy_desc diy_text_row">
							<textarea id="form_feedback_content" v-model="form['feedback_content']" v-if="(form['feedback_content'] && $check_field('set','feedback_content')) || (!form['feedback_content'] && $check_field('add','feedback_content'))" :disabled="disabledObj['feedback_content_isDisabled']"/>
							<text v-else-if="$check_field('get','feedback_content')">{{ form['feedback_content'] }}</text>
						</view>
							</view>
								<view v-if="$check_field('set','reply_content') || $check_field('add','reply_content') || $check_field('get','reply_content')" class="col-12 col-md-6 row-item">
						<view class="diy_title diy_text_row">
							<text>
								回复内容:
							</text>
						</view>
								<!-- 多文本 -->
						<view class="diy_field diy_desc diy_text_row">
							<textarea id="form_reply_content" v-model="form['reply_content']" v-if="(form['reply_content'] && $check_field('set','reply_content')) || (!form['reply_content'] && $check_field('add','reply_content'))" :disabled="disabledObj['reply_content_isDisabled']"/>
							<text v-else-if="$check_field('get','reply_content')">{{ form['reply_content'] }}</text>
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
			url_get_obj:"~/api/contact_feedback/get_obj?",
			url_add:"~/api/contact_feedback/add?",
			url_set:"~/api/contact_feedback/set?",

			// 登录权限
			oauth: {
				"signIn": true,
				"user_group": []
			},

			// 查询条件
			query: {
					"registered_users": 0,
						"user_name": "",
						"mobile_phone_number": "",
						"feedback_time": "",
						"feedback_type": "",
						"upload_images": "",
						"feedback_content": "",
						"reply_content": "",
					"contact_feedback_id": 0
			},

			obj: {
					"registered_users": 0, // 注册用户
						"user_name":  '', // 用户姓名
						"mobile_phone_number":  '', // 手机号码
						"feedback_time": this.$toTime(new Date().getTime(), "yyyy-MM-dd hh:mm:ss"),
						"feedback_type":  '', // 反馈类型
						"upload_images":  '', // 上传图片
						"feedback_content":  '', // 反馈内容
						"reply_content":  '', // 回复内容
					"contact_feedback_id": 0,

			},

			// 表单字段
			form: {
					"registered_users": 0, // 注册用户
						"user_name":  '', // 用户姓名
						"mobile_phone_number":  '', // 手机号码
						"feedback_time": this.$toTime(new Date().getTime(), "yyyy-MM-dd hh:mm:ss"),
						"feedback_type":  '', // 反馈类型
						"upload_images":  '', // 上传图片
						"feedback_content":  '', // 反馈内容
						"reply_content":  '', // 回复内容
					"contact_feedback_id": 0,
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
													list_feedback_type: [],
								
			field:"contact_feedback_id",
			table_key:"contact_feedback",

		}
	},
	methods: {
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

				/**
		 * 获取注册用户用户列表
		 */
		async get_list_user_registered_users() {
			// if(this.user_group !== "管理员" && this.form["registered_users"] === 0) {
			//     this.form["registered_users"] = this.user.user_id;
			// }
			var json = await this.$get("~/api/user/get_list?user_group=注册用户");
			if(json.result && json.result.list){
				json.result.list.map((o) => this.list_user_registered_users.push({value:o.user_id,text:o.nickname + '-' + o.username}));
			}
			else if(json.error){
				console.error(json.error);
			}
		},
				async get_user_session_registered_users(){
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
							_this.form["registered_users"] = user_id
							_this.disabledObj['registered_users' + '_isDisabled'] = true
							for (var i=0;i<arr.length;i++){
                if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
                  for (var j = 0; j < arrForm.length; j++) {
                    if (arr[i] === arrForm[j]) {
                      if (arr[i] !== "registered_users") {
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
	
	
				
	
				
	
				
	
				/**
		 * 获取反馈类型列表
		 */
		async get_list_feedback_type() {
					['宠物挂失','流浪动物','其他'].map((o) => this.list_feedback_type.push({value:o,text:o}));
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
						url: _self.$fullUrl('/api/contact_feedback/upload?'),
						filePath: tempFilePaths[0],
						name: 'file',
						formData: {
							'contact_feedback': 'test'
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
										if (this.form["feedback_time"] && JSON.stringify(this.form["feedback_time"]).indexOf("-")===-1) {
				this.form["feedback_time"] = this.$toTime(parseInt(this.form["feedback_time"]), "yyyy-MM-dd hh:mm:ss")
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
				this.get_user_session_registered_users();
				this.get_list_user_registered_users();
													this.get_list_feedback_type();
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

