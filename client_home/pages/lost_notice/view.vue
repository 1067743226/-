<template>
  <view>
    <view class="container diy_view">
      <view>
        <view>
          <view class="">
            <uni-forms :modelValue="form"  v-if="is_view()">

              <uni-forms-item v-if="$check_field('get','loss_reporting_number') || ($check_field('add','loss_reporting_number') || $check_field('set','loss_reporting_number'))" label="挂失编号" name="loss_reporting_number">
                            <uni-easyinput type="text" v-model="form['loss_reporting_number']" v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','loss_reporting_number')) || (!form['lost_notice_id'] && $check_field('add','loss_reporting_number'))"  :disabled="true" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','loss_reporting_number')">
                  {{ form['loss_reporting_number'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','pet_nickname') || ($check_field('add','pet_nickname') || $check_field('set','pet_nickname'))" label="宠物昵称" name="pet_nickname">
                            <uni-easyinput type="text" v-model="form['pet_nickname']" v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','pet_nickname')) || (!form['lost_notice_id'] && $check_field('add','pet_nickname'))" :disabled="disabledObj['pet_nickname_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','pet_nickname')">
                  {{ form['pet_nickname'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','pet_species') || ($check_field('add','pet_species') || $check_field('set','pet_species'))" label="宠物种类" name="pet_species">
                    <uni-data-select
                  v-model="form.pet_species"
                  :localdata="list_pet_species"
                  :clear="!disabledObj['pet_species_isDisabled']"
                  :disabled="disabledObj['pet_species_isDisabled']"
                  v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','pet_species')) || (!form['lost_notice_id'] && $check_field('add','pet_species'))"
                                  ></uni-data-select>
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','pet_species')">
                  {{ form['pet_species'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','pet_photos') || ($check_field('add','pet_photos') || $check_field('set','pet_photos'))" label="宠物照片" name="pet_photos">
                    <!-- 修改权限 -->
                <view class="diy_field diy_img" v-if="form['pet_photos'] && $check_field('set','pet_photos')">
                  <image v-if="disabledObj['pet_photos_isDisabled']" :src="$fullUrl(form['pet_photos'])" />
                  <image v-if="!disabledObj['pet_photos_isDisabled']" :src="$fullUrl(form['pet_photos'])" @click="change_img('pet_photos')" />
                </view>
                <!-- 添加权限 -->
                <view class="diy_field diy_img" v-else-if="!form['pet_photos'] && $check_field('add','pet_photos')">
                  <view v-if="disabledObj['pet_photos_isDisabled']" class="btn_add_img">
                    <text>+</text>
                  </view>
                  <view v-if="!disabledObj['pet_photos_isDisabled']" class="btn_add_img" @click="change_img('pet_photos')">
                    <text>+</text>
                  </view>
                </view>
                <!-- 查询权限 -->
                <view class="diy_field diy_img" v-else-if="$check_field('get','pet_photos')">
                  <image :src="$fullUrl(form['pet_photos'])" />
                </view>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','reported_loss_date') || ($check_field('add','reported_loss_date') || $check_field('set','reported_loss_date'))" label="挂失日期" name="reported_loss_date">
                    <uni-datetime-picker v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','reported_loss_date')) || (!form['lost_notice_id'] && $check_field('add','reported_loss_date'))" v-model="form['reported_loss_date']" type="date" :disabled="disabledObj['reported_loss_date_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','reported_loss_date')">
                  {{ form['reported_loss_date'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','lost_description') || ($check_field('add','lost_description') || $check_field('set','lost_description'))" label="丢失描述" name="lost_description">
                    <uni-easyinput type="textarea" v-model="form['lost_description']" v-if="user_group === '管理员' || (form['lost_notice_id'] && $check_field('set','lost_description')) || (!form['lost_notice_id'] && $check_field('add','lost_description'))" :disabled="disabledObj['lost_description_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','lost_description')">
                  {{ form['lost_description'] }}
                </text>
                  </uni-forms-item>


            </uni-forms>
            <view class="form_button" v-if="$check_action('/lost_notice/view','set') || ($check_action('/lost_notice/view','add') || $check_option('/lost_notice/table','examine'))">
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
      field: "lost_notice_id",
      url_add: "~/api/lost_notice/add?",
      url_set: "~/api/lost_notice/set?",
      url_get_obj: "~/api/lost_notice/get_obj?",
      url_upload: "~/api/lost_notice/upload?"
	  ,loss_reporting_number: null
	  ,pet_nickname: null
	  ,pet_species: null
	  ,pet_photos: null
	  ,reported_loss_date: null
	  ,lost_description: null
      ,query: {
        "lost_notice_id": 0,
      },

      form: {
            "loss_reporting_number": this.$get_stamp(), // 挂失编号
                    "pet_nickname":  '', // 宠物昵称
                    "pet_species":  '', // 宠物种类
                    "pet_photos":  '', // 宠物照片
                    "reported_loss_date": this.$toTime(new Date().getTime(), "yyyy-MM-dd"),
                    "lost_description":  '', // 丢失描述
                                    "lost_notice_id": 0, // ID
                
              },
          disabledObj:{
                        "loss_reporting_number_isDisabled": false,
                                "pet_nickname_isDisabled": false,
                                "pet_species_isDisabled": false,
                                "pet_photos_isDisabled": false,
                                "reported_loss_date_isDisabled": false,
                                "lost_description_isDisabled": false,
                                  },
                                                                          // 宠物种类选项列表
          list_pet_species: [],
                                                                                                      }
  },
  methods: {
    /**
     * 提交前验证事件
     * @param {Object} 请求参数
     * @return {String} 验证成功返回null, 失败返回错误提示
     */
    submit_check(param) {
                                                                          if (!param.reported_loss_date){
        return "挂失日期不能为空";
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
				url: getApp().globalData.host + '/api/lost_notice/upload', //仅为示例，非真实的接口地址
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
					if (type == 'loss_reporting_number') this['loss_reporting_number'] = this.form['loss_reporting_number'] = ""
					if (type == 'pet_nickname') this['pet_nickname'] = this.form['pet_nickname'] = ""
					if (type == 'pet_species') this['pet_species'] = this.form['pet_species'] = ""
					if (type == 'pet_photos') this['pet_photos'] = this.form['pet_photos'] = ""
					if (type == 'reported_loss_date') this['reported_loss_date'] = this.form['reported_loss_date'] = ""
					if (type == 'lost_description') this['lost_description'] = this.form['lost_description'] = ""
			}
	,submit_() {
					if (this['loss_reporting_number'] !== null) this.form['loss_reporting_number'] = this['loss_reporting_number']
					if (this['pet_nickname'] !== null) this.form['pet_nickname'] = this['pet_nickname']
					if (this['pet_species'] !== null) this.form['pet_species'] = this['pet_species']
					if (this['pet_photos'] !== null) this.form['pet_photos'] = this['pet_photos']
					if (this['reported_loss_date'] !== null) this.form['reported_loss_date'] = this['reported_loss_date']
					if (this['lost_description'] !== null) this.form['lost_description'] = this['lost_description']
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
            url: _self.$fullUrl('/api/lost_notice/upload?'),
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
            url: _self.$fullUrl('/api/lost_notice/upload?'),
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
                                              if (this.form["reported_loss_date"] && JSON.stringify(this.form["reported_loss_date"]).indexOf("-")===-1) {
        this.form["reported_loss_date"] = this.$toTime(parseInt(this.form["reported_loss_date"]), "yyyy-MM-dd")
      }
                  uni.db.del("form");
      return param;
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
                
            
            
            
    
    /**
     * 获取对象之后
     * @param {Object} json
     * @param {Object} func
     */
    get_obj_after(json, func){
                                                              if (this.form["reported_loss_date"] && JSON.stringify(this.form["reported_loss_date"]).indexOf("-")===-1) {
        this.form["reported_loss_date"] = this.$toTime(parseInt(this.form["reported_loss_date"]),"yyyy-MM-dd")
      }
                        },

    is_view(){
      var bl = this.user_group == "管理员";

      if(!bl){
        bl = this.$check_action('/lost_notice/table','add');
        console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
      }
      if(!bl){
        bl = this.$check_action('/lost_notice/table','set');
        console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
      }
      if(!bl){
        bl = this.$check_action('/lost_notice/view','add');
        console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
      }
      if(!bl){
        bl = this.$check_action('/lost_notice/view','set');
        console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
      }
      if(!bl){
        bl = this.$check_action('/lost_notice/view','get');
        console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
      }

      console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

      return bl;
    },

  },
  created() {
                        this.get_list_pet_species();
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
