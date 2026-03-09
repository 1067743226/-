<template>
	<view class="diy_details diy_div_wandering_animals">
		<view v-if="Object.keys(obj).length!==0" class="warp">
			<view class="container">
				<view class="row">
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
					<view v-if="$check_field('get','animal_photos')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>动物照片:</span>
						</view>
							<view class="diy_field diy_img">
							<image style="width:100%;height:auto;" :src="$fullUrl(obj['animal_photos'])" mode="widthFix"></image>
						</view>
						</view>
					<view v-if="$check_field('get','discovery_date')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>发现日期:</span>
						</view>
							<view class="diy_field diy_date">
							<text>
								{{ $toTime(obj["discovery_date"],"yyyy-MM-dd") }}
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
					<view v-if="$check_field('get','animal_details')" class="col-12 col-md-6">
						<view class="diy_title">
							<span>动物详情:</span>
						</view>
							<view class="diy_field diy_desc">
							<text>
								{{ obj["animal_details"] }}
							</text>
						</view>
						</view>
				</view>
			</view>
		</view>

			<view class="warp">
			<view class="container">
				<view class="row">
					<view class="col">
						<button type="button" class="diy_btn" @click="to_form('/pages/adoption_application/edit')" v-if="$check_action('/adoption_application/edit','add') || $check_action('/adoption_application/edit','set')" >申请领养</button>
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
						wandering_animals_id: 0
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
				var res = await this.$get(getApp().globalData.host + "/api/wandering_animals/get_obj", {
					wandering_animals_id:this.query.wandering_animals_id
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
			} else if (this.query["wandering_animals_id"] !==0) {
				await this.get_obj_by_id();
			}
		}
	}
</script>

<style scoped>
	.div_wandering_animals_details {}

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
