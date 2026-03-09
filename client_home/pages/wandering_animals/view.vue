<template>
  <view>
    <view class="container diy_view">
      <view>
        <view>
          <view class="">
            <uni-forms :modelValue="form"  v-if="is_view()">

              <uni-forms-item v-if="$check_field('get','animal_number') || ($check_field('add','animal_number') || $check_field('set','animal_number'))" label="动物编号" name="animal_number">
                            <uni-easyinput type="text" v-model="form['animal_number']" v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_number')) || (!form['wandering_animals_id'] && $check_field('add','animal_number'))"  :disabled="true" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','animal_number')">
                  {{ form['animal_number'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','animal_nickname') || ($check_field('add','animal_nickname') || $check_field('set','animal_nickname'))" label="动物昵称" name="animal_nickname">
                            <uni-easyinput type="text" v-model="form['animal_nickname']" v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_nickname')) || (!form['wandering_animals_id'] && $check_field('add','animal_nickname'))" :disabled="disabledObj['animal_nickname_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','animal_nickname')">
                  {{ form['animal_nickname'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','animal_species') || ($check_field('add','animal_species') || $check_field('set','animal_species'))" label="动物种类" name="animal_species">
                    <uni-data-select
                  v-model="form.animal_species"
                  :localdata="list_animal_species"
                  :clear="!disabledObj['animal_species_isDisabled']"
                  :disabled="disabledObj['animal_species_isDisabled']"
                  v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_species')) || (!form['wandering_animals_id'] && $check_field('add','animal_species'))"
                                  ></uni-data-select>
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','animal_species')">
                  {{ form['animal_species'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','animal_photos') || ($check_field('add','animal_photos') || $check_field('set','animal_photos'))" label="动物照片" name="animal_photos">
                    <!-- 修改权限 -->
                <view class="diy_field diy_img" v-if="form['animal_photos'] && $check_field('set','animal_photos')">
                  <image v-if="disabledObj['animal_photos_isDisabled']" :src="$fullUrl(form['animal_photos'])" />
                  <image v-if="!disabledObj['animal_photos_isDisabled']" :src="$fullUrl(form['animal_photos'])" @click="change_img('animal_photos')" />
                </view>
                <!-- 添加权限 -->
                <view class="diy_field diy_img" v-else-if="!form['animal_photos'] && $check_field('add','animal_photos')">
                  <view v-if="disabledObj['animal_photos_isDisabled']" class="btn_add_img">
                    <text>+</text>
                  </view>
                  <view v-if="!disabledObj['animal_photos_isDisabled']" class="btn_add_img" @click="change_img('animal_photos')">
                    <text>+</text>
                  </view>
                </view>
                <!-- 查询权限 -->
                <view class="diy_field diy_img" v-else-if="$check_field('get','animal_photos')">
                  <image :src="$fullUrl(form['animal_photos'])" />
                </view>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','discovery_date') || ($check_field('add','discovery_date') || $check_field('set','discovery_date'))" label="发现日期" name="discovery_date">
                    <uni-datetime-picker v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','discovery_date')) || (!form['wandering_animals_id'] && $check_field('add','discovery_date'))" v-model="form['discovery_date']" type="date" :disabled="disabledObj['discovery_date_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','discovery_date')">
                  {{ form['discovery_date'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','placement_location') || ($check_field('add','placement_location') || $check_field('set','placement_location'))" label="安置地点" name="placement_location">
                            <uni-easyinput type="text" v-model="form['placement_location']" v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','placement_location')) || (!form['wandering_animals_id'] && $check_field('add','placement_location'))" :disabled="disabledObj['placement_location_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','placement_location')">
                  {{ form['placement_location'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','animal_details') || ($check_field('add','animal_details') || $check_field('set','animal_details'))" label="动物详情" name="animal_details">
                    <uni-easyinput type="textarea" v-model="form['animal_details']" v-if="user_group === '管理员' || (form['wandering_animals_id'] && $check_field('set','animal_details')) || (!form['wandering_animals_id'] && $check_field('add','animal_details'))" :disabled="disabledObj['animal_details_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','animal_details')">
                  {{ form['animal_details'] }}
                </text>
                  </uni-forms-item>


            </uni-forms>
            <view class="form_button" v-if="$check_action('/wandering_animals/view','set') || ($check_action('/wandering_animals/view','add') || $check_option('/wandering_animals/table','examine'))">
              <button size="mini" type="primary" @click="submit_()" class="primary_btn">提交</button>
              <button size="mini" @click="cancel()">取消</button>
            </view>
            <view class="form_button" v-else>
              <button size="mini" @click="cancel()">返回</button>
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
  mixins: [mixin],
  data() {
    return {
      field: "wandering_animals_id",
      url_add: "~/api/wandering_animals/add?",
      url_set: "~/api/wandering_animals/set?",
      url_get_obj: "~/api/wandering_animals/get_obj?",
      url_upload: "~/api/wandering_animals/upload?"
	  ,animal_number: null
	  ,animal_nickname: null
	  ,animal_species: null
	  ,animal_photos: null
	  ,discovery_date: null
	  ,placement_location: null
	  ,animal_details: null
      ,query: {
        "wandering_animals_id": 0,
      },

      form: {
            "animal_number": this.$get_stamp(), // 动物编号
                    "animal_nickname":  '', // 动物昵称
                    "animal_species":  '', // 动物种类
                    "animal_photos":  '', // 动物照片
                    "discovery_date": this.$toTime(new Date().getTime(), "yyyy-MM-dd"),
                    "placement_location":  '', // 安置地点
                    "animal_details":  '', // 动物详情
                                    "wandering_animals_id": 0, // ID
                
              },
          disabledObj:{
                        "animal_number_isDisabled": false,
                                "animal_nickname_isDisabled": false,
                                "animal_species_isDisabled": false,
                                "animal_photos_isDisabled": false,
                                "discovery_date_isDisabled": false,
                                "placement_location_isDisabled": false,
                                "animal_details_isDisabled": false,
                                  },
                                                                          // 动物种类选项列表
          list_animal_species: [],
                                                                                                                          }
  },
  methods: {
    /**
     * 提交前验证事件
     * @param {Object} 请求参数
     * @return {String} 验证成功返回null, 失败返回错误提示
     */
    submit_check(param) {
                                                                          if (!param.discovery_date){
        return "发现日期不能为空";
      }
                                                      return null;
    },

    changeLog(v,value){
      this.form[value] = v
    }
	,uploadFile_(type) {
			// #ifdef APP-VUE
				uni.chooseFile({
					count: 1,
					success: (chooseImageRes) => {
						const tempFilePaths = chooseImageRes.tempFilePaths;
						this.successChoose(tempFilePaths[0], type)
					}
				});
			// #endif
			// #ifdef !APP-VUE
				if (uni.getSystemInfoSync().uniPlatform != "mp-weixin" || uni.getSystemInfoSync().platform == "devtools") {
					uni.chooseImage({
						count: 1,
						success: (chooseImageRes) => {
							const tempFilePaths = chooseImageRes.tempFilePaths;
							this.successChoose(tempFilePaths[0], type)
						}
					});
				} else {
					wx.chooseMessageFile({
						count: 1,
						success: (chooseImageRes) => {
							const tempFilePaths = chooseImageRes.tempFiles;
							this.successChoose(tempFilePaths[0].path, type)
						}
					})
				}
			// #endif

		}
		,successChoose(filePath, type) {
			uni.uploadFile({
				url: getApp().globalData.host + '/api/wandering_animals/upload', //仅为示例，非真实的接口地址
				filePath,
				name: 'file',
				success: (uploadFileRes) => {
					if (uploadFileRes.data.error) {
						uni.showToast({title: uploadFileRes.data.error.message, icon: "none"})
					} else {
						this[type] = JSON.parse(uploadFileRes.data).result.url
					}
				}
			});
		}
	,close_(type) {
					if (type == 'animal_number') this['animal_number'] = this.form['animal_number'] = ""
					if (type == 'animal_nickname') this['animal_nickname'] = this.form['animal_nickname'] = ""
					if (type == 'animal_species') this['animal_species'] = this.form['animal_species'] = ""
					if (type == 'animal_photos') this['animal_photos'] = this.form['animal_photos'] = ""
					if (type == 'discovery_date') this['discovery_date'] = this.form['discovery_date'] = ""
					if (type == 'placement_location') this['placement_location'] = this.form['placement_location'] = ""
					if (type == 'animal_details') this['animal_details'] = this.form['animal_details'] = ""
			}
	,submit_() {
					if (this['animal_number'] !== null) this.form['animal_number'] = this['animal_number']
					if (this['animal_nickname'] !== null) this.form['animal_nickname'] = this['animal_nickname']
					if (this['animal_species'] !== null) this.form['animal_species'] = this['animal_species']
					if (this['animal_photos'] !== null) this.form['animal_photos'] = this['animal_photos']
					if (this['discovery_date'] !== null) this.form['discovery_date'] = this['discovery_date']
					if (this['placement_location'] !== null) this.form['placement_location'] = this['placement_location']
					if (this['animal_details'] !== null) this.form['animal_details'] = this['animal_details']
				console.log(this.form)
		this.submit()
	}
    /**
     * 上传文件
     * @param {Object} param文件参数
     */
    ,change_file(key_name){
      var _self = this;
      // 选择图像方法
      uni.chooseFile({
        count: 1,
        sizeType: ['original', 'compressed'], //可以指定是原图还是压缩图，默认二者都有
        sourceType: ['album'], //从相册选择
        success: function(res) {
          const tempFilePaths = res.tempFilePaths;
          const uploadTask = uni.uploadFile({
            url: _self.$fullUrl('/api/wandering_animals/upload?'),
            filePath: tempFilePaths[0],
            name: 'file',
            formData: {
              'i_want_to_customize': 'test'
            },
            header: {
              'x-auth-token': _self.$store.state.user.token
            },
            success: function(uploadFileRes) {
              var filename = JSON.parse(uploadFileRes.data).result.url
              _self.form[key_name] = filename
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
            url: _self.$fullUrl('/api/wandering_animals/upload?'),
            filePath: tempFilePaths[0],
            name: 'file',
            formData: {
              'i_want_to_customize': 'test'
            },
            header: {
              'x-auth-token': _self.$store.state.user.token
            },
            success: function(uploadFileRes) {
              var filename = JSON.parse(uploadFileRes.data).result.url
              _self.form[key_name] = filename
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
                                              if (this.form["discovery_date"] && JSON.stringify(this.form["discovery_date"]).indexOf("-")===-1) {
        this.form["discovery_date"] = this.$toTime(parseInt(this.form["discovery_date"]), "yyyy-MM-dd")
      }
                          uni.db.del("form");
      return param;
    },
        
            
            /**
     * 获取动物种类列表
     */
    async get_list_animal_species() {
                          var json = await this.$get("~/api/pet_species/get_list?");
          if(json.result && json.result.list){
            json.result.list.map((o) => this.list_animal_species.push({value:o.category_name,text:o.category_name}));
          }
          else if(json.error){
            console.error(json.error);
          }
            },
                
            
            
            
            
    
    /**
     * 获取对象之后
     * @param {Object} json
     * @param {Object} func
     */
    get_obj_after(json, func){
                                                              if (this.form["discovery_date"] && JSON.stringify(this.form["discovery_date"]).indexOf("-")===-1) {
        this.form["discovery_date"] = this.$toTime(parseInt(this.form["discovery_date"]),"yyyy-MM-dd")
      }
                                    },

    is_view(){
      var bl = this.user_group == "管理员";

      if(!bl){
        bl = this.$check_action('/wandering_animals/table','add');
        console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
      }
      if(!bl){
        bl = this.$check_action('/wandering_animals/table','set');
        console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
      }
      if(!bl){
        bl = this.$check_action('/wandering_animals/view','add');
        console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
      }
      if(!bl){
        bl = this.$check_action('/wandering_animals/view','set');
        console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
      }
      if(!bl){
        bl = this.$check_action('/wandering_animals/view','get');
        console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
      }

      console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

      return bl;
    },

  },
  created() {
                        this.get_list_animal_species();
                                          },
}
</script>

<style scoped>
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

.form_button{
  padding-bottom: 15px;
  display: flex;
}
.form_button button{
  width: 40%;
}
.query_select{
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

.query_option{
  width: 100%;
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
.avatar-uploader .el-upload {
  border: 1px dashed #d9d9d9;
  border-radius: 6px;
  cursor: pointer;
  position: relative;
  overflow: hidden;
}

.avatar-uploader .el-upload:hover {
  border-color: #409eff;
}

.form_button {
  padding-bottom: 15px;
  display: flex;
}
.form_button button {
  width: 40%;
}
.query_select {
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
  outline: none;
}

.query_option {
  width: 100%;
}

.btn_add_img {
  color: #d3d3d3;
  text-align: center;
  border: 1px solid #eee;
  height: 5rem;
  width: 5rem;
  position: relative;
}
.btn_add_img text {
  font-size: 35px;
  position: absolute;
  left: 50%;
  top: 50%;
  transform: translate(-50%, -50%);
}
/*新样式*/
.uni-forms{
padding-top:1rem;
}
.uni-forms-item {
	padding: 6px 10px;
    background: #f8f6fc;
}
.uni-forms .is-input-border{
	border: 0;
}
.container{
	    -webkit-box-shadow: 0px 0px 0px #888888;
	    box-shadow: 0px 0px 0px #888888;
}
.form_button .primary_btn{
		background-color: #22B8B8;
		color: #FFFFFF;
	}
.file-url {
	font-size: 12px;
	color: #ccc;
}
	.diy_field, .file-url {
		position: relative;
	}
	.close_ {
		position: absolute;
		top: -18px;
		left: -7px;
		font-size: 22px;
		color: #22B8B8;
		font-weight: 600;
	}


</style>
