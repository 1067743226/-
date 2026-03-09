<template>
	<div class="page_user my_home" id="user_address">
		<div class="warp">
			<div class="container">
				<div class="row justify-content-between">
					<div class="col-12 col-md-3">
						<div class="card_menu">
							<!-- 左侧边栏 -->
						</div>
					</div>
					<div class="col-12 col-md-9">
						<div class="card_addres pl-2">
							<div class="warp">
								<div class="container-fluid">
									<div class="d-row-line">
										<div style="text-align: center;">数据统计中心</div>
									</div>
									<div class="d-row" style="height: 300px;">
																																																																																																																						<view class="d-col" v-if="user_group == '管理员' || $check_figure('/wandering_animals/table')" :span="8">
															<div class="card chart">
																																																																																																						<h5 class="title">流浪动物统计图</h5>
																<pieChart v-if="list_wandering_animals.length" id="list_wandering_animals" :list="list_wandering_animals" :title="'流浪动物统计'"></pieChart>
																<div v-if="!list_wandering_animals.length">流浪动物没有符合条件的数据</div>
																																																																																																																																																							</div>
														</view>
																																																									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import mixin from "@/libs/mixins/page.js";
	import pieChart from "@/components/charts/pie_chart";
	export default {
		mixins: [mixin],
		data() {
			return {
					activeName: "third",
																																																																																								list_wandering_animals: [],
																																															url_user_count: "~/api/user/count?",
														url_article_hits: "~/api/article/sum?field=hits",
														};
		},
		mounted() {
		},
		methods: {
			async get_nickname(list,flag){
				if (flag) {
					for (let i=0;i<list.length;i++){
						await this.$get(
								"~/api/user/get_obj?user_id="+list[i],
								null,
								(json) => {
									if (json.result) {
										list[i] = json.result.obj.nickname;
									}
								});
					}
				}else {
					for (let i=0;i<list.length;i++){
						await this.$get(
								"~/api/user/get_obj?user_id="+list[i].name,
								null,
								(json) => {
									if (json.result) {
										list[i].name = json.result.obj.nickname;
									}
								});
					}
				}
			},
			// 获取饼状图统计图数据
																																																																																										// 获取流浪动物统计图数据
						get_list_wandering_animals() {
							let data = {};
														let flag = false;
																					this.$get("~/api/wandering_animals/list_group?groupby=animal_species", data, (json) => {
								if (json.result) {
									var list = json.result.list;
									this.list_wandering_animals = list.map((o) => {
										return {
																		name: o[1],
																		value: o[0]
										};
									});
									if (flag){
										this.get_nickname(this.list_wandering_animals,false);
									}
								}
							});
						},
																																																																															}
		,created() {
																																							// 执行流浪动物数据获取
				this.get_list_wandering_animals();
																							}
		,components: {
			pieChart,
		},
	};
</script>

<style scoped>
	.container {
		min-height: 800px;
		box-shadow: none;
	}
	h5.title {
		margin: 10px 0px;
	}
</style>
