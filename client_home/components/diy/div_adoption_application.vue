<template>
	<view class="diy_details diy_div_adoption_application">
		<view v-if="Object.keys(obj).length!==0" class="warp">
			<view class="container">
				<view class="row">
					<view v-if="$check_field('get','applying_for_users')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>申请用户:</span>
						</view>
							<view class="diy_field diy_uid">
							<text>
								{{ get_user_applying_for_users(obj['applying_for_users']) }}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','user_name')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>用户姓名:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["user_name"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','user_gender')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>用户性别:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["user_gender"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','mobile_phone_number')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>手机号码:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["mobile_phone_number"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','animal_number')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>动物编号:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["animal_number"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','animal_nickname')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>动物昵称:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["animal_nickname"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','animal_species')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>动物种类:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["animal_species"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','placement_location')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>安置地点:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["placement_location"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','application_number')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>申请单号:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["application_number"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','application_time')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>申请时间:</span>
						</view>
							<view class="diy_field diy_datetime">
							<text>
								{{ $toTime(obj["application_time"],"yyyy-MM-dd hh:mm:ss") }}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','reason_for_adoption')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>领养理由:</span>
						</view>
							<view class="diy_field diy_desc">
							<text>
								{{ obj["reason_for_adoption"] }}
							</text>
						</view>
						</view>
				</view>
			</view>
		</view>

	</view>
</template>

<script>
	import mixin from "@/libs/mixins/component.js";
	export default {
		mixins: [mixin],
		props: {
			obj_goods: {
				type: Object,
				default(){
					return {}
				}
			},
			query:{
				type: Object,
				default(){
					return {
						adoption_application_id: 0
					}
				}
			}
		},
		data() {
			return {
				obj_goods_type: {},
				obj: {},
					// 用户列表
				list_user_applying_for_users: [],
														}
		},
		methods: {
			async get_obj_goods_type() {
				var res = await this.$get(getApp().globalData.host + "/api/goods_type/get_obj", {
					name: this.obj_goods.type
				})

				if (res.result.obj) {
					this.obj_goods_type = res.result.obj
				} else {
					console.log("没有请求到商品分类");
				}
			},
			async get_obj_by_goods() {
				var {
					source_table,
					source_field
				} = this.obj_goods_type
				var {
					source_id
				} = this.obj_goods
				var query = {}
				query[source_field] = source_id
				this.$get(getApp().globalData.host + "/api/" + source_table + "/get_obj", {}, (res) => {
					if (res.result.obj) {
						this.obj = res.result.obj
					} else {
						console.log("没有请求到商品分类");
					}
				})
			},
			async get_obj_by_id(){
				var res = await this.$get(getApp().globalData.host + "/api/adoption_application/get_obj", {
					adoption_application_id:this.query.adoption_application_id
				})

				if (res.result && res.result.obj) {
					this.obj = res.result.obj
				} else {
					console.log("没有请求到商品分类");
				}
			},
				/**
			 * 获取注册用户用户列表
			 */
			async get_list_user_applying_for_users() {
				var json = await this.$get(getApp().globalData.host + "/api/user/get_list?user_group=注册用户");
				if(json.result && json.result.list){
					this.list_user_applying_for_users = json.result.list;
				}
				else if(json.error){
					console.error(json.error);
				}
			},
			get_user_applying_for_users(id){
				let obj = this.list_user_applying_for_users;
				let ret = "";
				for(let i=0;i<obj.length;i++){
					if(obj[i].user_id==id){
						ret = obj[i].nickname+"-"+obj[i].username;
					}
				}
				return ret;
			},
													},
		created() {
				this.get_list_user_applying_for_users();
													},
		async onLoad(){
			if (Object.keys(this.obj_goods).length !== 0) {
				await this.get_obj_goods_type();
				await this.get_obj_by_goods();
			} else if (this.query["adoption_application_id"] !==0) {
				await this.get_obj_by_id();
			}
		}
	}
</script>

<style scoped>
	.div_adoption_application_details {}

	.details {
		background-color: #fff;
		margin-bottom: 0.5rem;
		padding: 1rem;
		font-size: 10px;
	}

	.item {
		display: flex;
		padding: 0.2rem 0;
		border-bottom: 1px solid #eee;
	}

	.left_text {
		flex: 0 0 25%;
	}

	.right_text {
		flex: 0 0 75%;
	}
	.edit_nav{
		text-align: center;
		background-color: #fff;
		padding: 0.3rem;
		margin: 0.1rem 1rem;
		border: 1px solid #eee;
		border-radius: 0.5rem;
	}
</style>
