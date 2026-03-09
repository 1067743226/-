<template>
  <view>
    <view class="container diy_view">
      <view>
        <view>
          <view class="">
            <uni-forms :modelValue="form"  v-if="is_view()">

              <uni-forms-item v-if="$check_field('get','applying_for_users') || ($check_field('add','applying_for_users') || $check_field('set','applying_for_users'))" label="申请用户" name="applying_for_users">
                    <uni-data-select
                  id="form_applying_for_users"
                  v-model="form['applying_for_users']"
                  :localdata="list_user_applying_for_users"
                  :clear="!disabledObj['applying_for_users_isDisabled']"
                  :disabled="disabledObj['applying_for_users_isDisabled']"
                  v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','applying_for_users')) || (!form['adoption_application_id'] && $check_field('add','applying_for_users'))"
                ></uni-data-select>
                <uni-data-select
                  v-model="form['applying_for_users']"
                  :localdata="list_user_applying_for_users"
                  :clear="false"
                  :disabled="true"
                  v-else-if="$check_field('get','applying_for_users')" id="applying_for_users"
                ></uni-data-select>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','user_name') || ($check_field('add','user_name') || $check_field('set','user_name'))" label="用户姓名" name="user_name">
                            <uni-easyinput type="text" v-model="form['user_name']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','user_name')) || (!form['adoption_application_id'] && $check_field('add','user_name'))" :disabled="disabledObj['user_name_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','user_name')">
                  {{ form['user_name'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','user_gender') || ($check_field('add','user_gender') || $check_field('set','user_gender'))" label="用户性别" name="user_gender">
                            <uni-easyinput type="text" v-model="form['user_gender']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','user_gender')) || (!form['adoption_application_id'] && $check_field('add','user_gender'))" :disabled="disabledObj['user_gender_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','user_gender')">
                  {{ form['user_gender'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','mobile_phone_number') || ($check_field('add','mobile_phone_number') || $check_field('set','mobile_phone_number'))" label="手机号码" name="mobile_phone_number">
                            <uni-easyinput type="text" v-model="form['mobile_phone_number']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','mobile_phone_number')) || (!form['adoption_application_id'] && $check_field('add','mobile_phone_number'))" :disabled="disabledObj['mobile_phone_number_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','mobile_phone_number')">
                  {{ form['mobile_phone_number'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','animal_number') || ($check_field('add','animal_number') || $check_field('set','animal_number'))" label="动物编号" name="animal_number">
                            <uni-easyinput type="text" v-model="form['animal_number']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','animal_number')) || (!form['adoption_application_id'] && $check_field('add','animal_number'))" :disabled="disabledObj['animal_number_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','animal_number')">
                  {{ form['animal_number'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','animal_nickname') || ($check_field('add','animal_nickname') || $check_field('set','animal_nickname'))" label="动物昵称" name="animal_nickname">
                            <uni-easyinput type="text" v-model="form['animal_nickname']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','animal_nickname')) || (!form['adoption_application_id'] && $check_field('add','animal_nickname'))" :disabled="disabledObj['animal_nickname_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','animal_nickname')">
                  {{ form['animal_nickname'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','animal_species') || ($check_field('add','animal_species') || $check_field('set','animal_species'))" label="动物种类" name="animal_species">
                            <uni-easyinput type="text" v-model="form['animal_species']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','animal_species')) || (!form['adoption_application_id'] && $check_field('add','animal_species'))" :disabled="disabledObj['animal_species_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','animal_species')">
                  {{ form['animal_species'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','placement_location') || ($check_field('add','placement_location') || $check_field('set','placement_location'))" label="安置地点" name="placement_location">
                            <uni-easyinput type="text" v-model="form['placement_location']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','placement_location')) || (!form['adoption_application_id'] && $check_field('add','placement_location'))" :disabled="disabledObj['placement_location_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','placement_location')">
                  {{ form['placement_location'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','application_number') || ($check_field('add','application_number') || $check_field('set','application_number'))" label="申请单号" name="application_number">
                            <uni-easyinput type="text" v-model="form['application_number']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','application_number')) || (!form['adoption_application_id'] && $check_field('add','application_number'))"  :disabled="true" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','application_number')">
                  {{ form['application_number'] }}
                </text>
                          </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','application_time') || ($check_field('add','application_time') || $check_field('set','application_time'))" label="申请时间" name="application_time">
                    <uni-datetime-picker v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','application_time')) || (!form['adoption_application_id'] && $check_field('add','application_time'))" @change="changeLog($event,'application_time')" v-model="form['application_time']" type="datetime" :disabled="disabledObj['application_time_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','application_time')">
                  {{ form['application_time'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item v-if="$check_field('get','reason_for_adoption') || ($check_field('add','reason_for_adoption') || $check_field('set','reason_for_adoption'))" label="领养理由" name="reason_for_adoption">
                    <uni-easyinput type="textarea" v-model="form['reason_for_adoption']" v-if="user_group === '管理员' || (form['adoption_application_id'] && $check_field('set','reason_for_adoption')) || (!form['adoption_application_id'] && $check_field('add','reason_for_adoption'))" :disabled="disabledObj['reason_for_adoption_isDisabled']" />
                <!-- 仅查看 -->
                <text v-else-if="$check_field('get','reason_for_adoption')">
                  {{ form['reason_for_adoption'] }}
                </text>
                  </uni-forms-item>
              <uni-forms-item label="审核状态" name="examine_state">
                <uni-data-select
                    v-model="form['examine_state']"
                    :localdata="list_examine_state"
                    v-if="user_group === '管理员' || (form['examine_state'] && $check_examine()) || (!form['examine_state'] && $check_examine())"
                ></uni-data-select>
                <text v-else>{{form["examine_state"]}}</text>
              </uni-forms-item>
              <uni-forms-item label="审核回复" name="examine_reply">
                <uni-easyinput type="text" placeholder="请输入审核回复" v-model="form['examine_reply']"
                               v-if="user_group === '管理员' || (form['examine_reply'] && $check_examine()) || (!form['examine_reply'] && $check_examine())" />
                <!-- 仅查看 -->
                <text v-else>{{form["examine_reply"]}}</text>
              </uni-forms-item>


            </uni-forms>
            <view class="form_button" v-if="$check_action('/adoption_application/view','set') || ($check_action('/adoption_application/view','add') || $check_option('/adoption_application/table','examine'))">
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
      field: "adoption_application_id",
      url_add: "~/api/adoption_application/add?",
      url_set: "~/api/adoption_application/set?",
      url_get_obj: "~/api/adoption_application/get_obj?",
      url_upload: "~/api/adoption_application/upload?"
	  ,applying_for_users: null
	  ,user_name: null
	  ,user_gender: null
	  ,mobile_phone_number: null
	  ,animal_number: null
	  ,animal_nickname: null
	  ,animal_species: null
	  ,placement_location: null
	  ,application_number: null
	  ,application_time: null
	  ,reason_for_adoption: null
      ,query: {
        "adoption_application_id": 0,
      },

      form: {
            "applying_for_users": 0, // 申请用户
                    "user_name":  '', // 用户姓名
                    "user_gender":  '', // 用户性别
                    "mobile_phone_number":  '', // 手机号码
                    "animal_number":  '', // 动物编号
                    "animal_nickname":  '', // 动物昵称
                    "animal_species":  '', // 动物种类
                    "placement_location":  '', // 安置地点
                    "application_number": this.$get_stamp(), // 申请单号
                    "application_time": this.$toTime(new Date().getTime(), "yyyy-MM-dd hh:mm:ss"),
                    "reason_for_adoption":  '', // 领养理由
                        "examine_state": "未审核",
                    "examine_reply": "",
                        "adoption_application_id": 0, // ID
                
              },
          disabledObj:{
                        "applying_for_users_isDisabled": false,
                                "user_name_isDisabled": false,
                                "user_gender_isDisabled": false,
                                "mobile_phone_number_isDisabled": false,
                                "animal_number_isDisabled": false,
                                "animal_nickname_isDisabled": false,
                                "animal_species_isDisabled": false,
                                "placement_location_isDisabled": false,
                                "application_number_isDisabled": false,
                                "application_time_isDisabled": false,
                                "reason_for_adoption_isDisabled": false,
                                  },
                                // 用户列表
            list_user_applying_for_users: [],
                        // 用户组
            group_user_applying_for_users: "",
                                                                                                                                                                                                                                                    list_examine_state:[{value:"未审核",text:"未审核"},{value:"已通过",text:"已通过"},{value:"未通过",text:"未通过"}],
                  }
  },
  methods: {
    /**
     * 提交前验证事件
     * @param {Object} 请求参数
     * @return {String} 验证成功返回null, 失败返回错误提示
     */
    submit_check(param) {
                                                                                                                                                          if (!param.application_time){
        return "申请时间不能为空";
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
				url: getApp().globalData.host + '/api/adoption_application/upload', //仅为示例，非真实的接口地址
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
					if (type == 'applying_for_users') this['applying_for_users'] = this.form['applying_for_users'] = ""
					if (type == 'user_name') this['user_name'] = this.form['user_name'] = ""
					if (type == 'user_gender') this['user_gender'] = this.form['user_gender'] = ""
					if (type == 'mobile_phone_number') this['mobile_phone_number'] = this.form['mobile_phone_number'] = ""
					if (type == 'animal_number') this['animal_number'] = this.form['animal_number'] = ""
					if (type == 'animal_nickname') this['animal_nickname'] = this.form['animal_nickname'] = ""
					if (type == 'animal_species') this['animal_species'] = this.form['animal_species'] = ""
					if (type == 'placement_location') this['placement_location'] = this.form['placement_location'] = ""
					if (type == 'application_number') this['application_number'] = this.form['application_number'] = ""
					if (type == 'application_time') this['application_time'] = this.form['application_time'] = ""
					if (type == 'reason_for_adoption') this['reason_for_adoption'] = this.form['reason_for_adoption'] = ""
			}
	,submit_() {
					if (this['applying_for_users'] !== null) this.form['applying_for_users'] = this['applying_for_users']
					if (this['user_name'] !== null) this.form['user_name'] = this['user_name']
					if (this['user_gender'] !== null) this.form['user_gender'] = this['user_gender']
					if (this['mobile_phone_number'] !== null) this.form['mobile_phone_number'] = this['mobile_phone_number']
					if (this['animal_number'] !== null) this.form['animal_number'] = this['animal_number']
					if (this['animal_nickname'] !== null) this.form['animal_nickname'] = this['animal_nickname']
					if (this['animal_species'] !== null) this.form['animal_species'] = this['animal_species']
					if (this['placement_location'] !== null) this.form['placement_location'] = this['placement_location']
					if (this['application_number'] !== null) this.form['application_number'] = this['application_number']
					if (this['application_time'] !== null) this.form['application_time'] = this['application_time']
					if (this['reason_for_adoption'] !== null) this.form['reason_for_adoption'] = this['reason_for_adoption']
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
            url: _self.$fullUrl('/api/adoption_application/upload?'),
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
            url: _self.$fullUrl('/api/adoption_application/upload?'),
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
                                                                                  if (this.form["application_time"] && JSON.stringify(this.form["application_time"]).indexOf("-")===-1) {
        this.form["application_time"] = this.$toTime(parseInt(this.form["application_time"]), "yyyy-MM-dd hh:mm:ss")
      }
                      uni.db.del("form");
      return param;
    },
            /**
     * 获取注册用户用户列表
     */
    async get_list_user_applying_for_users() {
      // if(this.user_group !== "管理员" && this.form["applying_for_users"] === 0) {
      //     this.form["applying_for_users"] = this.user.user_id;
      // }
      var json = await this.$get("~/api/user/get_list?user_group=注册用户");
      if(json.result && json.result.list){
        json.result.list.map((o) => this.list_user_applying_for_users.push({value:o.user_id,text:o.nickname + '-' + o.username}));
      }
      else if(json.error){
        console.error(json.error);
      }
    },
            /**
     * 获取注册用户用户组
     */
    async get_group_user_applying_for_users() {
      this.form["applying_for_users"] = this.user.user_id;
      var json = await this.$get("~/api/user_group/get_obj?name=注册用户");
      if(json.result && json.result.obj){
        this.group_user_applying_for_users = json.result.obj;
        this.get_user_session_applying_for_users(this.form['applying_for_users'])
      }
      else if(json.error){
        console.error(json.error);
      }
    },
    get_user_session_applying_for_users(id){
      var _this = this;
      var user_id = {"user_id":id}
      var url = "~/api/"+_this.group_user_applying_for_users.source_table+"/get_obj?"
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
          _this.form["applying_for_users"] = id
          _this.disabledObj['applying_for_users' + '_isDisabled'] = true
          for (var i=0;i<arr.length;i++){
            if (arr[i]!=='examine_state' && arr[i]!=='examine_reply') {
              for (var j = 0; j < arrForm.length; j++) {
                if (arr[i] === arrForm[j]) {
                  if (arr[i] !== "applying_for_users") {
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
     * 获取对象之后
     * @param {Object} json
     * @param {Object} func
     */
    get_obj_after(json, func){
                                                                                                                      if (this.form["application_time"] && JSON.stringify(this.form["application_time"]).indexOf("-")===-1) {
        this.form["application_time"] = this.$toTime(parseInt(this.form["application_time"]), "yyyy-MM-dd hh:mm:ss")
      }
                            },

    is_view(){
      var bl = this.user_group == "管理员";

      if(!bl){
        bl = this.$check_action('/adoption_application/table','add');
        console.log(bl ? "你有表格添加权限视作有添加权限" : "你没有表格添加权限");
      }
      if(!bl){
        bl = this.$check_action('/adoption_application/table','set');
        console.log(bl ? "你有表格添加权限视作有修改权限" : "你没有表格修改权限");
      }
      if(!bl){
        bl = this.$check_action('/adoption_application/view','add');
        console.log(bl ? "你有视图添加权限视作有添加权限" : "你没有视图添加权限");
      }
      if(!bl){
        bl = this.$check_action('/adoption_application/view','set');
        console.log(bl ? "你有视图修改权限视作有修改权限" : "你没有视图修改权限");
      }
      if(!bl){
        bl = this.$check_action('/adoption_application/view','get');
        console.log(bl ? "你有视图查询权限视作有查询权限" : "你没有视图查询权限");
      }

      console.log(bl ? "具有当前页面的查看权，请注意这不代表你有字段的查看权" : "无权查看当前页，请注意即便有字段查询权限没有页面查询权限也不行");

      return bl;
    },

  },
  created() {
            this.get_list_user_applying_for_users();
            this.get_group_user_applying_for_users();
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
