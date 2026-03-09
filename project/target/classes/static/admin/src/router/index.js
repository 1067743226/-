import Vue from 'vue';
import VueRouter from 'vue-router';
import index from '../views/index.vue';
import login from '../views/login.vue';
import forgot from '../views/forgot.vue';
Vue.use(VueRouter)

const routes = [
    // 主页
    {
        path: '/',
        name: 'index',
        component: index,
        meta: {
            index: 0,
            title: '首页'
        }
    },

    // 登录
    {
        path: '/login',
        name: 'login',
        component: login,
        meta: {
            index: 0,
            title: '登录'
        }
    },

    
    // 忘记密码
    {
        path: '/forgot',
        name: "forgot",
        component: forgot,
        meta: {
            index: 0,
            title: '忘记密码'
        }
    },

    // 修改密码
    {
        path: '/user/password',
        name: "password",
        component: () => import("../views/user/password.vue"),
        meta: {
            index: 0,
            title: '修改密码'
        }
    },

    // 视频播放页
    {
        path: "/media/video",
        name: "video",
        component: () => import('../views/media/video.vue'),
        meta: {
            index: 0,
            title: "视频"
        }
    },

    // 音频播放页
    {
        path: "/media/audio",
        name: "audio",
        component: () => import('../views/media/audio.vue'),
        meta: {
            index: 0,
            title: "音频"
        }
    },

    
    
                // 轮播图路由
        {
            path: '/slides/table',
            name: 'slides_table',
            component: () => import('../views/slides/table.vue'),
            meta: {
                index: 0,
                title: '轮播图列表'
            }
        },
        {
            path: '/slides/view',
            name: 'slides_view',
            component: () => import('../views/slides/view.vue'),
            meta: {
                index: 0,
                title: '轮播图详情'
            }
        },
                    // 文章路由
            {
                path: '/article/table',
                name: 'article_table',
                component: () => import('../views/article/table.vue'),
                meta: {
                    index: 0,
                    title: '文章列表'
                }
            },
            {
                path: '/article/view',
                name: 'article_view',
                component: () => import('../views/article/view.vue'),
                meta: {
                    index: 0,
                    title: '文章详情'
                }
            },

            // 文章分类路由
            {
                path: '/article_type/table',
                name: 'article_type_table',
                component: () => import('../views/article_type/table.vue'),
                meta: {
                    index: 0,
                    title: '文章分类列表'
                }
            },
            {
                path: '/article_type/view',
                name: 'article_type_view',
                component: () => import('../views/article_type/view.vue'),
                meta: {
                    index: 0,
                    title: '文章分类详情'
                }
            },
                            
    
    
            // 公告路由
        {
            path: '/notice/table',
            name: 'notice_table',
            component: () => import('../views/notice/table.vue'),
            meta: {
                index: 0,
                title: '社区公告列表'
            }
        },
        {
            path: '/notice/view',
            name: 'notice_view',
            component: () => import('../views/notice/view.vue'),
            meta: {
                index: 0,
                title: '社区公告详情'
            }
        },
                
            // 评论路由
        {
            path: '/comment/table',
            name: 'comment_table',
            component: () => import('../views/comment/table.vue'),
            meta: {
                index: 0,
                title: '评论列表'
            }
        },
        {
            path: '/comment/view',
            name: 'comment_view',
            component: () => import('../views/comment/view.vue'),
            meta: {
                index: 0,
                title: '评论详情'
            }
        },
        
            // 注册用户路由
        {
            path: '/registered_users/table',
            name: 'registered_users_table',
            component: () => import('../views/registered_users/table.vue'),
            meta: {
                index: 0,
                title: '注册用户列表'
            }
        },
        {
            path: '/registered_users/view',
            name: 'registered_users_view',
            component: () => import('../views/registered_users/view.vue'),
            meta: {
                index: 0,
                title: '注册用户详情'
            }
        },
            // 宠物种类路由
        {
            path: '/pet_species/table',
            name: 'pet_species_table',
            component: () => import('../views/pet_species/table.vue'),
            meta: {
                index: 0,
                title: '宠物种类列表'
            }
        },
        {
            path: '/pet_species/view',
            name: 'pet_species_view',
            component: () => import('../views/pet_species/view.vue'),
            meta: {
                index: 0,
                title: '宠物种类详情'
            }
        },
            // 联系反馈路由
        {
            path: '/contact_feedback/table',
            name: 'contact_feedback_table',
            component: () => import('../views/contact_feedback/table.vue'),
            meta: {
                index: 0,
                title: '联系反馈列表'
            }
        },
        {
            path: '/contact_feedback/view',
            name: 'contact_feedback_view',
            component: () => import('../views/contact_feedback/view.vue'),
            meta: {
                index: 0,
                title: '联系反馈详情'
            }
        },
            // 丢失启事路由
        {
            path: '/lost_notice/table',
            name: 'lost_notice_table',
            component: () => import('../views/lost_notice/table.vue'),
            meta: {
                index: 0,
                title: '丢失启事列表'
            }
        },
        {
            path: '/lost_notice/view',
            name: 'lost_notice_view',
            component: () => import('../views/lost_notice/view.vue'),
            meta: {
                index: 0,
                title: '丢失启事详情'
            }
        },
            // 流浪动物路由
        {
            path: '/wandering_animals/table',
            name: 'wandering_animals_table',
            component: () => import('../views/wandering_animals/table.vue'),
            meta: {
                index: 0,
                title: '流浪动物列表'
            }
        },
        {
            path: '/wandering_animals/view',
            name: 'wandering_animals_view',
            component: () => import('../views/wandering_animals/view.vue'),
            meta: {
                index: 0,
                title: '流浪动物详情'
            }
        },
            // 领养申请路由
        {
            path: '/adoption_application/table',
            name: 'adoption_application_table',
            component: () => import('../views/adoption_application/table.vue'),
            meta: {
                index: 0,
                title: '领养申请列表'
            }
        },
        {
            path: '/adoption_application/view',
            name: 'adoption_application_view',
            component: () => import('../views/adoption_application/view.vue'),
            meta: {
                index: 0,
                title: '领养申请详情'
            }
        },
    
    // 用户路由
    {
        path: '/user/table',
        name: 'user_table',
        component: () => import('../views/user/table.vue'),
        meta: {
            index: 0,
            title: '用户列表'
        }
    },
    {
        path: '/user/view',
        name: 'user_view',
        component: () => import('../views/user/view.vue'),
        meta: {
            index: 0,
            title: '用户详情'
        }
    },
    {
        path: '/user/info',
        name: 'user_info',
        component: () => import('../views/user/info.vue'),
        meta: {
            index: 0,
            title: '个人信息'
        }
    },
    // 用户组路由
    {
        path: '/user_group/table',
        name: 'user_group_table',
        component: () => import('../views/user_group/table.vue'),
        meta: {
            index: 0,
            title: '用户组列表'
        }
    },
    {
        path: '/user_group/view',
        name: 'user_group_view',
        component: () => import('../views/user_group/view.vue'),
        meta: {
            index: 0,
            title: '用户组详情'
        }
    }
]

const router = new VueRouter({
    mode: 'hash',
    base: process.env.BASE_URL,
    routes
})

router.beforeEach((to, from, next) => {
    let token = to.query.token;
    if (token) {
        $.db.set("token", token, 120);
    }
    next();
})

router.afterEach((to, from, next) => {
    let title = "社区宠物管理系统-admin";
    document.title = title;
})

export default router
