<template>
	<view class="list_wandering_animals list_com--new" style="background-color: #fff;">
		<!-- 视图 -->
		<view class="wandering_animals_block box_wrap" >
			<navigator class="item_wandering_animals box_style" v-for="(o, i) in list"  :key="i" :url="'/pages/wandering_animals/details?wandering_animals_id=' + o['wandering_animals_id']">
					<view class="view" v-if="0 && $check_index_field('get','animal_number','/wandering_animals/list')">
					<view class="title" v-if="true">
						<span>动物编号</span>
					</view>
							<view class="diy_field text" >
						<span>{{ o["animal_number"] }}</span>
					</view>
						</view>
						<view class="view" v-if="1 && $check_index_field('get','animal_nickname','/wandering_animals/list')">
					<view class="title" v-if="true">
						<span>动物昵称</span>
					</view>
							<view class="diy_field text" >
						<span>{{ o["animal_nickname"] }}</span>
					</view>
						</view>
						<view class="view" v-if="1 && $check_index_field('get','animal_species','/wandering_animals/list')">
					<view class="title" v-if="true">
						<span>动物种类</span>
					</view>
							<view class="diy_field text" >
						<span>{{ o["animal_species"] }}</span>
					</view>
						</view>
						<view class="view" v-if="1 && $check_index_field('get','animal_photos','/wandering_animals/list')">
					<view class="title" v-if=" false">
						<span>动物照片</span>
					</view>
							<view class="diy_field image" >
						<image style="width:100%;height: 5rem;" :src="$fullUrl(o['animal_photos']) || '/static/img/default.png'" mode="scaleToFill" />
					</view>
						</view>
						<view class="view" v-if="0 && $check_index_field('get','discovery_date','/wandering_animals/list')">
					<view class="title" v-if="true">
						<span>发现日期</span>
					</view>
							<view class="diy_field time" >
						<span>{{ $toTime(o["discovery_date"] ,"yyyy-MM-dd") }}</span>
					</view>
						</view>
						<view class="view" v-if="1 && $check_index_field('get','placement_location','/wandering_animals/list')">
					<view class="title" v-if="true">
						<span>安置地点</span>
					</view>
							<view class="diy_field text" >
						<span>{{ o["placement_location"] }}</span>
					</view>
						</view>
						<view class="view" v-if="0 && $check_index_field('get','animal_details','/wandering_animals/list')">
					<view class="title" v-if="true">
						<span>动物详情</span>
					</view>
							<view class="diy_field text" >
						<span>{{ o["animal_details"] }}</span>
					</view>
						</view>
					<view class="bottom-view">
					<view class="praise-title">点赞数<span>{{ o["praise_len"] }}</span></view>
				</view>
				<view class="view">
					<view class="create_time_block diy_field number">
						<span>{{ $toTime(o["create_time"],"yyyy-MM-dd hh:mm:ss") }}</span>
					</view>
				</view>
			</navigator>
		</view>
		<!-- /视图 -->
	</view>
</template>

<script>
	export default {
		props: {
			list: {
				type: Array,
				default: function() {
					return [];
				}
			}
		},
		data() {
			return {
										}
		},
		methods: {
			/**
			 *  跳转链接
			 *  @param {Object} id
			 */
			to_nav(id) {
				this.$nav('/pages/wandering_animals/details?wandering_animals_id=' + id)
			},
									},
		created() {
									}
	}
</script>

