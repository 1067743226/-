<template>
	<view class="diy_details diy_div_lost_notice">
		<view v-if="Object.keys(obj).length!==0" class="warp">
			<view class="container">
				<view class="row">
					<view v-if="$check_field('get','loss_reporting_number')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>挂失编号:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["loss_reporting_number"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','pet_nickname')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>宠物昵称:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["pet_nickname"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','pet_species')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>宠物种类:</span>
						</view>
							<view class="diy_field diy_text">
							<text>
								{{obj["pet_species"]}}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','pet_photos')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>宠物照片:</span>
						</view>
							<view class="diy_field diy_img">
							<image style="width:100%;height:auto;" :src="$fullUrl(obj['pet_photos'])" mode="widthFix"></image>
						</view>
						</view>
					<view v-if="$check_field('get','reported_loss_date')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>挂失日期:</span>
						</view>
							<view class="diy_field diy_date">
							<text>
								{{ $toTime(obj["reported_loss_date"],"yyyy-MM-dd") }}
							</text>
						</view>
						</view>
					<view v-if="$check_field('get','lost_description')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>丢失描述:</span>
						</view>
							<view class="diy_field diy_desc">
							<text>
								{{ obj["lost_description"] }}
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
						lost_notice_id: 0
					}
				}
			}
		},
		data() {
			return {
				obj_goods_type: {},
				obj: {},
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
				var res = await this.$get(getApp().globalData.host + "/api/lost_notice/get_obj", {
					lost_notice_id:this.query.lost_notice_id
				})

				if (res.result && res.result.obj) {
					this.obj = res.result.obj
				} else {
					console.log("没有请求到商品分类");
				}
			},
								},
		created() {
								},
		async onLoad(){
			if (Object.keys(this.obj_goods).length !== 0) {
				await this.get_obj_goods_type();
				await this.get_obj_by_goods();
			} else if (this.query["lost_notice_id"] !==0) {
				await this.get_obj_by_id();
			}
		}
	}
</script>

<style scoped>
	.div_lost_notice_details {}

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
