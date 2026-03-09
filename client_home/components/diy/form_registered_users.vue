<template>
	<div>
			<view v-if="$check_register_field('add','user_name','/registered_users/view')" class="col-12 col-md-6">
			<view class="diy_title">
				<text>
					用户姓名:
				</text>
			</view>
									<!-- 文本 -->
				<view class="diy_field diy_text">
					<input type="text" id="form_user_name" v-model="form['user_name']" @blur="handleBlur($event.target.value,'user_name')"  placeholder="请输入用户姓名" />
				</view>
							</view>
				<view v-if="$check_register_field('add','user_gender','/registered_users/view')" class="col-12 col-md-6">
			<view class="diy_title">
				<text>
					用户性别:
				</text>
			</view>
					<!-- 选项 -->
			<view class="diy_field diy_down">
				<uni-data-select
						id="form_user_gender"
						v-model="form['user_gender']"
						:localdata="list_user_gender"
						@change="change_user_gender"
				></uni-data-select>
			</view>
				</view>
				<view v-if="$check_register_field('add','pet_nickname','/registered_users/view')" class="col-12 col-md-6">
			<view class="diy_title">
				<text>
					宠物昵称:
				</text>
			</view>
									<!-- 文本 -->
				<view class="diy_field diy_text">
					<input type="text" id="form_pet_nickname" v-model="form['pet_nickname']" @blur="handleBlur($event.target.value,'pet_nickname')"  placeholder="请输入宠物昵称" />
				</view>
							</view>
				<view v-if="$check_register_field('add','pet_species','/registered_users/view')" class="col-12 col-md-6">
			<view class="diy_title">
				<text>
					宠物种类:
				</text>
			</view>
					<!-- 选项 -->
			<view class="diy_field diy_down">
				<uni-data-select
						id="form_pet_species"
						v-model="form['pet_species']"
						:localdata="list_pet_species"
						@change="change_pet_species"
				></uni-data-select>
			</view>
				</view>
				<view v-if="$check_register_field('add','mobile_phone_number','/registered_users/view')" class="col-12 col-md-6">
			<view class="diy_title">
				<text>
					手机号码:
				</text>
			</view>
					<!-- 手机 -->
			<view class="diy_field diy_phone">
				<input type="text" id="form_mobile_phone_number" v-model="form['mobile_phone_number']" @blur="handleBlur($event.target.value,'mobile_phone_number')" placeholder="请输入手机号码" />
			</view>
				</view>
		</div>
</template>

<script>
						export default {
		model: {
			prop: "form",
			event: "change"
		},
		props: {
			form: {
				type: Object,
				default: ()=>{
					return {
						url_upload: "~/api/registered_users/upload?",
					}
				}
			}
		},
		data(){
			return {
								"list_user_gender": [],
														"list_pet_species": [],
							}
		},
		methods: {
					/**
			 * 获取用户性别列表
			 */
			async get_list_user_gender() {
									['男','女'].map((o) => this.list_user_gender.push({value:o,text:o}));
											},
			change_user_gender(val) {
				if (val === "全部" || val === "") {
					this.$emit('change',{"value":"","type":"user_gender"})
				}else{
					this.$emit('change',{"value":val,"type":"user_gender"})
				}
									},
						/**
			 * 获取宠物种类列表
			 */
			async get_list_pet_species() {
												var json = await this.$get("~/api/pet_species/get_list?");
				if(json.result && json.result.list){
					json.result.list.map((o) => this.list_pet_species.push({value:o.category_name,text:o.category_name}));
				}
				else if(json.error){
					console.error(json.error);
				}
							},
			change_pet_species(val) {
				if (val === "全部" || val === "") {
					this.$emit('change',{"value":"","type":"pet_species"})
				}else{
					this.$emit('change',{"value":val,"type":"pet_species"})
				}
									},
					/**
			 * 上传图片
			 * @param {Object} param文件参数
			 */
			change_img(key_name){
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
							url: _self.$fullUrl('/api/registered_users/upload?'),
							filePath: tempFilePaths[0],
							name: 'file',
							formData: {
								'i_want_to_customize': 'test'
							},
							header: {
								'x-auth-token': "null"
							},
							success: function(uploadFileRes) {
								var filename = JSON.parse(uploadFileRes.data).result.url
								_self.$delete(_self.form,key_name);
								_self.$set(_self.form,key_name,filename);
								_self.handleBlur(filename,key_name);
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
			handleBlur(value,type){
				this.$emit('change',{value,type})
			}
		},
    mounted(){
						this.get_list_user_gender();
								this.get_list_pet_species();
						}
	}
</script>

<style>
.col-md-6{
	display: flex;
	margin-bottom: 1.25rem;
	height: 36px;
}
.diy_title{
	/* flex: 1.2; */
	display: inline-block;
	width: 5.0625rem;
	margin-right: 0.3125rem;
	font-size: 0.875rem;
    color: #333;
		padding-top: 0.3125rem;
}
.diy_field{
	/* flex: 5; */
	display: inline-block;
	width: 100%;
	background: #ffffff;
	height: 2.25rem;
	line-height:  2.25rem;
	border-radius: 0.25rem;
	padding-left: 0.625rem;


	}
	.diy_field input{
		display: inline;
		font-size: 0.875rem;
	}
</style>