<style scoped>
	.list_wandering_animals {
		/* padding: 0 1rem; */
		margin-bottom: 1rem;
	}

	.list_wandering_animals .list_wandering_animals_table {
		width: 100%;
		padding: 5px 0;
	}

	.list_wandering_animals .list_wandering_animals_table .btn_change_table {
		margin-left: auto;
		font-weight: bold;
		padding: 0.5rem 0;
		width: 100px;
		text-align: center;
		font-size: 0.875rem;
		border: 1px solid #CCCCCC;
		border-radius: 1rem;
		margin-bottom: 0.25rem;
	}

	.list_wandering_animals .list_wandering_animals_table .wandering_animals_table_block .uni-table-td{
		padding: 8px;
	}

	.list_wandering_animals .list_wandering_animals_table .wandering_animals_table_block .image {
		width: 10%;
	}

	.list_wandering_animals .list_wandering_animals_table .wandering_animals_table_block .text {
		overflow: hidden;
		width: 30%;
		font-size: 0.5rem;
	}

	.list_wandering_animals .list_wandering_animals_table .wandering_animals_table_block .hits {
		width: 12%;
		font-size: 0.5rem;
	}

	.list_wandering_animals .list_wandering_animals_table .wandering_animals_table_block .praise {
		width: 12%;
		font-size: 0.5rem;
	}

	.list_wandering_animals .list_wandering_animals_table .wandering_animals_table_block .create_time {
		width: 26%;
		font-size: 0.5rem;
	}
	.list_wandering_animals .item_wandering_animals {
		display: flex;
		justify-content: space-between;
		align-items: stretch;
		padding: 0.75rem 1rem;

	}
	.list_wandering_animals .item_wandering_animals+.item_wandering_animals{
		border-top: 1px solid #dbdbdb;
	}
	.list_wandering_animals .item_wandering_animals .left>image {
		position: relative;
		top: 50%;
		transform: translate(0, -50%);
		border-radius: 0.5rem;
	}

	.list_wandering_animals .item_wandering_animals .right_block {
		width: calc(100% - 5rem);
		display: flex;
		flex-direction: column;
		justify-content: space-between;
	}

	.list_wandering_animals .top {
		font-size: 0.9rem;
	}


	.list_wandering_animals .time {
		font-size: 0.6rem;
		color: var(--color_grey)
	}

	.list_wandering_animals .bottom {
		display: flex;
		justify-content: space-between;
		align-items: baseline;
		font-size: 0.5rem;
		color: var(--color_grey)
	}

	.list_wandering_animals .see {
		margin-left: 1rem;
	}
	.box_wrap{
		padding: 0.75rem;
	}
	.box_style{
		margin-bottom: 0.75rem;
		padding: 0.375rem;
		display: inline-block !important;
		border: 0.075rem solid #ccc;
		border-radius: 0.375rem;
		overflow: hidden;
	}
	.box_style:nth-child(even){
		margin-left: 0.60rem;
	}
	.box_style:nth-child(even){
		margin-left: 0.60rem;
	}
	.bottom-view,.create_time_block{
		font-size: 12px;
		color: #666666;
	}
	.bottom-view view{
		display: inline-block;
	}
	.bottom-view span{
		margin-left: 5px;
		margin-right: 10px;
	}
/* new style start */
	.list_com--new .box_wrap{
		display: flex;
		flex-wrap: wrap;
		padding-left: 0 !important;
		padding-right: 0 !important;
		justify-content: space-between;
	}
	.list_com--new .box_style:nth-child(even) {
    	margin-left: 0 !important;
	}
    .list_com--new .box_wrap .box_style{
		display: inline-block !important;
		width: 48%;
		max-width: 48%;
		overflow: hidden;
		border-color: var(--color_primary);
		box-sizing: border-box;
		padding:8px!important;
    }
    .list_com--new .view{
        display: flex;
        overflow: hidden;
		width:100%;
    }

    .list_com--new .view .title span{
       white-space: nowrap;
    }
    .list_com--new .view .text{
        display: flex;
        color: var(--color_primary);
        margin-left: 10px;
        border-bottom: 1px solid #ccc;
        white-space: nowrap;
    }
     .list_com--new .view .text span{
        max-width: 100px;
        overflow: hidden;
        text-overflow: ellipsis;
    }

     .list_com--new .view .number{
        color: var(--color_primary);
    }

    .list_com--new .view .image{
        width: 100%;
        border-bottom: 1px solid #ccc;
		margin-top:5px;
    }

	.list_com--new .diy_field.text{
		overflow: hidden;
		margin-right: -8px;
	}

/* new style start */

</style>

