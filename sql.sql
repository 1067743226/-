DROP TABLE IF EXISTS `slides`;
CREATE TABLE `slides` (
  `slides_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '轮播图ID：',
  `title` varchar(64) DEFAULT NULL COMMENT '标题：',
  `content` varchar(255) DEFAULT NULL COMMENT '内容：',
  `url` varchar(255) DEFAULT NULL COMMENT '链接：',
  `img` varchar(255) DEFAULT NULL COMMENT '轮播图：',
  `hits` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '点击量：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`slides_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='轮播图';
DROP TABLE IF EXISTS `auth`;
CREATE TABLE `auth` (
  `auth_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '授权ID：',
  `user_group` varchar(64) DEFAULT NULL COMMENT '用户组：',
  `mod_name` varchar(64) DEFAULT NULL COMMENT '模块名：',
  `table_name` varchar(64) DEFAULT NULL COMMENT '表名：',
  `page_title` varchar(255) DEFAULT NULL COMMENT '页面标题：',
  `path` varchar(255) DEFAULT NULL COMMENT '路由路径：',
  `position` varchar(32) DEFAULT NULL COMMENT '位置：',
  `mode` varchar(32) NOT NULL DEFAULT '_blank' COMMENT '跳转方式：',
  `add` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可增加：',
  `del` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可删除：',
  `set` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可修改：',
  `get` tinyint(1) unsigned NOT NULL DEFAULT '1' COMMENT '是否可查看：',
  `field_add` text COMMENT '添加字段：',
  `field_set` text COMMENT '修改字段：',
  `field_get` text COMMENT '查询字段：',
  `table_nav_name` varchar(500) DEFAULT NULL COMMENT '跨表导航名称：',
  `table_nav` varchar(500) DEFAULT NULL COMMENT '跨表导航：',
  `option` text COMMENT '配置：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`auth_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='用户权限管理';
DROP TABLE IF EXISTS `upload`;
CREATE TABLE `upload` (
  `upload_id` int(11) NOT NULL AUTO_INCREMENT COMMENT '上传ID',
  `name` varchar(64) DEFAULT NULL COMMENT '文件名',
  `path` varchar(255) DEFAULT NULL COMMENT '访问路径',
  `file` varchar(255) DEFAULT NULL COMMENT '文件路径',
  `display` varchar(255) DEFAULT NULL COMMENT '显示顺序',
  `father_id` int(11) DEFAULT '0' COMMENT '父级ID',
  `dir` varchar(255) DEFAULT NULL COMMENT '文件夹',
  `type` varchar(32) DEFAULT NULL COMMENT '文件类型',
  PRIMARY KEY (`upload_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='文件上传';
insert into `upload` values ('1','movie.mp4','/upload/movie.mp4','',null,'0',null,'video');
DROP TABLE IF EXISTS `notice`;
CREATE TABLE `notice` (
  `notice_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '公告id：',
  `title` varchar(125) NOT NULL DEFAULT '' COMMENT '标题：',
  `content` longtext COMMENT '正文：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`notice_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='公告';
insert into `notice` values ('1','网站公告','<p>公告，是指政府、团体对重大事件当众正式公布或者公开宣告，宣布。国务院2012年4月16日发布、2012年7月1日起施行的《党政机关公文处理工作条例》，对公告的使用表述为：“适用于向国内外宣布重要事项或者法定事项”。其中包含两方面的内容：一是向国内外宣布重要事项，公布依据政策、法令采取的重大行动等；二是向国内外宣布法定事项，公布依据法律规定告知国内外的有关重要规定和重大行动等。</p>','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0');
insert into `notice` values ('2','关于我们','<p>       一个网站要取得成功，要有先进的理念、先进的思想，更为重要的是抢占先机，及时行动。网络世界可谓一日千里、 日新月异，一个网站只有把握先机，抓住机遇，才</p><p>可能有更多的机会获得成功，可能处于网络行业发展的致高点，可能创建出成功的网站，才能能获得成功。要知道一种网站新模式在网络上只有保持几天的优势,因为人们很容易“COPY" 和模仿，因此，唯有不</p><p>断创新，不失时机地推出新的服务、新的模式、新的思想，网站才可能长久立于不败之地。</p>','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0');
insert into `notice` values ('3','联系方式','<h3>网站内容及品牌合作</h3><p>Email：xxxx@qq.com</p><h3>商务合作</h3><p>电话：010-xxxxxxx</p><p>Email：xxxx@qq.com</p><h3><br></h3><h3><br></h3><p><br></p>','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0');
insert into `notice` values ('4','网站介绍','<p>此处可上传文字、图片、视频、超链接、表格等内容区</p>','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0');
DROP TABLE IF EXISTS `user_group`;
CREATE TABLE `user_group` (
  `group_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户组ID：[0,8388607]',
  `display` smallint(4) unsigned NOT NULL DEFAULT '100' COMMENT '显示顺序：[0,1000]',
  `name` varchar(16) NOT NULL DEFAULT '' COMMENT '名称：[0,16]',
  `description` varchar(255) DEFAULT NULL COMMENT '描述：[0,255]描述该用户组的特点或权限范围',
  `source_table` varchar(255) DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID：',
  `register` smallint(1) unsigned DEFAULT '0' COMMENT '注册位置:',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`group_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='用户组：用于用户前端身份和鉴权';
DROP TABLE IF EXISTS `article_type`;
CREATE TABLE `article_type` (
  `type_id` smallint(5) unsigned NOT NULL AUTO_INCREMENT COMMENT '分类ID：[0,10000]',
  `display` smallint(4) unsigned NOT NULL DEFAULT '100' COMMENT '显示顺序：[0,1000]决定分类显示的先后顺序',
  `name` varchar(16) NOT NULL DEFAULT '' COMMENT '分类名称：[2,16]',
  `father_id` smallint(5) unsigned NOT NULL DEFAULT '0' COMMENT '上级分类ID：[0,32767]',
  `description` varchar(255) DEFAULT NULL COMMENT '描述：[0,255]描述该分类的作用',
  `icon` text COMMENT '分类图标：',
  `url` varchar(255) DEFAULT NULL COMMENT '外链地址：[0,255]如果该分类是跳转到其他网站的情况下，就在该URL上设置',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`type_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='文章分类';
DROP TABLE IF EXISTS `article`;
CREATE TABLE `article` (
  `article_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '文章id：[0,8388607]',
  `title` varchar(125) NOT NULL DEFAULT '' COMMENT '标题：[0,125]用于文章和html的title标签中',
  `type` varchar(64) NOT NULL DEFAULT '0' COMMENT '文章分类：[0,1000]用来搜索指定类型的文章',
  `hits` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '点击数：[0,1000000000]访问这篇文章的人次',
  `praise_len` int(11) NOT NULL DEFAULT '0' COMMENT '点赞数',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source` varchar(255) DEFAULT NULL COMMENT '来源：[0,255]文章的出处',
  `url` varchar(255) DEFAULT NULL COMMENT '来源地址：[0,255]用于跳转到发布该文章的网站',
  `tag` varchar(255) DEFAULT NULL COMMENT '标签：[0,255]用于标注文章所属相关内容，多个标签用空格隔开',
  `content` longtext COMMENT '正文：文章的主体内容',
  `img` varchar(255) DEFAULT NULL COMMENT '封面图',
  `description` text COMMENT '文章描述',
  PRIMARY KEY (`article_id`,`title`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='文章：用于内容管理系统的文章';
DROP TABLE IF EXISTS `praise`;
CREATE TABLE `praise` (
  `praise_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '点赞ID：',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '点赞人：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source_table` varchar(255) DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID：',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '点赞状态:1为点赞，0已取消',
  PRIMARY KEY (`praise_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='点赞';
DROP TABLE IF EXISTS `access_token`;
CREATE TABLE `access_token` (
  `token_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '临时访问牌ID',
  `token` varchar(64) DEFAULT NULL COMMENT '临时访问牌',
  `info` text,
  `maxage` int(2) NOT NULL DEFAULT '2' COMMENT '最大寿命：默认2小时',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '用户编号:',
  PRIMARY KEY (`token_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='登陆访问时长';
insert into `access_token` values ('57','5accf85cb6a7f06f0aa2968deadaec1b',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('58','46ff1d4d07714f046ba07b34bffe0af9',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('59','ed9d6cba9826fda1beafcd9326be7a86',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('60','c99763c1833ea0785d9e2b81da3fd28f',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('61','33fbfaccd6d1cb9143e4129bd919d4b0',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('62','493e13da5f293ba67a56a0fe3e1fa6cf',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('63','c4b48e9e2160db09c703041a8fee0a1f',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('64','d13cdaefd3823c360c959a02a262f71d',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('65','6c6ff426fd77ea5a2025ce5ed2e42c8a',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('66','80930065a61ffcdd5cbb75f60932973c',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('67','94114763cf2e3b020495d8a27096d4ef',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('68','761052c551c97c9317bc3aa475c85b84',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('69','7c44ef14131a0ba7c16aa16cef104065',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('70','96380f3d9542c80d04bdade1cf7635a5',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('71','bfdc7acfcbf5763fda81945b60961222',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('72','170a598e51ae8ae2badde20a42fe171d',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('73','c82c357488c75926a92d8a9608d4b367',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('74','4d35290c023f407a820f37dbbb1ceb09',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('75','8d19162776682b695c0f62f3c7a92fec',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('76','a7ea2cdc9a2be179e19200e593ad5a69',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('77','c79a554f9832adc01f19682c5d576bc4',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('78','1c7d95001fa09951a679841c8100ad1f',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('79','776da1bcdd01ddb3cbf0a37fa13fc5b0',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('80','d336e88e57c329d0166931292c1fac41',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('81','37a40f526a6c82fc6110b512802d35bf',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('82','691ad331771f4109206d58aeee572371',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('83','9942e458886219960d3344b4a6a6fbec',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('84','e9939a8b7ccf9f548f0bbb5664981f96',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('85','f5b27912060d1909bef61fab9d96faae',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('86','7c5888682f1d449eb1b62f0054a79fbf',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('87','00dfdc6ac21c4a9da80fd71c990764d1',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('88','3cce592bc72840ab932ce96d85a194da',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('89','43fdaa989a644ad683ef4b4d488e8629',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('90','d6a3cecadacff0dbd6b43b25372cc2a2',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('91','5570bc5b07b3589f4ef8553bd46eb0d1',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('92','5570bc5b07b3589f4ef8553bd46eb0d1',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('93','26c553bd2ee2ab6605d18dfd310d85f9',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('94','3fd52f81236ed2c37ff91a6696d4e47a',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('95','893332e9ee67d60d8312b3700c58a359',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('96','b7844068ade535b2e517df4a40948703',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('97','179b37a5e1893c3af6b946bd5a1c8625',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('98','3a47b8a040a83ebbc9194cb255dc668c',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('99','afa60196afb77dcc2b520ed13a817560',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('100','7fc6d9b324f8c0a3a1784d04ef132692',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
insert into `access_token` values ('101','84e31b291f2bde6b7ceb27af5fe8eee3',null,'2','2024-05-31 18:21:49.0','2024-05-31 18:21:49.0','1');
DROP TABLE IF EXISTS `hits`;
CREATE TABLE `hits` (
  `hits_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '点赞ID：',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '点赞人：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source_table` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) CHARACTER SET utf8 DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID：',
  PRIMARY KEY (`hits_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=latin1 ROW_FORMAT=DYNAMIC COMMENT='用户点击';
DROP TABLE IF EXISTS `comment`;
CREATE TABLE `comment` (
  `comment_id` int(11) unsigned NOT NULL AUTO_INCREMENT COMMENT '评论ID：',
  `user_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '评论人ID：',
  `reply_to_id` int(11) unsigned NOT NULL DEFAULT '0' COMMENT '回复评论ID：空为0',
  `content` longtext COMMENT '内容：',
  `nickname` varchar(255) DEFAULT NULL COMMENT '昵称：',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像地址：[0,255]',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  `source_table` varchar(255) DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID：',
  PRIMARY KEY (`comment_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='评论';
DROP TABLE IF EXISTS `collect`;
CREATE TABLE `collect` (
  `collect_id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT '收藏ID：',
  `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '收藏人ID：',
  `source_table` varchar(255) DEFAULT NULL COMMENT '来源表：',
  `source_field` varchar(255) DEFAULT NULL COMMENT '来源字段：',
  `source_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '来源ID：',
  `title` varchar(255) DEFAULT NULL COMMENT '标题：',
  `img` varchar(255) DEFAULT NULL COMMENT '封面：',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间：',
  PRIMARY KEY (`collect_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='收藏';
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` mediumint(8) unsigned NOT NULL AUTO_INCREMENT COMMENT '用户ID：[0,8388607]用户获取其他与用户相关的数据',
  `state` smallint(1) unsigned NOT NULL DEFAULT '1' COMMENT '账户状态：[0,10](1可用|2异常|3已冻结|4已注销)',
  `user_group` varchar(32) DEFAULT NULL COMMENT '所在用户组：[0,32767]决定用户身份和权限',
  `login_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '上次登录时间：',
  `phone` varchar(11) DEFAULT NULL COMMENT '手机号码：[0,11]用户的手机号码，用于找回密码时或登录时',
  `phone_state` smallint(1) unsigned NOT NULL DEFAULT '0' COMMENT '手机认证：[0,1](0未认证|1审核中|2已认证)',
  `username` varchar(16) NOT NULL DEFAULT '' COMMENT '用户名：[0,16]用户登录时所用的账户名称',
  `nickname` varchar(16) DEFAULT '' COMMENT '昵称：[0,16]',
  `password` varchar(64) NOT NULL DEFAULT '' COMMENT '密码：[0,32]用户登录所需的密码，由6-16位数字或英文组成',
  `email` varchar(64) DEFAULT '' COMMENT '邮箱：[0,64]用户的邮箱，用于找回密码时或登录时',
  `email_state` smallint(1) unsigned NOT NULL DEFAULT '0' COMMENT '邮箱认证：[0,1](0未认证|1审核中|2已认证)',
  `avatar` varchar(255) DEFAULT NULL COMMENT '头像地址：[0,255]',
  `open_id` varchar(255) DEFAULT NULL COMMENT '针对获取用户信息字段',
  `create_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间：',
  `vip_level` varchar(255) DEFAULT NULL COMMENT '会员等级',
  `vip_discount` double(10,2) DEFAULT '0.00' COMMENT '会员折扣',
  PRIMARY KEY (`user_id`) USING BTREE
) ENGINE=MyISAM DEFAULT CHARSET=utf8 ROW_FORMAT=DYNAMIC COMMENT='用户账户：用于保存用户登录信息';
insert into `user` values ('1','1','管理员','2024-05-06 20:39:42.0',null,'0','admin','admin','bfd59291e825b5f2bbf1eb76569f8fe7','','0','/api/upload/admin_avatar.jpg',null,'2024-05-31 17:35:13.0',null,'0.0');
DROP TABLE IF EXISTS `registered_users`;
CREATE TABLE `registered_users`(registered_users_id int(11) NOT NULL AUTO_INCREMENT COMMENT '注册用户ID',
`user_name` varchar(64) comment '用户姓名',
`user_gender` varchar(64) comment '用户性别',
`pet_nickname` varchar(64) comment '宠物昵称',
`pet_species` varchar(64) comment '宠物种类',
`mobile_phone_number` varchar(16) comment '手机号码',
`examine_state` varchar(16) DEFAULT '已通过' NOT NULL comment '审核状态',
`user_id` int(11) DEFAULT '0' NOT NULL comment '用户ID',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (registered_users_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '注册用户';

DROP TABLE IF EXISTS `pet_species`;
CREATE TABLE `pet_species`(pet_species_id int(11) NOT NULL AUTO_INCREMENT COMMENT '宠物种类ID',
`category_name` varchar(64) comment '种类名称',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (pet_species_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '宠物种类';
insert into `pet_species` values (1,'种类名称1','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (2,'种类名称2','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (3,'种类名称3','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (4,'种类名称4','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (5,'种类名称5','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (6,'种类名称6','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (7,'种类名称7','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (8,'种类名称8','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (9,'种类名称9','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (10,'种类名称10','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (11,'种类名称11','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `pet_species` values (12,'种类名称12','2024-05-19 14:30:33','2024-05-19 14:30:33');

DROP TABLE IF EXISTS `contact_feedback`;
CREATE TABLE `contact_feedback`(contact_feedback_id int(11) NOT NULL AUTO_INCREMENT COMMENT '联系反馈ID',
`registered_users` int(11) DEFAULT 0 comment '注册用户',
`user_name` varchar(64) comment '用户姓名',
`mobile_phone_number` varchar(64) comment '手机号码',
`feedback_time` datetime comment '反馈时间',
`feedback_type` varchar(64) comment '反馈类型',
`upload_images` varchar(255) comment '上传图片',
`feedback_content` text comment '反馈内容',
`reply_content` text comment '回复内容',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (contact_feedback_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '联系反馈';
insert into `contact_feedback` values (1,0,'用户姓名1','手机号码1','2024-05-19 14:30:33','反馈类型1','','反馈内容1','回复内容1','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (2,0,'用户姓名2','手机号码2','2024-05-19 14:30:33','反馈类型2','','反馈内容2','回复内容2','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (3,0,'用户姓名3','手机号码3','2024-05-19 14:30:33','反馈类型3','','反馈内容3','回复内容3','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (4,0,'用户姓名4','手机号码4','2024-05-19 14:30:33','反馈类型4','','反馈内容4','回复内容4','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (5,0,'用户姓名5','手机号码5','2024-05-19 14:30:33','反馈类型5','','反馈内容5','回复内容5','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (6,0,'用户姓名6','手机号码6','2024-05-19 14:30:33','反馈类型6','','反馈内容6','回复内容6','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (7,0,'用户姓名7','手机号码7','2024-05-19 14:30:33','反馈类型7','','反馈内容7','回复内容7','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (8,0,'用户姓名8','手机号码8','2024-05-19 14:30:33','反馈类型8','','反馈内容8','回复内容8','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (9,0,'用户姓名9','手机号码9','2024-05-19 14:30:33','反馈类型9','','反馈内容9','回复内容9','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (10,0,'用户姓名10','手机号码10','2024-05-19 14:30:33','反馈类型10','','反馈内容10','回复内容10','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (11,0,'用户姓名11','手机号码11','2024-05-19 14:30:33','反馈类型11','','反馈内容11','回复内容11','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `contact_feedback` values (12,0,'用户姓名12','手机号码12','2024-05-19 14:30:33','反馈类型12','','反馈内容12','回复内容12','2024-05-19 14:30:33','2024-05-19 14:30:33');

DROP TABLE IF EXISTS `lost_notice`;
CREATE TABLE `lost_notice`(lost_notice_id int(11) NOT NULL AUTO_INCREMENT COMMENT '丢失启事ID',
`loss_reporting_number` varchar(64) comment '挂失编号',
`pet_nickname` varchar(64) comment '宠物昵称',
`pet_species` varchar(64) comment '宠物种类',
`pet_photos` varchar(255) comment '宠物照片',
`reported_loss_date` date comment '挂失日期',
`lost_description` longtext comment '丢失描述',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (lost_notice_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '丢失启事';
insert into `lost_notice` values (1,'挂失编号1','宠物昵称1','宠物种类1','/api/upload/1735663446357180417.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区1','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (2,'挂失编号2','宠物昵称2','宠物种类2','/api/upload/1735663371618877440.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区2','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (3,'挂失编号3','宠物昵称3','宠物种类3','/api/upload/1574660637777199104.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区3','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (4,'挂失编号4','宠物昵称4','宠物种类4','/api/upload/1574660509175644161.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区4','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (5,'挂失编号5','宠物昵称5','宠物种类5','/api/upload/1574660449201291265.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区5','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (6,'挂失编号6','宠物昵称6','宠物种类6','/api/upload/1599234925440008193.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区6','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (7,'挂失编号7','宠物昵称7','宠物种类7','/api/upload/1574660580185210881.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区7','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (8,'挂失编号8','宠物昵称8','宠物种类8','/api/upload/1574660801279557633.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区8','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (9,'挂失编号9','宠物昵称9','宠物种类9','/api/upload/1574660888659492865.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区9','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (10,'挂失编号10','宠物昵称10','宠物种类10','/api/upload/1574660706718973953.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区10','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (11,'挂失编号11','宠物昵称11','宠物种类11','/api/upload/1735663260583067648.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区11','2024-05-19 14:30:33','2024-05-19 14:30:33');
insert into `lost_notice` values (12,'挂失编号12','宠物昵称12','宠物种类12','/api/upload/1574660347736883200.jpg','2024-05-19','此处可上传文字、图片、视频、超链接、表格等内容区12','2024-05-19 14:30:33','2024-05-19 14:30:33');

DROP TABLE IF EXISTS `wandering_animals`;
CREATE TABLE `wandering_animals`(wandering_animals_id int(11) NOT NULL AUTO_INCREMENT COMMENT '流浪动物ID',
`animal_number` varchar(64) comment '动物编号',
`animal_nickname` varchar(64) comment '动物昵称',
`animal_species` varchar(64) comment '动物种类',
`animal_photos` varchar(255) comment '动物照片',
`discovery_date` date comment '发现日期',
`placement_location` varchar(64) comment '安置地点',
`animal_details` longtext comment '动物详情',
`praise_len` int(11) DEFAULT 0 NOT NULL comment '点赞数',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (wandering_animals_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '流浪动物';
insert into `wandering_animals` values (1,'动物编号1','动物昵称1','动物种类1','/api/upload/1595320527168208897.jpg','2024-05-19','安置地点1','此处可上传文字、图片、视频、超链接、表格等内容区1',232,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (2,'动物编号2','动物昵称2','动物种类2','/api/upload/1735662234052329472.jpg','2024-05-19','安置地点2','此处可上传文字、图片、视频、超链接、表格等内容区2',767,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (3,'动物编号3','动物昵称3','动物种类3','/api/upload/1595320481802616833.jpg','2024-05-19','安置地点3','此处可上传文字、图片、视频、超链接、表格等内容区3',600,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (4,'动物编号4','动物昵称4','动物种类4','/api/upload/1595320415981404160.jpg','2024-05-19','安置地点4','此处可上传文字、图片、视频、超链接、表格等内容区4',687,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (5,'动物编号5','动物昵称5','动物种类5','/api/upload/1735661828131782657.jpg','2024-05-19','安置地点5','此处可上传文字、图片、视频、超链接、表格等内容区5',145,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (6,'动物编号6','动物昵称6','动物种类6','/api/upload/1595320226969288704.jpg','2024-05-19','安置地点6','此处可上传文字、图片、视频、超链接、表格等内容区6',722,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (7,'动物编号7','动物昵称7','动物种类7','/api/upload/1735661682778177537.jpg','2024-05-19','安置地点7','此处可上传文字、图片、视频、超链接、表格等内容区7',218,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (8,'动物编号8','动物昵称8','动物种类8','/api/upload/1735661454759034880.jpg','2024-05-19','安置地点8','此处可上传文字、图片、视频、超链接、表格等内容区8',725,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (9,'动物编号9','动物昵称9','动物种类9','/api/upload/1595320315368439808.jpg','2024-05-19','安置地点9','此处可上传文字、图片、视频、超链接、表格等内容区9',414,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (10,'动物编号10','动物昵称10','动物种类10','/api/upload/1595320361103130624.jpg','2024-05-19','安置地点10','此处可上传文字、图片、视频、超链接、表格等内容区10',853,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (11,'动物编号11','动物昵称11','动物种类11','/api/upload/1595320272003530752.jpg','2024-05-19','安置地点11','此处可上传文字、图片、视频、超链接、表格等内容区11',467,'2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `wandering_animals` values (12,'动物编号12','动物昵称12','动物种类12','/api/upload/1595320185030443008.jpg','2024-05-19','安置地点12','此处可上传文字、图片、视频、超链接、表格等内容区12',603,'2024-05-19 14:30:34','2024-05-19 14:30:34');

DROP TABLE IF EXISTS `adoption_application`;
CREATE TABLE `adoption_application`(adoption_application_id int(11) NOT NULL AUTO_INCREMENT COMMENT '领养申请ID',
`applying_for_users` int(11) DEFAULT 0 comment '申请用户',
`user_name` varchar(64) comment '用户姓名',
`user_gender` varchar(64) comment '用户性别',
`mobile_phone_number` varchar(64) comment '手机号码',
`animal_number` varchar(64) comment '动物编号',
`animal_nickname` varchar(64) comment '动物昵称',
`animal_species` varchar(64) comment '动物种类',
`placement_location` varchar(64) comment '安置地点',
`application_number` varchar(64) comment '申请单号',
`application_time` datetime comment '申请时间',
`reason_for_adoption` text comment '领养理由',
`examine_state` varchar(16) DEFAULT '未审核' NOT NULL comment '审核状态',
`examine_reply` varchar(16) DEFAULT '' comment '审核回复',
`create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
`update_time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
PRIMARY KEY (adoption_application_id))ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 comment '领养申请';
insert into `adoption_application` values (1,0,'用户姓名1','用户性别1','手机号码1','动物编号1','动物昵称1','动物种类1','安置地点1','申请单号1','2024-05-19 14:30:34','领养理由1','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (2,0,'用户姓名2','用户性别2','手机号码2','动物编号2','动物昵称2','动物种类2','安置地点2','申请单号2','2024-05-19 14:30:34','领养理由2','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (3,0,'用户姓名3','用户性别3','手机号码3','动物编号3','动物昵称3','动物种类3','安置地点3','申请单号3','2024-05-19 14:30:34','领养理由3','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (4,0,'用户姓名4','用户性别4','手机号码4','动物编号4','动物昵称4','动物种类4','安置地点4','申请单号4','2024-05-19 14:30:34','领养理由4','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (5,0,'用户姓名5','用户性别5','手机号码5','动物编号5','动物昵称5','动物种类5','安置地点5','申请单号5','2024-05-19 14:30:34','领养理由5','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (6,0,'用户姓名6','用户性别6','手机号码6','动物编号6','动物昵称6','动物种类6','安置地点6','申请单号6','2024-05-19 14:30:34','领养理由6','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (7,0,'用户姓名7','用户性别7','手机号码7','动物编号7','动物昵称7','动物种类7','安置地点7','申请单号7','2024-05-19 14:30:34','领养理由7','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (8,0,'用户姓名8','用户性别8','手机号码8','动物编号8','动物昵称8','动物种类8','安置地点8','申请单号8','2024-05-19 14:30:34','领养理由8','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (9,0,'用户姓名9','用户性别9','手机号码9','动物编号9','动物昵称9','动物种类9','安置地点9','申请单号9','2024-05-19 14:30:34','领养理由9','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (10,0,'用户姓名10','用户性别10','手机号码10','动物编号10','动物昵称10','动物种类10','安置地点10','申请单号10','2024-05-19 14:30:34','领养理由10','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (11,0,'用户姓名11','用户性别11','手机号码11','动物编号11','动物昵称11','动物种类11','安置地点11','申请单号11','2024-05-19 14:30:34','领养理由11','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');
insert into `adoption_application` values (12,0,'用户姓名12','用户性别12','手机号码12','动物编号12','动物昵称12','动物种类12','安置地点12','申请单号12','2024-05-19 14:30:34','领养理由12','未审核','','2024-05-19 14:30:34','2024-05-19 14:30:34');

insert into `auth` values ('1','管理员','注册用户','registered_users','注册用户','/registered_users/table','','_blank','1','1','1','1','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('2','管理员','注册用户','registered_users','注册用户详情','/registered_users/view','','_blank','1','1','1','1','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('3','管理员','宠物种类','pet_species','宠物种类','/pet_species/table','','_blank','1','1','1','1','category_name','category_name','category_name',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('4','管理员','宠物种类','pet_species','宠物种类详情','/pet_species/view','','_blank','1','1','1','1','category_name','category_name','category_name',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('5','管理员','联系反馈','contact_feedback','联系反馈','/contact_feedback/table','','_blank','1','1','1','1','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('6','管理员','联系反馈','contact_feedback','联系反馈详情','/contact_feedback/view','','_blank','1','1','1','1','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('7','管理员','联系反馈','contact_feedback','联系反馈','/contact_feedback/edit','top','_blank','1','1','1','1','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('8','管理员','丢失启事','lost_notice','丢失启事','/lost_notice/table','','_blank','1','1','1','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('9','管理员','丢失启事','lost_notice','丢失启事详情','/lost_notice/view','','_blank','1','1','1','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('10','管理员','丢失启事','lost_notice','丢失启事','/lost_notice/list','top','_blank','1','1','1','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('11','管理员','丢失启事','lost_notice','丢失启事详情','/lost_notice/details','','_blank','1','1','1','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{"can_comment":true,"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('12','管理员','流浪动物','wandering_animals','流浪动物','/wandering_animals/table','','_blank','1','1','1','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{"figure":true,"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('13','管理员','流浪动物','wandering_animals','流浪动物详情','/wandering_animals/view','','_blank','1','1','1','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('14','管理员','流浪动物','wandering_animals','流浪动物','/wandering_animals/list','top','_blank','1','1','1','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('15','管理员','流浪动物','wandering_animals','流浪动物详情','/wandering_animals/details','','_blank','1','1','1','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{"can_comment":true,"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('16','管理员','领养申请','adoption_application','领养申请','/adoption_application/table','','_blank','1','1','1','1','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{"examine":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('17','管理员','领养申请','adoption_application','领养申请详情','/adoption_application/view','','_blank','1','1','1','1','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('18','管理员','领养申请','adoption_application','领养申请','/adoption_application/edit','','_blank','1','1','1','1','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('19','管理员','我的收藏','collect','我的收藏','/collect/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('20','管理员','评论','comment','评论列表','/comment/table','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('21','管理员','评论','comment','评论详情','/comment/view','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('22','管理员','评论','comment','我的评论','/comment/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('23','管理员','评论','comment','评论详情','/comment/details','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('24','管理员','新闻','article','养宠贴士','/article/table','','_blank','1','1','1','1','','','',null,'0','{"print":true,"export_db":true,"import_db":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('25','管理员','新闻','article','新闻详情','/article/view','','_blank','1','1','1','1','','','',null,'0','{"print":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('26','管理员','新闻','article','养宠贴士','/article/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('27','管理员','新闻','article','新闻详情','/article/details','','_blank','1','1','1','1','','','',null,'0','{"can_comment":true,"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('28','管理员','新闻分类','article_type','分类列表','/article_type/table','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('29','管理员','新闻分类','article_type','分类详情','/article_type/view','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('30','管理员','公告','notice','社区公告','/notice/table','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('31','管理员','公告','notice','公告详情','/notice/view','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('32','管理员','公告','notice','社区公告','/notice/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('33','管理员','公告','notice','公告详情','/notice/details','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('34','游客','注册用户','registered_users','注册用户','/registered_users/table','','_blank','1','0','0','0','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('35','游客','注册用户','registered_users','注册用户详情','/registered_users/view','','_blank','1','0','0','0','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('36','游客','宠物种类','pet_species','宠物种类','/pet_species/table','','_blank','0','0','0','0','category_name','category_name','category_name',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('37','游客','宠物种类','pet_species','宠物种类详情','/pet_species/view','','_blank','0','0','0','0','category_name','category_name','category_name',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('38','游客','联系反馈','contact_feedback','联系反馈','/contact_feedback/table','','_blank','0','0','0','0','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('39','游客','联系反馈','contact_feedback','联系反馈详情','/contact_feedback/view','','_blank','0','0','0','0','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('40','游客','联系反馈','contact_feedback','联系反馈','/contact_feedback/edit','top','_blank','0','0','0','0','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('41','游客','丢失启事','lost_notice','丢失启事','/lost_notice/table','','_blank','0','0','0','0','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{"can_show_comment":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('42','游客','丢失启事','lost_notice','丢失启事详情','/lost_notice/view','','_blank','0','0','0','0','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('43','游客','丢失启事','lost_notice','丢失启事','/lost_notice/list','top','_blank','0','0','0','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('44','游客','丢失启事','lost_notice','丢失启事详情','/lost_notice/details','','_blank','0','0','0','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{"can_comment":false,"can_show_comment":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('45','游客','流浪动物','wandering_animals','流浪动物','/wandering_animals/table','','_blank','0','0','0','0','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{"figure":false,"can_show_comment":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('46','游客','流浪动物','wandering_animals','流浪动物详情','/wandering_animals/view','','_blank','0','0','0','0','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('47','游客','流浪动物','wandering_animals','流浪动物','/wandering_animals/list','top','_blank','0','0','0','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('48','游客','流浪动物','wandering_animals','流浪动物详情','/wandering_animals/details','','_blank','0','0','0','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{"can_comment":false,"can_show_comment":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('49','游客','领养申请','adoption_application','领养申请','/adoption_application/table','','_blank','0','0','0','0','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{"examine":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('50','游客','领养申请','adoption_application','领养申请详情','/adoption_application/view','','_blank','0','0','0','0','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('51','游客','领养申请','adoption_application','领养申请','/adoption_application/edit','','_blank','0','0','0','0','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('52','游客','我的收藏','collect','我的收藏','/collect/list','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('53','游客','评论','comment','评论列表','/comment/table','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('54','游客','评论','comment','评论详情','/comment/view','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('55','游客','评论','comment','我的评论','/comment/list','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('56','游客','评论','comment','评论详情','/comment/details','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('57','游客','新闻','article','新闻列表','/article/table','','_blank','0','0','0','0','','','',null,'0','{"print":false,"export_db":false,"import_db":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('58','游客','新闻','article','新闻详情','/article/view','','_blank','0','0','0','0','','','',null,'0','{"print":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('59','游客','新闻','article','养宠贴士','/article/list','','_blank','0','0','0','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('60','游客','新闻','article','新闻详情','/article/details','','_blank','0','0','0','1','','','',null,'0','{"can_comment":false,"can_show_comment":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('61','游客','新闻分类','article_type','新闻分类列表','/article_type/table','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('62','游客','新闻分类','article_type','新闻分类详情','/article_type/view','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('63','游客','公告','notice','公告列表','/notice/table','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('64','游客','公告','notice','公告详情','/notice/view','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('65','游客','公告','notice','社区公告','/notice/list','','_blank','0','0','0','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('66','游客','公告','notice','公告详情','/notice/details','','_blank','0','0','0','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('67','注册用户','注册用户','registered_users','注册用户','/registered_users/table','','_blank','0','0','0','0','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('68','注册用户','注册用户','registered_users','注册用户详情','/registered_users/view','','_blank','0','0','1','1','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number','user_name,user_gender,pet_nickname,pet_species,mobile_phone_number',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('69','注册用户','宠物种类','pet_species','宠物种类','/pet_species/table','','_blank','0','0','0','0','category_name','category_name','category_name',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('70','注册用户','宠物种类','pet_species','宠物种类详情','/pet_species/view','','_blank','0','0','0','0','category_name','category_name','category_name',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('71','注册用户','联系反馈','contact_feedback','联系反馈','/contact_feedback/table','','_blank','0','0','0','1','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('72','注册用户','联系反馈','contact_feedback','联系反馈详情','/contact_feedback/view','','_blank','0','0','0','1','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content','registered_users,user_name,mobile_phone_number,feedback_time,feedback_type,upload_images,feedback_content,reply_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('73','注册用户','联系反馈','contact_feedback','联系反馈','/contact_feedback/edit','top','_blank','1','1','1','1','registered_users,user_name,mobile_phone_number,feedback_type,upload_images,feedback_content','registered_users,user_name,mobile_phone_number,feedback_type,upload_images,feedback_content','registered_users,user_name,mobile_phone_number,feedback_type,upload_images,feedback_content',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('74','注册用户','丢失启事','lost_notice','丢失启事','/lost_notice/table','','_blank','0','0','0','0','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{"can_show_comment":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('75','注册用户','丢失启事','lost_notice','丢失启事详情','/lost_notice/view','','_blank','0','0','0','0','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('76','注册用户','丢失启事','lost_notice','丢失启事','/lost_notice/list','top','_blank','1','1','1','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('77','注册用户','丢失启事','lost_notice','丢失启事详情','/lost_notice/details','','_blank','1','1','1','1','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description','loss_reporting_number,pet_nickname,pet_species,pet_photos,reported_loss_date,lost_description',null,'0','{"can_comment":true,"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('78','注册用户','流浪动物','wandering_animals','流浪动物','/wandering_animals/table','','_blank','0','0','0','0','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{"figure":true,"can_show_comment":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('79','注册用户','流浪动物','wandering_animals','流浪动物详情','/wandering_animals/view','','_blank','0','0','0','0','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('80','注册用户','流浪动物','wandering_animals','流浪动物','/wandering_animals/list','top','_blank','1','1','1','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('81','注册用户','流浪动物','wandering_animals','流浪动物详情','/wandering_animals/details','','_blank','1','1','1','1','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details','animal_number,animal_nickname,animal_species,animal_photos,discovery_date,placement_location,animal_details',null,'0','{"can_comment":true,"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('82','注册用户','领养申请','adoption_application','领养申请','/adoption_application/table','','_blank','0','0','0','1','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{"examine":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('83','注册用户','领养申请','adoption_application','领养申请详情','/adoption_application/view','','_blank','0','0','0','1','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,application_time,reason_for_adoption',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('84','注册用户','领养申请','adoption_application','领养申请','/adoption_application/edit','','_blank','1','1','1','1','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,reason_for_adoption','applying_for_users,user_name,user_gender,mobile_phone_number,animal_number,animal_nickname,animal_species,placement_location,application_number,reason_for_adoption',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('85','注册用户','我的收藏','collect','我的收藏','/collect/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('86','注册用户','评论','comment','评论列表','/comment/table','','_blank','0','1','0','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('87','注册用户','评论','comment','评论详情','/comment/view','','_blank','0','1','0','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('88','注册用户','评论','comment','我的评论','/comment/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('89','注册用户','评论','comment','评论详情','/comment/details','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('90','注册用户','新闻','article','养宠贴士','/article/table','','_blank','0','0','0','0','','','',null,'0','{"print":false,"export_db":false,"import_db":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('91','注册用户','新闻','article','养宠贴士','/article/view','','_blank','0','0','0','0','','','',null,'0','{"print":false}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('92','注册用户','新闻','article','养宠贴士','/article/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('93','注册用户','新闻','article','新闻详情','/article/details','','_blank','1','1','1','1','','','',null,'0','{"can_comment":true,"can_show_comment":true}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('94','注册用户','新闻分类','article_type','分类列表','/article_type/table','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('95','注册用户','新闻分类','article_type','分类详情','/article_type/view','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('96','注册用户','公告','notice','社区公告','/notice/table','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('97','注册用户','公告','notice','公告详情','/notice/view','','_blank','0','0','0','0','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('98','注册用户','公告','notice','社区公告','/notice/list','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `auth` values ('99','注册用户','公告','notice','公告详情','/notice/details','','_blank','1','1','1','1','','','',null,'0','{}','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `user_group` values ('1','100','管理员',null,'','','0','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `user_group` values ('2','100','游客',null,'','','0','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `user_group` values ('3','100','注册用户',null,'registered_users','registered_users_id','0','3','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `slides` values ('1','轮播图1','内容1','/article/details?article=1','/api/upload/1592706999722704897.jpg','572','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `slides` values ('2','轮播图2','内容2','/article/details?article=2','/api/upload/1574680749397770240.jpg','187','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `slides` values ('3','轮播图3','内容3','/article/details?article=3','/api/upload/1574680904087896065.jpg','198','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
insert into `article` values ('1','都说养黑猫不吉利？女巫：这些人好会放屁！','宠物','844','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0',null,null,null,'<p>前些天在姥姥家门口遇到只超可爱的小黑猫，喂了根猫条，结果却被骂了，说<strong>黑猫不吉利，</strong>乱喂啥？<strong>在以前黑猫都是女巫才养的东西！</strong></p><p><strong>萌爪君不禁疑惑：为啥女巫才养黑猫？</strong></p><p>百度答曰：<strong>因为女巫总是穿深色衣服，养白猫的话会被人看到粘上了猫毛。</strong></p><p><img src="http://n.sinaimg.cn/sinakd20120/448/w1024h1024/20221203/9bb7-44aecbd7e061f9ad2005d921b7b1fbe4.jpg"></p><p>这个笑话好冷，但是好奇害死猫，萌爪君立马开始查资料，<strong>想知道为什么女巫会和黑猫捆绑呢？小黑猫真的不吉利么？</strong></p><p><img src="http://n.sinaimg.cn/sinakd20120/259/w700h359/20221203/0fb1-2f243052523521b4a9850cd8d6dc059d.gif"></p><p>万万没想到，不吉利这锅不是女巫的也不是黑猫的！这故事的背后，其实是<strong>一段黑猫与女性惨遭压迫的血泪史。</strong></p><p><img src="http://n.sinaimg.cn/sinakd20120/391/w530h661/20221203/0309-2c7be55cd7abbafd24059e92703829e0.gif"></p><p>✦<strong>黑猫</strong></p><p>恶魔的化身</p><p>中世纪的很多作品中，猫都是以<strong>反派形象</strong>出现的，最为典型的一种表现，就是<strong>猫咪经常被描画成跟随犹大的存在。</strong>多梅尼科·吉兰达伊奥绘于1486年的<strong>《最后的晚餐》</strong>一画中，黑猫蹲坐在了唯一没有光环的犹大身后。</p><p><img src="http://n.sinaimg.cn/sinakd20120/768/w464h304/20221203/d4b9-e979178c635bcae4d07a90c70c00dc5a.jpg"></p><p><strong>而教宗格里高利九世的一封信——《罗马之声》，更是把黑猫黑出了天际：</strong>异教徒会去<strong>供奉黑猫的塑像，</strong>并且还会匍匐在地上<strong>亲吻黑猫的肛门和尾巴，</strong>之后还会在黑暗中开启NP......当灯光再次点亮，就会出现一个<strong>半人半猫的怪物</strong>和这群异教徒进行神秘的交流。</p><p><img src="http://n.sinaimg.cn/sinakd20120/371/w702h469/20221203/0720-8fe40fd0c91f0d83037e99328908bc02.jpg"></p><p>像类似的宗教<strong>恶魔化黑猫</strong>的故事简直数不胜数，萌爪君真心实意的想替猫咪们反驳一句：<strong>走开啦！！！最恶心的明明是你们这群邪恶的人类！！！</strong></p><p><img src="http://n.sinaimg.cn/sinakd20120/10/w500h310/20221203/0bc2-5255ca03a33f64f5dd04a47b03318c08.gif"></p><p>✦<strong>女巫</strong></p><p>与黑猫捆绑在一起的女巫</p><p>早期的传教士发现，虽然人们逐渐开始信仰基督教，但是一些老传统却<strong>根深蒂固</strong>无法更改。比如他们依旧习惯用草药治疗疾病，相信村子里经验丰富的老妇人的“偏方”，<strong>而这些老妇人则因为会治病就被认为懂点法术，仿佛掌握了一些神秘力量，这也就是所谓的“女巫”前身。而老妇人因为常年寡居，通常会养一两只猫陪伴在身边来缓解孤独，就此女巫和猫产生了联系。</strong></p><p><img src="http://n.sinaimg.cn/sinakd20120/336/w567h569/20221203/017f-c0ac0f6ecf7017d91097f00965a2dcb0.jpg"></p><p><strong>但是传教的过程中怎么可以有两个神存在呢？</strong>所以女巫成为了异教徒，而与女巫关系紧密的猫则是恶魔的代表。从此，<strong>女巫、恶魔、黑猫</strong>成为了紧密相关的三个词语。而随着对异教徒的讨伐，一场声势浩大的<strong>针对养猫女性的屠杀</strong>活动开始了。</p><p><img src="http://n.sinaimg.cn/sinakd20120/658/w1024h1234/20221203/b8c4-cb4a1ac067e47c8db15faa888bcb5412.jpg"></p><p>✦<strong>猎杀</strong></p><p>当女巫与猫被猎杀</p><p>根据资料显示，借由猎杀女巫之名，三个世纪内约有<strong>十万名女巫</strong>被处死。<strong>而被视为恶魔化身的猫咪，也惨遭虐杀。</strong>甚至在英国女王伊丽莎白一世的加冕礼上，作为女王将扫除异端的象征，<strong>有上千只猫被放在网兜里活活烧死。屠猫活动</strong>在中古到近代早期的法国非常盛行，他们会在宗教节日里，<strong>把四处捕来的野猫投入到大火中。在猫咪的哀嚎声中人们放声大笑，直至这些“邪魔附体”的猫咪被烧成碳灰。</strong></p><p><img src="http://n.sinaimg.cn/sinakd20120/386/w713h473/20221203/bd63-41ddce0b762639949819b12374cee7e3.jpg"></p><p><strong>到了14世纪，欧洲一些地方的猫几乎是全部都灭绝了。</strong>而此刻<strong>黑死病</strong>爆发，这场瘟疫横扫欧洲，夺走了将近<strong>2500万人</strong>的生命。<strong>黑死病还有另外一个名字就是鼠疫。正是因为猫咪被虐杀至几近灭绝，所以老鼠的数量暴增，才导致鼠患肆虐，最后瘟疫也就随之而来了。</strong></p><p><img src="http://n.sinaimg.cn/sinakd20120/342/w709h433/20221203/5e10-4e826823dbc923159b2ac7822aa6ef07.jpg"></p><p><br></p><p>归根结底，女巫与黑猫负面形象的建立，无非是宗教为了<strong>铲除异己</strong>，<strong>对女巫施以各种残忍至极的刑罚。而这更像是玩弄侮辱女性的一种手段，猫咪只是在这场罪恶的行动中无辜受累的小生命。</strong>可悲的是，时至今日，一旦有些事情发生，无论事实如何先污名化女性仍是一部分人的首选；<strong>遇见了什么倒霉的事情，也习惯性推脱遇到了黑猫好晦气。</strong>呵呵，再遇到这种无耻之人，大家先把这篇文章糊到TA们的脸上，遇见这种人才是真晦气！<strong>转发这篇文章，让我们为遭受不公待遇的女性发声，为惨遭迫害的黑猫正名！</strong></p>','/api/upload/1599295824330752001.jpg',null);
insert into `article` values ('2','小猫爱休闲','宠物','555','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0',null,null,null,'<p>我家养了一只小花猫，可讨人喜欢了。圆圆的脑袋上竖着一对黑耳朵。小脸上嵌着一双明亮的大眼睛。小嘴微微撅着，好像要和我打招呼。</p><p><br></p><p>每当我放学回家，小猫总喜欢摇着尾巴来迎接我。我会蹲下身，把它抱在怀里。吃饭的时候，我总是弄点汤，拌上饭，里面夹几条小鱼，放在小猫身边，让它美美吃上一顿。</p><p><br></p><p>一天放学回家，我突然发现小猫不见了，我找遍了整个屋子，不见小猫的踪影。我焦急地问妈妈：“妈妈，您看见我的小猫了吗？”妈妈摇摇头，说：“没有啊！”我连忙出去四处找。东面，找了找，没有。西面，找了找，没有。前面，找了找，没有。后面，找了找，还是没有。我伤心地走到不远处的花园里。小猫正在捉蝴蝶呢！它看见我，“喵、喵”地跑过来，似乎在说：“你怎么也来了？”</p><p><br></p><p>我长长地舒了一口气。原来小猫也爱休闲！</p>','/api/upload/1574657200490545153.jpg','小猫爱休闲');
insert into `article` values ('3','宠物的快乐分享','宠物','202','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0',null,null,null,'<p><span style="color: rgb(51, 51, 51);">我家有一只</span><a href="http://www.so.com/s?q=%E5%B0%8F%E7%8B%97&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">小狗</a><span style="color: rgb(51, 51, 51);">，它的名字叫“汪汪”它的毛很黑很黑，它的</span><a href="http://www.so.com/s?q=%E5%B0%BE%E5%B7%B4&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">尾巴</a><span style="color: rgb(51, 51, 51);">常常卷起来像一个小黑圈，它那黑珍珠大小的眼睛，它的脚印像一朵朵梅花，它的牙齿尖尖的，像一座座小山，它睡觉的时候，</span><a href="http://www.so.com/s?q=%E8%80%B3%E6%9C%B5&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">耳朵</a><span style="color: rgb(51, 51, 51);">紧贴着</span><a href="http://www.so.com/s?q=%E5%9C%B0%E4%B8%8A&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">地上</a><span style="color: rgb(51, 51, 51);">。 </span></p><p><span style="color: rgb(51, 51, 51);"> </span></p><p><span style="color: rgb(51, 51, 51);">它的性格有些古怪，说它乖，它有时候会找个暖和的地方睡觉，无忧无虑，</span><a href="http://www.so.com/s?q=%E8%87%AA%E7%94%B1%E8%87%AA%E5%9C%A8&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">自由自在</a><span style="color: rgb(51, 51, 51);">，什么事也不过问，可是它想出去玩玩，就会出走</span><a href="http://www.so.com/s?q=%E4%B8%80%E5%A4%A9%E4%B8%80%E5%A4%9C&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">一天一夜</a><span style="color: rgb(51, 51, 51);">，任凭我怎么叫唤，它也不回来。说它贪玩，可是它又是多么的尽职，只要</span><a href="http://www.so.com/s?q=%E9%97%A8%E5%A4%96&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">门外</a><span style="color: rgb(51, 51, 51);">有人走过，它就会“汪汪”地尖叫起来，直到</span><a href="http://www.so.com/s?q=%E4%B8%BB%E4%BA%BA&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">主人</a><span style="color: rgb(51, 51, 51);">听见为止。 </span></p><p><span style="color: rgb(51, 51, 51);"> </span></p><p><span style="color: rgb(51, 51, 51);">我跟它相处得很好，只要看见我背起书包，它就</span><a href="http://www.so.com/s?q=%E5%9C%A8%E6%88%91%E7%9A%84%E8%BA%AB%E8%BE%B9&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">在我的身边</a><span style="color: rgb(51, 51, 51);">一直转个不停，好像在说：“小主人，别走，别走，再跟我玩一会儿！”放学回家，走</span><a href="http://www.so.com/s?q=%E5%88%B0%E9%97%A8%E5%8F%A3&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">到门口</a><span style="color: rgb(51, 51, 51);">狗就已经在大门口摇着尾巴来迎接我。我常常在出门的时候，咬住我的裤角不放。 </span></p><p><span style="color: rgb(51, 51, 51);"> </span></p><p><span style="color: rgb(51, 51, 51);">它要是看见一根</span><a href="http://www.so.com/s?q=%E9%AA%A8%E5%A4%B4&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">骨头</a><span style="color: rgb(51, 51, 51);">，它就像奥运会上的刘翔一样飞快地跑过去，咬着骨头跑回来，</span><a href="http://www.so.com/s?q=%E5%9C%A8%E9%99%A2%E5%AD%90%E9%87%8C&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">在院子里</a><span style="color: rgb(51, 51, 51);">啃骨头，以防临近的小狗抢它的骨头，它啃完后，又跑出</span><a href="http://www.so.com/s?q=%E9%99%A2%E5%AD%90&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">院子</a><span style="color: rgb(51, 51, 51);">，就会息一下，伸出</span><a href="http://www.so.com/s?q=%E8%88%8C%E5%A4%B4&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">舌头</a><span style="color: rgb(51, 51, 51);">，从舌头流下</span><a href="http://www.so.com/s?q=%E5%8F%A3%E6%B0%B4&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">口水</a><span style="color: rgb(51, 51, 51);">。 </span></p><p><span style="color: rgb(51, 51, 51);"> </span></p><p><span style="color: rgb(51, 51, 51);">它只要见着了熟人，就会使劲的摇着像</span><a href="http://www.so.com/s?q=%E5%B0%8F%E5%A7%91%E5%A8%98&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">小姑娘</a><a href="http://www.so.com/s?q=%E8%BE%AB%E5%AD%90&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">辫子</a><span style="color: rgb(51, 51, 51);">一样的尾巴，要是见到</span><a href="http://www.so.com/s?q=%E9%99%8C%E7%94%9F%E4%BA%BA&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">陌生人</a><span style="color: rgb(51, 51, 51);">，就会发出“汪汪”的叫声。 </span></p><p><span style="color: rgb(51, 51, 51);"> </span></p><p><span style="color: rgb(51, 51, 51);">它吃的食物有：骨头、鱼刺、</span><a href="http://www.so.com/s?q=%E7%81%AB%E8%85%BF%E8%82%A0&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">火腿肠</a><span style="color: rgb(51, 51, 51);">、鱼丸等食物。我刚把食物给放在地上，它便狼吞虎咽般地吃了下去，吃好后，要是谁给它吃的，就会对他摇尾巴表示你对它很好。 </span></p><p><span style="color: rgb(51, 51, 51);"> </span></p><p><span style="color: rgb(51, 51, 51);">这就是我们家的小狗，这就是贪玩又乖又尽职又</span><a href="http://www.so.com/s?q=%E5%8F%AF%E7%88%B1%E7%9A%84%E5%B0%8F%E7%8B%97&amp;ie=utf-8&amp;src=internal_wenda_recommend_textn" rel="noopener noreferrer" target="_blank" style="color: rgb(0, 99, 200); background-color: rgb(255, 255, 255);">可爱的小狗</a><span style="color: rgb(51, 51, 51);">，就是它让我学习进步，而且玩得很快乐，它和我在一个温暖无比的童年里开开心心地度过每一天每一年。</span></p>','/api/upload/1574658080266780672.jpg','我家的宠物日常分享');
insert into `article` values ('4','养猫省钱小技巧，可以不用，最好知道','宠物','25','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0',null,null,null,'<p>现在想养个猫，真的很容易掉进消费陷井里，去淘宝京东看看，猫粮，日用品，玩具什么的真是很贵啊，其实，根据我养猫的的经验感觉很多东西是可以省下来的。</p><p>猫粮，其实猫粮我觉得可以买着吃，不过可以自己给猫猫做饭和猫粮混着吃，机能保持营养，又能省钱，现在秋刀鱼淘宝上价格大约是160元20斤，可以买来做给猫吃。</p><p>消毒用品可以用二氧化氯泡腾片，食用级消毒片，淘宝上可以搜到，价格应该是三四十块钱1000片。</p><p>驱虫药也可以去淘宝上搜一搜，莫西菌素，这个得按照宠物体重服用，可以买一个小秤来称药，反正目的就是买兽用药，这个便宜。</p><p>其实，疫苗也可以自己打，淘宝上也有卖的，但是这个不推荐，因为自己打疫苗确实有点危险。</p><p>总之，要想省钱，就要尽量自己动手，多利用淘宝，拼多多。</p><p class="ql-align-center"><img src="https://n.sinaimg.cn/sinakd20221203s/665/w600h865/20221203/4bb4-8abb42150feb514117bed5f274308fc8.jpg"></p><p class="ql-align-center"><img src="https://n.sinaimg.cn/sinakd20221203s/641/w600h841/20221203/d6b4-a4601678ab6d4a7f9b7c6a1d6884d664.jpg"></p><p class="ql-align-center"><img src="https://n.sinaimg.cn/sinakd20221203s/695/w600h895/20221203/5268-09a63241a0d5f0dd73821fadf2fa539d.jpg"></p><p class="ql-align-center"><img src="https://n.sinaimg.cn/sinakd20221203s/480/w600h680/20221203/f61b-190460c5f6cf66a3bbd291fc2e145c31.jpg"></p><p class="ql-align-center"><img src="https://n.sinaimg.cn/sinakd20221203s/507/w600h707/20221203/33a3-aa74ec3f12c03e32dcbad19d86063fab.jpg"></p><p><br></p><p><br></p>','/api/upload/1599295196430860288.jpg',null);
insert into `article` values ('5','如何判断一只小腊肠犬的价格价值','宠物','84','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0',null,null,null,'<p>小腊肠狗的价格也就是大家通常说腊肠犬价格，虽然有成年和幼犬之分，但大家都会选择幼犬饲养，成年犬基本就忽视了，幼犬可以培养感情，成年狗狗对老主人情感比较深，所以大家都不会购买。</p><p>&nbsp;&nbsp;小腊肠狗的价格从几百元到几万元不等，这就要看你选择什么价位的了，购买什么级别的腊肠狗了。一般家庭饲养的价格都比较低，这和幼犬的父母、繁育严谨性有关，价格基本在千元以内，品相太差的500元也经常出现。品相好点的，一般都在7-8百元比较常见。</p><p>&nbsp;&nbsp;一些犬舍饲养的，宠物店出售的价格都超过千元比较多，在1000-2000元比较常见，品相好的，基本能够达到标准的，还能超过两千元的价格。纯种的，带血统的价格就高了，需要4000元以上，精品的需要8000元以上，价格还是比较贵的。尤其是冠军犬的仔细子孙，开口就是十几、几十万元，不是一般家庭能饲养的。同样是一只小腊肠狗，但价格相差是比较大的，在普通人看来，区别不大，但懂狗的人还是能看出来或评估出来价格。</p><p>&nbsp;&nbsp;首先看血统证书，当然这是血统狗才有的，有血统证书了，说明这只小腊肠狗是纯种，价格在4000元以上；从它们的父母可以判断一只小腊肠犬的价格，没有血统证书的话，我们可以看它们的父母，通过它们父母的品相，身体结构来看出价值，从而判断幼犬的价格，父母好，它们的子女遗传肯能行大，因此价格也就会高。</p><p><span style="color: rgb(51, 51, 51);">再就是小狗本身的品相了，这个需要从骨骼量、被毛、步态、身体结构等方面来衡量，大致的品相要符合，骨骼量就是看小狗骨骼是否粗壮，纤细，细长的长大后品相差。被毛是衡量一只犬是否优秀的重要地方，当然也包括骨骼量了，比赛的重点也要看骨骼量和被毛量。可以通过用手抓身体各部位被毛，感受一下哪只被毛丰厚，厚密的说明被毛量大。通过这样的选择，就会在一窝中选择出最优秀的那只，一定不会错。</span></p>','/api/upload/1574659237286510592.jpg','腊肠犬是一种智商比较高的猎犬，虽然它们的智商排名不高，但实际生活中，我们会发现它们特别的聪明，还会帮助主人干活，经常看看就学得来！虽然说是猎犬，却有着牧羊犬的智商！这种短腿的宠物狗狗吸引了很多爱狗人士。有爱狗人士问小腊肠狗价格？如何判断一只小腊肠狗的价格价值？');
insert into `article` values ('6','宠物洗澡注意事项','宠物','771','0','2024-05-19 14:30:34.0','2024-05-19 14:30:34.0',null,null,null,'<p>如今满大街都是宠物店，而服务的价格越来越贵，一只宠物狗洗澡就要100多块以上，大型犬更加昂贵，比人类洗澡还要贵好几倍，这导致人们舍不得去宠物店给狗子洗澡，一些人就在家里自己给狗狗洗澡。其实当我们在家里给狗狗洗澡的时候，也要注意一些事情，很多宠物狗在家里洗澡以后就生病了，我们应该提前预防，今天猪二六就来说说主人在家里给宠物狗洗澡的时候，应该注意哪些细节？</p><p class="ql-align-center"><img src="https://p5.itc.cn/q_70/images03/20220925/7cce42539ad9438faef82f9b2ceda317.jpeg"></p><p>人们最常见的错误点就是给狗狗用人类的沐浴露，狗狗的毛发很多，和人类的完全不同，所以狗子不能用人类的沐浴露。其实给宠物狗洗澡是一件很累人的事情，不仅仅是拿一个盆就马上可以洗的，主人要注意宠物狗是否刚吃饱，应该在狗狗饭后两个小时再给它洗澡，这样就不会给它的身体的带来一些负担。</p><p class="ql-align-center"><img src="https://p6.itc.cn/q_70/images03/20220925/286042768d4c49b187547030f8c85064.jpeg"></p><p>一些主人给宠物狗洗澡的时候，总是追求干净，因为宠物狗的毛发比较紧密，而且体型比较大，很多主人一洗就是不间断的两个小时，这不仅考验主人的耐心，也对宠物狗十分痛苦。</p><p>主人在给宠物狗洗澡的时候，不能让宠物狗一直待在盆里，应该也让它有些休息的时间，毕竟宠物狗洗澡的时候也是很累的，最好每隔20分钟左右让它稍微休息几分钟。</p><p class="ql-align-center"><img src="https://p6.itc.cn/q_70/images03/20220925/f3dd2c9a4fee47008748212fab062e06.jpeg"></p><p>我们在给狗狗吹干毛发的时候会感觉很累，它们有些地方的毛发在内侧，根本吹不着，而吹风机的声音和热度也会给狗狗造成干扰，适当休息很有必要，如果是在夏天的话，那我们可以尝试用毛巾先擦干，然后带它到阳台上晒太阳，这样比吹风要干得快，而且夏天炎热，宠物洗澡的时候会更加难受，洗澡也要注意温差，不然很容易感冒。</p><p>结语：以上就是猪二六对于给宠物狗洗澡的时候，主人应该注意的细节总结。主人在给宠物狗洗澡的时候，一定要注意这些细节，不然洗完澡要生病的话，还要拿一笔很高的医疗费用，你们平常给宠物狗洗澡洗对了吗？好了本期的养宠资讯就到此结束了，欢迎大家在留言区留言，我们一起学习探讨养宠知识。</p>','/api/upload/1574670914556002304.jpg','给宠物洗澡时，不能用人类沐浴露');
insert into `article_type` values ('1','100','宠物','0',null,null,null,'2024-05-19 14:30:34.0','2024-05-19 14:30:34.0');
