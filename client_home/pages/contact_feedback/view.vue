<template>
  <view>
    <view class="container diy_view">
      <view>
        <view>
          <view class="">
            <uni-forms :modelValue="form"  v-if="is_view()">

              <uni-forms-item v-if="$check_field('get','registered_users') || ($check_field('add','registered_users') || $check_field('set','registered_users'))" label="注册用户" name="registered_users">
                    <uni-data-select
                  id="form_registered_users"
                  v-model="form['registered_users']"
                  :localdata="list_user_registered_users"
                  :clear="!disabledObj['registered_users_isDisabled']"
                  :disabled="disabledObj['registered_users_isDisabled']"
                  v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','registered_users')) || (!form['contact_feedback_id'] && $check_field('add','registered_users'))"
                ></uni-data-select>
                <uni-data-select
                  v-model="form['registered_users']"
                  :localdata="list_user_registered_users"
                  :clear="false"
                  :disabled="true"
                  v-else-if="$check_field('get','registered_users')" id="registered_users"
                ></uni-data-select>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','user_name') || ($check_field('add','user_name') || $check_field('set','user_name'))" label="用户姓名" name="user_name">
                            <uni-easyinput type="text" v-model="form['user_name']" v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','user_name')) || (!form['contact_feedback_id'] && $check_field('add','user_name'))" :disabled="disabledObj['user_name_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','user_name')">
                  {{ form['user_name'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','mobile_phone_number') || ($check_field('add','mobile_phone_number') || $check_field('set','mobile_phone_number'))" label="手机号码" name="mobile_phone_number">
                            <uni-easyinput type="text" v-model="form['mobile_phone_number']" v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','mobile_phone_number')) || (!form['contact_feedback_id'] && $check_field('add','mobile_phone_number'))" :disabled="disabledObj['mobile_phone_number_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','mobile_phone_number')">
                  {{ form['mobile_phone_number'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','feedback_time') || ($check_field('add','feedback_time') || $check_field('set','feedback_time'))" label="反馈时间" name="feedback_time">
                    <uni-datetime-picker v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','feedback_time')) || (!form['contact_feedback_id'] && $check_field('add','feedback_time'))" @change="changeLog($event,'feedback_time')" v-model="form['feedback_time']" type="datetime" :disabled="disabledObj['feedback_time_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','feedback_time')">
                  {{ form['feedback_time'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','feedback_type') || ($check_field('add','feedback_type') || $check_field('set','feedback_type'))" label="反馈类型" name="feedback_type">
                    <uni-data-select
                  v-model="form.feedback_type"
                  :localdata="list_feedback_type"
                  :clear="!disabledObj['feedback_type_isDisabled']"
                  :disabled="disabledObj['feedback_type_isDisabled']"
                  v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','feedback_type')) || (!form['contact_feedback_id'] && $check_field('add','feedback_type'))"
                ></uni-data-select>
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','feedback_type')">
                  {{ form['feedback_type'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','upload_images') || ($check_field('add','upload_images') || $check_field('set','upload_images'))" label="上传图片" name="upload_images">
                    <!-- 修改权限 -->
                <view class="diy_field diy_img" v-if="form['upload_images'] && $check_field('set','upload_images')">
                  <image v-if="disabledObj['upload_images_isDisabled']" :src="$fullUrl(form['upload_images'])" />
                  <image v-if="!disabledObj['upload_images_isDisabled']" :src="$fullUrl(form['upload_images'])" @click="change_img('upload_images')" />
                </view>
                <!-- 添加权限 -->
                <view class="diy_field diy_img" v-else-if="!form['upload_images'] && $check_field('add','upload_images')">
                  <view v-if="disabledObj['upload_images_isDisabled']" class="btn_add_img">
                    <text>+</text>
                  </view>
                  <view v-if="!disabledObj['upload_images_isDisabled']" class="btn_add_img" @click="change_img('upload_images')">
                    <text>+</text>
                  </view>
                </view>
                <!-- 查询权限 -->
                <view class="diy_field diy_img" v-else-if="$check_field('get','upload_images')">
                  <image :src="$fullUrl(form['upload_images'])" />
                </view>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','feedback_content') || ($check_field('add','feedback_content') || $check_field('set','feedback_content'))" label="反馈内容" name="feedback_content">
                    <uni-easyinput type="textarea" v-model="form['feedback_content']" v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','feedback_content')) || (!form['contact_feedback_id'] && $check_field('add','feedback_content'))" :disabled="disabledObj['feedback_content_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','feedback_content')">
                  {{ form['feedback_content'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','reply_content') || ($check_field('add','reply_content') || $check_field('set','reply_content'))" label="回复内容" name="reply_content">
                    <uni-easyinput type="textarea" v-model="form['reply_content']" v-if="user_group === '管理员' || (form['contact_feedback_id'] && $check_field('set','reply_content')) || (!form['contact_feedback_id'] && $check_field('add','reply_content'))" :disabled="disabledObj['reply_content_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','reply_content')">
                  {{ form['reply_content'] }}
                </text>
                  </uni-forms-item>


            </uni-forms>
            <view class="form_button" v-if="$check_action('/contact_feedback/view','set') || ($check_action('/contact_feedback/view','add') || $check_option('/contact_feedback/table','examine'))">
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
      field: "contact_feedback_id",
      url_add: "~/api/contact_feedback/add?",
      url_set: "~/api/contact_feedback/set?",
      url_get_obj: "~/api/contact_feedback/get_obj?",
      url_upload: "~/api/contact_feedback/upload?"
	  ,registered_users: null
	  ,user_name: null
	  ,mobile_phone_number: null
	  ,feedback_time: null
	  ,feedback_type: null
	  ,upload_images: null
	  ,feedback_content: null
	  ,reply_content: null
      ,query: {
        "contact_feedback_id": 0,
      },

      form: {
            "registered_users": 0, // 注册用户
                    "user_name":  '', // 用户姓名
                    "mobile_phone_number":  '', // 手机号码
                    "feedback_time": this.$toTime(new Date().getTime(), "yyyy-MM-dd hh:mm:ss"),
                    "feedback_type":  '', // 反馈类型
                    "upload_images":  '', // 上传图片
                    "feedback_content":  '', // 反馈内容
                    "reply_content":  '', // 回复内容
                                    "contact_feedback_id": 0, // ID
                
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
                        // 用户组
            group_user_registered_users: "",
                                                                                                                  // 反馈类型选项列表
          list_feedback_type: [],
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
				url: getApp().globalData.host + '/api/contact_feedback/upload', //仅为示例，非真实的接口地址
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
					if (type == 'registered_users') this['registered_users'] = this.form['registered_users'] = ""
					if (type == 'user_name') this['user_name'] = this.form['user_name'] = ""
					if (type == 'mobile_phone_number') this['mobile_phone_number'] = this.form['mobile_phone_number'] = ""
					if (type == 'feedback_time') this['feedback_time'] = this.form['feedback_time'] = ""
					if (type == 'feedback_type') this['feedback_type'] = this.form['feedback_type'] = ""
					if (type == 'upload_images') this['upload_images'] = this.form['upload_images'] = ""
					if (type == 'feedback_content') this['feedback_content'] = this.form['feedback_content'] = ""
					if (type == 'reply_content') this['reply_content'] = this.form['reply_content'] = ""
			}
	,submit_() {
					if (this['registered_users'] !== null) this.form['registered_users'] = this['registered_users']
					if (this['user_name'] !== null) this.form['user_name'] = this['user_name']
					if (this['mobile_phone_number'] !== null) this.form['mobile_phone_number'] = this['mobile_phone_number']
					if (this['feedback_time'] !== null) this.form['feedback_time'] = this['feedback_time']
					if (this['feedback_type'] !== null) this.form['feedback_type'] = this['feedback_type']
					if (this['upload_images'] !== null) this.form['upload_images'] = this['upload_images']
					if (this['feedback_content'] !== null) this.form['feedback_content'] = this['feedback_content']
					if (this['reply_content'] !== null) this.form['reply_content'] = this['reply_content']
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
            url: _self.$fullUrl('/api/contact_feedback/upload?'),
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
            url: _self.$fullUrl('/api/contact_feedback/upload?'),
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
                                  if (this.form["feedback_time"] && JSON.stringify(this.form["feedback_time"]).indexOf("-")===-1) {
        this.form["feedback_time"] = this.$toTime(parseInt(this.form["feedback_time"]), "yyyy-MM-dd hh:mm:ss")
      }
                                              uni.db.del("form");
      return param;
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
            /**
     * 获取注册用户用户组
     */
    async get_group_user_registered_users() {
      this.form["registered_users"] = this.user.user_id;
      var json = await this.$get("~/api/user_group/get_obj?name=注册用户");
      if(json.result && json.result.obj){
        this.group_user_registered_users = json.result.obj;
        this.get_user_session_registered_users(this.form['registered_users'])
      }
      else if(json.error){
        console.error(json.error);
      }
    },
    get_user_session_registered_users(id){
      var _this = this;
      var user_id = {"user_id":id}
      var url = "~/api/"+_this.group_user_registered_users.source_table+"/get_obj?"
      this.$get(url, user_id, function(res) {
        if (res.result && res.result.obj) {
          var arr = []
          for (let key in res.result.obj) {
            arr.push(key)
          }
          var arrForm = []
          for (let key in _this.form) {
            arrForm.push(key)
          }
          _this.form["registered_users"] = id
          _this.disabledObj['registered_users' + '_isDisabled'] = true
          for (var i=0;i<arr.length;i++){
            if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
              for (var j = 0; j < arrForm.length; j++) {
                if (arr[i] === arrForm[j]) {
                  if (arr[i] !== "registered_users") {
                    _this.form[arrForm[j]] = res.result.obj[arr[i]]
                    _this.disabledObj[arrForm[j] + '_isDisabled'] = true
                    break;
                  } else {
                    _this.disabledObj[arrForm[j] + '_isDisabled'] = true
                  }
                }
              }
            }
          }
        }
      });
    },
            
            
            
            
            /**
     * 获取反馈类型列表
     */
    async get_list_feedback_type() {
                  ['宠物挂失','流浪动物','其他'].map((o) => this.list_feedback_type.push({value:o,text:o}));
                    },
                
            
            
            
    
    /**
     * 获取对象之后
     * @param {Object} json
     * @param {Object} func
     */
    get_obj_after(json, func){
                                              if (this.form["feedback_time"] && JSON.stringify(this.form["feedback_time"]).indexOf("-")===-1) {
        this.form["feedback_time"] = this.$toTime(parseInt(this.form["feedback_time"]), "yyyy-MM-dd hh:mm:ss")
      }
                                                                },

    is_view(){
      var bl = this.user_group == "管理员";

      if(!bl){
        bl = this.$check_action('/contact_feedback/table','add');
        console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
      }
      if(!bl){
        bl = this.$check_action('/contact_feedback/table','set');
        console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
      }
      if(!bl){
        bl = this.$check_action('/contact_feedback/view','add');
        console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
      }
      if(!bl){
        bl = this.$check_action('/contact_feedback/view','set');
        console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
      }
      if(!bl){
        bl = this.$check_action('/contact_feedback/view','get');
        console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
      }

      console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

      return bl;
    },

  },
  created() {
            this.get_list_user_registered_users();
            this.get_group_user_registered_users();
                                            this.get_list_feedback_type();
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
