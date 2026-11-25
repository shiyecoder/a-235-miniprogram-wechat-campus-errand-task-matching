-- =============================================
-- 校园跑腿任务智能匹配系统 - 完整数据库初始化脚本
-- 数据库名: qy
-- 说明: 项目中未附带SQL文件，根据两个后端（后端 + 管理员端）
--       的实体类和Mapper XML反推生成，合并到一个数据库中
-- =============================================

CREATE DATABASE IF NOT EXISTS `qy` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;

USE `qy`;


-- =============================================
-- 第一部分：业务表（小程序后端 + 管理员端共用）
-- =============================================

-- ----------------------------
-- 1. 大学表
-- ----------------------------
DROP TABLE IF EXISTS `university`;
CREATE TABLE `university` (
  `university_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '大学ID',
  `university_name` VARCHAR(100) DEFAULT NULL COMMENT '大学名称',
  `university_icon_url` VARCHAR(500) DEFAULT NULL COMMENT '大学图标URL',
  `description` VARCHAR(500) DEFAULT NULL COMMENT '描述',
  `use_status` VARCHAR(10) DEFAULT NULL COMMENT '使用状态',
  `date_added` DATE DEFAULT NULL COMMENT '添加日期',
  PRIMARY KEY (`university_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='大学表';

-- ----------------------------
-- 2. 大学校区表
-- ----------------------------
DROP TABLE IF EXISTS `university_campus`;
CREATE TABLE `university_campus` (
  `campus_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '校区ID',
  `campus_name` VARCHAR(100) DEFAULT NULL COMMENT '校区名称',
  `university_id` BIGINT DEFAULT NULL COMMENT '所属大学ID',
  `description` VARCHAR(500) DEFAULT NULL COMMENT '描述',
  `date_added` DATE DEFAULT NULL COMMENT '添加日期',
  PRIMARY KEY (`campus_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='大学校区表';

-- ----------------------------
-- 3. 用户表（统一使用下划线列名，管理员端Mapper XML需同步修改映射）
-- ----------------------------
DROP TABLE IF EXISTS `user`;
CREATE TABLE `user` (
  `user_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `university_id` BIGINT DEFAULT 0 COMMENT '所属大学ID',
  `campus_id` BIGINT DEFAULT 0 COMMENT '所属校区ID',
  `openid` VARCHAR(100) DEFAULT NULL COMMENT '微信openid',
  `phone_number` BIGINT DEFAULT 0 COMMENT '手机号',
  `username` VARCHAR(50) DEFAULT NULL COMMENT '用户名',
  `password` VARCHAR(100) DEFAULT NULL COMMENT '密码',
  `full_name` VARCHAR(50) DEFAULT NULL COMMENT '姓名',
  `gender` BIGINT DEFAULT 0 COMMENT '性别(0未知 1男 2女)',
  `registration_time` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册时间',
  `last_login_time` TIMESTAMP NULL DEFAULT NULL COMMENT '最后登录时间',
  `avatar_image` VARCHAR(500) DEFAULT NULL COMMENT '头像地址',
  `user_status` BIGINT DEFAULT 0 COMMENT '用户状态(0正常)',
  `balance` DOUBLE DEFAULT 0 COMMENT '余额',
  `pay_password` VARCHAR(100) DEFAULT NULL COMMENT '支付密码(BCrypt加密)',
  `pay_password_set` TINYINT DEFAULT 0 COMMENT '是否已设置支付密码 0否 1是',
  `auth_status` VARCHAR(20) DEFAULT NULL COMMENT '认证状态',
  `university` VARCHAR(100) DEFAULT NULL COMMENT '大学名称',
  `login_method` BIGINT DEFAULT 0 COMMENT '登录方式',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';

-- ----------------------------
-- 4. 骑手表
-- ----------------------------
DROP TABLE IF EXISTS `rider`;
CREATE TABLE `rider` (
  `rider_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '骑手ID',
  `user_id` BIGINT DEFAULT NULL COMMENT '关联用户ID',
  `name` VARCHAR(50) DEFAULT NULL COMMENT '姓名',
  `phone` VARCHAR(20) DEFAULT NULL COMMENT '手机号',
  `email` VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
  `scores` BIGINT DEFAULT 0 COMMENT '评分',
  `registration_date` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP COMMENT '注册日期',
  `identification_stu_number` VARCHAR(50) DEFAULT NULL COMMENT '学号',
  `identification_stu_image_url` VARCHAR(1000) DEFAULT NULL COMMENT '学生证图片URL(JSON数组格式)',
  `identification_card_number` VARCHAR(50) DEFAULT NULL COMMENT '身份证号',
  `identification_card_image_url` VARCHAR(1000) DEFAULT NULL COMMENT '身份证图片URL',
  `auth_status` VARCHAR(20) DEFAULT NULL COMMENT '认证状态',
  PRIMARY KEY (`rider_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='骑手表';

-- ----------------------------
-- 5. 地址表
-- ----------------------------
DROP TABLE IF EXISTS `address`;
CREATE TABLE `address` (
  `address_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '地址ID',
  `user_id` BIGINT DEFAULT NULL COMMENT '用户ID',
  `recipient_name` VARCHAR(50) DEFAULT NULL COMMENT '收件人姓名',
  `phone_number` BIGINT DEFAULT 0 COMMENT '手机号',
  `province` VARCHAR(50) DEFAULT NULL COMMENT '省',
  `city` VARCHAR(50) DEFAULT NULL COMMENT '市',
  `district` VARCHAR(50) DEFAULT NULL COMMENT '区',
  `university` VARCHAR(100) DEFAULT NULL COMMENT '大学',
  `campus` VARCHAR(100) DEFAULT NULL COMMENT '校区',
  `detail_address` VARCHAR(255) DEFAULT NULL COMMENT '详细地址',
  `is_default` BIGINT DEFAULT 0 COMMENT '是否默认(1是 0否)',
  `is_delete` BIGINT DEFAULT 0 COMMENT '是否删除(1已删除 0未删除)',
  `create_time` VARCHAR(50) DEFAULT NULL COMMENT '创建时间',
  `update_time` VARCHAR(50) DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`address_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='地址表';

-- ----------------------------
-- 6. 任务分类表
-- ----------------------------
DROP TABLE IF EXISTS `task_categories`;
CREATE TABLE `task_categories` (
  `CategoryId` BIGINT NOT NULL AUTO_INCREMENT COMMENT '分类ID',
  `CategoryName` VARCHAR(50) DEFAULT NULL COMMENT '分类名称',
  `CategoryRemark` VARCHAR(200) DEFAULT NULL COMMENT '备注',
  `CategoryColor` VARCHAR(20) DEFAULT NULL COMMENT '颜色',
  PRIMARY KEY (`CategoryId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='任务分类表';

-- ----------------------------
-- 7. 任务状态表
-- ----------------------------
DROP TABLE IF EXISTS `task_status`;
CREATE TABLE `task_status` (
  `status_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '状态ID',
  `status_name` VARCHAR(50) DEFAULT NULL COMMENT '状态名称',
  `status_remark` VARCHAR(200) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`status_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='任务状态表';

-- ----------------------------
-- 8. 任务表
-- ----------------------------
DROP TABLE IF EXISTS `task`;
CREATE TABLE `task` (
  `task_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `user_id` BIGINT DEFAULT NULL COMMENT '发布用户ID',
  `task_code` VARCHAR(50) DEFAULT NULL COMMENT '任务编号',
  `task_category_id` BIGINT DEFAULT NULL COMMENT '任务分类ID',
  `task_title` VARCHAR(200) DEFAULT NULL COMMENT '任务标题/备注',
  `task_description` TEXT DEFAULT NULL COMMENT '任务描述',
  `task_homeAddress_id` VARCHAR(255) DEFAULT NULL COMMENT '取货地址',
  `task_goAddress_id` VARCHAR(255) DEFAULT NULL COMMENT '收货地址',
  `task_reward` BIGINT DEFAULT NULL COMMENT '任务价格',
  `task_status` VARCHAR(20) DEFAULT NULL COMMENT '任务状态',
  `task_start_time` DATETIME DEFAULT NULL COMMENT '发布时间',
  `task_deadline_time` DATE DEFAULT NULL COMMENT '截止时间',
  `task_university` VARCHAR(100) DEFAULT NULL COMMENT '所属大学',
  `task_sexDemand` VARCHAR(10) DEFAULT NULL COMMENT '性别要求',
  `task_fileUrl` VARCHAR(500) DEFAULT NULL COMMENT '文件地址',
  `task_imageUrl` VARCHAR(500) DEFAULT NULL COMMENT '任务图片',
  `task_goods_num` VARCHAR(20) DEFAULT NULL COMMENT '物品数量',
  `task_size` VARCHAR(20) DEFAULT NULL COMMENT '物品体积',
  PRIMARY KEY (`task_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='任务表';

-- ----------------------------
-- 9. 订单表
-- ----------------------------
DROP TABLE IF EXISTS `orders`;
CREATE TABLE `orders` (
  `order_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '订单ID',
  `user_id` BIGINT DEFAULT NULL COMMENT '发布者用户ID',
  `task_id` BIGINT DEFAULT NULL COMMENT '任务ID',
  `courier_id` BIGINT DEFAULT NULL COMMENT '骑手用户ID',
  `category_id` BIGINT DEFAULT NULL COMMENT '分类ID',
  `refund_id` BIGINT DEFAULT NULL COMMENT '退款信息ID',
  `order_addressHome` BIGINT DEFAULT NULL COMMENT '取货地址ID',
  `order_addressGo` BIGINT DEFAULT NULL COMMENT '收货地址ID',
  `order_code` VARCHAR(50) DEFAULT NULL COMMENT '订单编号',
  `order_reward` BIGINT DEFAULT NULL COMMENT '订单金额',
  `order_publishTime` DATE DEFAULT NULL COMMENT '发布时间',
  `order_deadlineTime` DATE DEFAULT NULL COMMENT '截止时间',
  `order_status` VARCHAR(20) DEFAULT NULL COMMENT '订单状态',
  `isdelete` BIGINT DEFAULT 0 COMMENT '是否删除(1已删除 0未删除)',
  `order_remark` VARCHAR(500) DEFAULT NULL COMMENT '订单备注',
  `order_createTime` DATE DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`order_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='订单表';

-- ----------------------------
-- 10. 校园互助表
-- ----------------------------
DROP TABLE IF EXISTS `students_help`;
CREATE TABLE `students_help` (
  `shelp_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '互助ID',
  `user_id` BIGINT DEFAULT NULL COMMENT '发布者用户ID',
  `CategoryId` BIGINT DEFAULT NULL COMMENT '互助分类ID',
  `status_id` BIGINT DEFAULT NULL COMMENT '互助状态ID',
  `title` VARCHAR(200) DEFAULT NULL COMMENT '互助标题',
  `Price` DECIMAL(10,2) DEFAULT NULL COMMENT '赏金',
  `imageURL` VARCHAR(1000) DEFAULT NULL COMMENT '详情图片',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  `Description` TEXT DEFAULT NULL COMMENT '互助描述',
  `CreateTime` DATETIME DEFAULT NULL COMMENT '创建时间',
  `UpdateTime` DATETIME DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`shelp_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='校园互助表';

-- ----------------------------
-- 11. 轮播广告表
-- ----------------------------
DROP TABLE IF EXISTS `loop_advertisement`;
CREATE TABLE `loop_advertisement` (
  `id` BIGINT NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `loopAdvertiseName` VARCHAR(100) DEFAULT NULL COMMENT '轮播图备注/名称',
  `loopAdvertiseUrl` VARCHAR(500) DEFAULT NULL COMMENT '轮播图URL',
  `loopUniversity` VARCHAR(100) DEFAULT NULL COMMENT '所属学校',
  `commonLoop` VARCHAR(10) DEFAULT NULL COMMENT '通用轮播标志(未登录时显示)',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='轮播广告表';


-- ----------------------------
-- 12. 余额流水记录表
-- ----------------------------
DROP TABLE IF EXISTS `balance_record`;
CREATE TABLE `balance_record` (
  `record_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '流水ID',
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `type` VARCHAR(20) NOT NULL COMMENT '类型：充值/支付/退款/收入/提现',
  `amount` DOUBLE NOT NULL COMMENT '金额（正数）',
  `direction` TINYINT NOT NULL COMMENT '方向：1收入 -1支出',
  `balance_after` DOUBLE NOT NULL COMMENT '变动后余额',
  `order_code` VARCHAR(50) DEFAULT NULL COMMENT '关联订单/任务编号',
  `remark` VARCHAR(200) DEFAULT NULL COMMENT '备注说明',
  `create_time` DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
  PRIMARY KEY (`record_id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_create_time` (`create_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='余额流水记录表';


-- =============================================
-- 第二部分：RuoYi 管理系统基础表（管理员端必需）
-- 来源: RuoYi v3.8.7 标准初始化SQL
-- =============================================

-- ----------------------------
-- 13. 部门表
-- ----------------------------
DROP TABLE IF EXISTS `sys_dept`;
CREATE TABLE `sys_dept` (
  `dept_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '部门id',
  `parent_id` BIGINT DEFAULT 0 COMMENT '父部门id',
  `ancestors` VARCHAR(50) DEFAULT '' COMMENT '祖级列表',
  `dept_name` VARCHAR(30) DEFAULT '' COMMENT '部门名称',
  `order_num` INT DEFAULT 0 COMMENT '显示顺序',
  `leader` VARCHAR(20) DEFAULT NULL COMMENT '负责人',
  `phone` VARCHAR(11) DEFAULT NULL COMMENT '联系电话',
  `email` VARCHAR(50) DEFAULT NULL COMMENT '邮箱',
  `status` CHAR(1) DEFAULT '0' COMMENT '部门状态（0正常 1停用）',
  `del_flag` CHAR(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`dept_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200 DEFAULT CHARSET=utf8mb4 COMMENT='部门表';

INSERT INTO `sys_dept` VALUES
(100, 0, '0',       '若依科技', 0, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(101, 100, '0,100', '深圳总公司', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(102, 100, '0,100', '长沙分公司', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(103, 101, '0,100,101', '研发部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(104, 101, '0,100,101', '市场部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(105, 101, '0,100,101', '测试部门', 3, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(106, 101, '0,100,101', '财务部门', 4, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(107, 101, '0,100,101', '运维部门', 5, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(108, 102, '0,100,102', '市场部门', 1, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL),
(109, 102, '0,100,102', '财务部门', 2, '若依', '15888888888', 'ry@qq.com', '0', '0', 'admin', sysdate(), '', NULL);

-- ----------------------------
-- 14. 管理员用户信息表
-- ----------------------------
DROP TABLE IF EXISTS `sys_user`;
CREATE TABLE `sys_user` (
  `user_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '用户ID',
  `dept_id` BIGINT DEFAULT NULL COMMENT '部门ID',
  `user_name` VARCHAR(30) NOT NULL COMMENT '用户账号',
  `nick_name` VARCHAR(30) NOT NULL COMMENT '用户昵称',
  `user_type` VARCHAR(2) DEFAULT '00' COMMENT '用户类型（00系统用户）',
  `email` VARCHAR(50) DEFAULT '' COMMENT '用户邮箱',
  `phonenumber` VARCHAR(11) DEFAULT '' COMMENT '手机号码',
  `sex` CHAR(1) DEFAULT '0' COMMENT '用户性别（0男 1女 2未知）',
  `avatar` VARCHAR(100) DEFAULT '' COMMENT '头像地址',
  `password` VARCHAR(100) DEFAULT '' COMMENT '密码',
  `status` CHAR(1) DEFAULT '0' COMMENT '帐号状态（0正常 1停用）',
  `del_flag` CHAR(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `login_ip` VARCHAR(128) DEFAULT '' COMMENT '最后登录IP',
  `login_date` DATETIME DEFAULT NULL COMMENT '最后登录时间',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='管理员用户信息表';

INSERT INTO `sys_user` VALUES
(1, 103, 'admin', '若依', '00', 'ry@163.com', '15888888888', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', sysdate(), 'admin', sysdate(), '', NULL, '管理员'),
(2, 105, 'ry',    '若依', '00', 'ry@qq.com',  '15666666666', '1', '', '$2a$10$7JB720yubVSZvUI0rEqK/.VqGOZTH.ulu33dHOiBE8ByOhJIrdAu2', '0', '0', '127.0.0.1', sysdate(), 'admin', sysdate(), '', NULL, '测试员');

-- ----------------------------
-- 15. 角色信息表
-- ----------------------------
DROP TABLE IF EXISTS `sys_role`;
CREATE TABLE `sys_role` (
  `role_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '角色ID',
  `role_name` VARCHAR(30) NOT NULL COMMENT '角色名称',
  `role_key` VARCHAR(100) NOT NULL COMMENT '角色权限字符串',
  `role_sort` INT NOT NULL COMMENT '显示顺序',
  `data_scope` CHAR(1) DEFAULT '1' COMMENT '数据范围',
  `menu_check_strictly` TINYINT(1) DEFAULT 1 COMMENT '菜单树选择项是否关联显示',
  `dept_check_strictly` TINYINT(1) DEFAULT 1 COMMENT '部门树选择项是否关联显示',
  `status` CHAR(1) NOT NULL COMMENT '角色状态（0正常 1停用）',
  `del_flag` CHAR(1) DEFAULT '0' COMMENT '删除标志（0代表存在 2代表删除）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='角色信息表';

INSERT INTO `sys_role` VALUES
(1, '超级管理员', 'admin',  1, '1', 1, 1, '0', '0', 'admin', sysdate(), '', NULL, '超级管理员'),
(2, '普通角色',   'common', 2, '2', 1, 1, '0', '0', 'admin', sysdate(), '', NULL, '普通角色');

-- ----------------------------
-- 16. 菜单权限表
-- ----------------------------
DROP TABLE IF EXISTS `sys_menu`;
CREATE TABLE `sys_menu` (
  `menu_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '菜单ID',
  `menu_name` VARCHAR(50) NOT NULL COMMENT '菜单名称',
  `parent_id` BIGINT DEFAULT 0 COMMENT '父菜单ID',
  `order_num` INT DEFAULT 0 COMMENT '显示顺序',
  `path` VARCHAR(200) DEFAULT '' COMMENT '路由地址',
  `component` VARCHAR(255) DEFAULT NULL COMMENT '组件路径',
  `query` VARCHAR(255) DEFAULT NULL COMMENT '路由参数',
  `is_frame` INT DEFAULT 1 COMMENT '是否为外链（0是 1否）',
  `is_cache` INT DEFAULT 0 COMMENT '是否缓存（0缓存 1不缓存）',
  `menu_type` CHAR(1) DEFAULT '' COMMENT '菜单类型（M目录 C菜单 F按钮）',
  `visible` CHAR(1) DEFAULT '0' COMMENT '菜单状态（0显示 1隐藏）',
  `status` CHAR(1) DEFAULT '0' COMMENT '菜单状态（0正常 1停用）',
  `perms` VARCHAR(100) DEFAULT NULL COMMENT '权限标识',
  `icon` VARCHAR(100) DEFAULT '#' COMMENT '菜单图标',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT '' COMMENT '备注',
  PRIMARY KEY (`menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2000 DEFAULT CHARSET=utf8mb4 COMMENT='菜单权限表';

INSERT INTO `sys_menu` VALUES
-- =============================================
-- 业务菜单（一级目录 2000~2009，二级菜单 2010~2099，按钮 2100~）
-- =============================================

-- ===== 一级目录 =====
(2000, '用户管理',   0, 1, 'usermanage', NULL, '', 1, 0, 'M', '0', '0', '', 'peoples',    'admin', sysdate(), '', NULL, '用户管理目录'),
(2001, '高校管理',   0, 2, 'university', NULL, '', 1, 0, 'M', '0', '0', '', 'education',  'admin', sysdate(), '', NULL, '高校管理目录'),
(2002, '任务管理',   0, 3, 'task',       NULL, '', 1, 0, 'M', '0', '0', '', 'list',       'admin', sysdate(), '', NULL, '任务管理目录'),
(2003, '订单管理',   0, 4, 'orders',     NULL, '', 1, 0, 'M', '0', '0', '', 'shopping',   'admin', sysdate(), '', NULL, '订单管理目录'),
(2004, '校园互助',   0, 5, 'stuhelp',    NULL, '', 1, 0, 'M', '0', '0', '', 'star',       'admin', sysdate(), '', NULL, '校园互助目录'),
(2005, '地址管理',   0, 6, 'address',    NULL, '', 1, 0, 'M', '0', '0', '', 'location',   'admin', sysdate(), '', NULL, '地址管理目录'),
(2006, '轮播图管理', 0, 7, 'loop',       NULL, '', 1, 0, 'M', '0', '0', '', 'slider',     'admin', sysdate(), '', NULL, '轮播图管理目录'),
(2007, '业务配置',   0, 8, 'config',     NULL, '', 1, 0, 'M', '0', '0', '', 'tool',       'admin', sysdate(), '', NULL, '业务配置目录'),

-- ===== 用户管理 - 二级菜单 =====
(2010, '学生用户',   2000, 1, 'user',  'usermanage/user/index',  '', 1, 0, 'C', '0', '0', 'usermanage:user:list',  'user',    'admin', sysdate(), '', NULL, '学生用户菜单'),
(2011, '骑手管理',   2000, 2, 'rider', 'usermanage/rider/index', '', 1, 0, 'C', '0', '0', 'usermanage:rider:list', 'peoples', 'admin', sysdate(), '', NULL, '骑手管理菜单'),

-- ===== 高校管理 - 二级菜单 =====
(2020, '高校列表',   2001, 1, 'university', 'university/university/index', '', 1, 0, 'C', '0', '0', 'university:university:list', 'tree',     'admin', sysdate(), '', NULL, '高校列表菜单'),
(2021, '校区管理',   2001, 2, 'campus',     'university/campus/index',     '', 1, 0, 'C', '0', '0', 'university:campus:list',     'component','admin', sysdate(), '', NULL, '校区管理菜单'),

-- ===== 任务管理 - 二级菜单 =====
(2030, '全部任务',   2002, 1, 'all',          'task/all/index',          '', 1, 0, 'C', '0', '0', 'task:task:list', 'list',       'admin', sysdate(), '', NULL, '全部任务菜单'),
(2031, '任务列表',   2002, 2, 'task',         'task/task/index',         '', 1, 0, 'C', '0', '0', 'task:task:list', 'form',       'admin', sysdate(), '', NULL, '任务列表菜单'),
(2032, '代拿任务',   2002, 3, 'getDelivery',  'task/getDelivery/index',  '', 1, 0, 'C', '0', '0', 'task:task:list', 'download',   'admin', sysdate(), '', NULL, '代拿任务菜单'),
(2033, '代送任务',   2002, 4, 'sendDelivery', 'task/sendDelivery/index', '', 1, 0, 'C', '0', '0', 'task:task:list', 'upload',     'admin', sysdate(), '', NULL, '代送任务菜单'),
(2034, '跑腿任务',   2002, 5, 'run',          'task/run/index',          '', 1, 0, 'C', '0', '0', 'task:task:list', 'guide',      'admin', sysdate(), '', NULL, '跑腿任务菜单'),
(2035, '代购任务',   2002, 6, 'shop',         'task/shop/index',         '', 1, 0, 'C', '0', '0', 'task:task:list', 'shopping',   'admin', sysdate(), '', NULL, '代购任务菜单'),

-- ===== 订单管理 - 二级菜单 =====
(2040, '全部订单',   2003, 1, 'all',      'orders/all/index',      '', 1, 0, 'C', '0', '0', 'orders:orders:list', 'list',     'admin', sysdate(), '', NULL, '全部订单菜单'),
(2041, '订单列表',   2003, 2, 'orders',   'orders/orders/index',   '', 1, 0, 'C', '0', '0', 'orders:orders:list', 'form',     'admin', sysdate(), '', NULL, '订单列表菜单'),
(2042, '取快递订单', 2003, 3, 'qukuaidi', 'orders/qukuaidi/index', '', 1, 0, 'C', '0', '0', 'orders:orders:list', 'download', 'admin', sysdate(), '', NULL, '取快递订单菜单'),
(2043, '跑腿订单',   2003, 4, 'run',      'orders/run/index',      '', 1, 0, 'C', '0', '0', 'orders:orders:list', 'guide',    'admin', sysdate(), '', NULL, '跑腿订单菜单'),
(2044, '代购订单',   2003, 5, 'shop',     'orders/shop/index',     '', 1, 0, 'C', '0', '0', 'orders:orders:list', 'shopping', 'admin', sysdate(), '', NULL, '代购订单菜单'),

-- ===== 校园互助 - 二级菜单 =====
(2050, '互助列表',   2004, 1, 'stuhelp', 'stuhelp/stuhelp/index', '', 1, 0, 'C', '0', '0', 'stuhelp:stuhelp:list', 'star', 'admin', sysdate(), '', NULL, '互助列表菜单'),

-- ===== 地址管理 - 二级菜单 =====
(2060, '地址列表',   2005, 1, 'address', 'address/address/index', '', 1, 0, 'C', '0', '0', 'address:address:list', 'location', 'admin', sysdate(), '', NULL, '地址列表菜单'),

-- ===== 轮播图管理 - 二级菜单 =====
(2070, '轮播图列表', 2006, 1, 'advertisement', 'loop/advertisement/index', '', 1, 0, 'C', '0', '0', 'loop:advertisement:list', 'slider', 'admin', sysdate(), '', NULL, '轮播图列表菜单'),

-- ===== 业务配置 - 二级菜单 =====
(2080, '任务分类',   2007, 1, 'categories', 'config/categories/index', '', 1, 0, 'C', '0', '0', 'config:categories:list', 'cascader', 'admin', sysdate(), '', NULL, '任务分类菜单'),
(2081, '任务状态',   2007, 2, 'status',     'config/status/index',     '', 1, 0, 'C', '0', '0', 'config:status:list',     'switch',   'admin', sysdate(), '', NULL, '任务状态菜单'),

-- ===== 按钮权限（F类型） =====
-- 学生用户按钮
(2100, '学生用户查询', 2010, 1, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:user:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2101, '学生用户新增', 2010, 2, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:user:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2102, '学生用户修改', 2010, 3, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:user:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2103, '学生用户删除', 2010, 4, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:user:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2104, '学生用户导出', 2010, 5, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:user:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 骑手管理按钮
(2110, '骑手查询', 2011, 1, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:rider:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2111, '骑手新增', 2011, 2, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:rider:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2112, '骑手修改', 2011, 3, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:rider:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2113, '骑手删除', 2011, 4, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:rider:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2114, '骑手导出', 2011, 5, '', '', '', 1, 0, 'F', '0', '0', 'usermanage:rider:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 高校管理按钮
(2120, '高校查询', 2020, 1, '', '', '', 1, 0, 'F', '0', '0', 'university:university:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2121, '高校新增', 2020, 2, '', '', '', 1, 0, 'F', '0', '0', 'university:university:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2122, '高校修改', 2020, 3, '', '', '', 1, 0, 'F', '0', '0', 'university:university:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2123, '高校删除', 2020, 4, '', '', '', 1, 0, 'F', '0', '0', 'university:university:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2124, '高校导出', 2020, 5, '', '', '', 1, 0, 'F', '0', '0', 'university:university:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 校区管理按钮
(2130, '校区查询', 2021, 1, '', '', '', 1, 0, 'F', '0', '0', 'university:campus:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2131, '校区新增', 2021, 2, '', '', '', 1, 0, 'F', '0', '0', 'university:campus:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2132, '校区修改', 2021, 3, '', '', '', 1, 0, 'F', '0', '0', 'university:campus:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2133, '校区删除', 2021, 4, '', '', '', 1, 0, 'F', '0', '0', 'university:campus:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2134, '校区导出', 2021, 5, '', '', '', 1, 0, 'F', '0', '0', 'university:campus:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 任务管理按钮
(2140, '任务查询', 2031, 1, '', '', '', 1, 0, 'F', '0', '0', 'task:task:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2141, '任务新增', 2031, 2, '', '', '', 1, 0, 'F', '0', '0', 'task:task:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2142, '任务修改', 2031, 3, '', '', '', 1, 0, 'F', '0', '0', 'task:task:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2143, '任务删除', 2031, 4, '', '', '', 1, 0, 'F', '0', '0', 'task:task:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2144, '任务导出', 2031, 5, '', '', '', 1, 0, 'F', '0', '0', 'task:task:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 订单管理按钮
(2150, '订单查询', 2041, 1, '', '', '', 1, 0, 'F', '0', '0', 'orders:orders:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2151, '订单新增', 2041, 2, '', '', '', 1, 0, 'F', '0', '0', 'orders:orders:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2152, '订单修改', 2041, 3, '', '', '', 1, 0, 'F', '0', '0', 'orders:orders:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2153, '订单删除', 2041, 4, '', '', '', 1, 0, 'F', '0', '0', 'orders:orders:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2154, '订单导出', 2041, 5, '', '', '', 1, 0, 'F', '0', '0', 'orders:orders:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 校园互助按钮
(2160, '互助查询', 2050, 1, '', '', '', 1, 0, 'F', '0', '0', 'stuhelp:stuhelp:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2161, '互助新增', 2050, 2, '', '', '', 1, 0, 'F', '0', '0', 'stuhelp:stuhelp:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2162, '互助修改', 2050, 3, '', '', '', 1, 0, 'F', '0', '0', 'stuhelp:stuhelp:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2163, '互助删除', 2050, 4, '', '', '', 1, 0, 'F', '0', '0', 'stuhelp:stuhelp:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2164, '互助导出', 2050, 5, '', '', '', 1, 0, 'F', '0', '0', 'stuhelp:stuhelp:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 地址管理按钮
(2170, '地址查询', 2060, 1, '', '', '', 1, 0, 'F', '0', '0', 'address:address:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2171, '地址新增', 2060, 2, '', '', '', 1, 0, 'F', '0', '0', 'address:address:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2172, '地址修改', 2060, 3, '', '', '', 1, 0, 'F', '0', '0', 'address:address:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2173, '地址删除', 2060, 4, '', '', '', 1, 0, 'F', '0', '0', 'address:address:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2174, '地址导出', 2060, 5, '', '', '', 1, 0, 'F', '0', '0', 'address:address:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 轮播图按钮
(2180, '轮播图查询', 2070, 1, '', '', '', 1, 0, 'F', '0', '0', 'loop:advertisement:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2181, '轮播图新增', 2070, 2, '', '', '', 1, 0, 'F', '0', '0', 'loop:advertisement:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2182, '轮播图修改', 2070, 3, '', '', '', 1, 0, 'F', '0', '0', 'loop:advertisement:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2183, '轮播图删除', 2070, 4, '', '', '', 1, 0, 'F', '0', '0', 'loop:advertisement:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2184, '轮播图导出', 2070, 5, '', '', '', 1, 0, 'F', '0', '0', 'loop:advertisement:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 任务分类按钮
(2190, '分类查询', 2080, 1, '', '', '', 1, 0, 'F', '0', '0', 'config:categories:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2191, '分类新增', 2080, 2, '', '', '', 1, 0, 'F', '0', '0', 'config:categories:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2192, '分类修改', 2080, 3, '', '', '', 1, 0, 'F', '0', '0', 'config:categories:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2193, '分类删除', 2080, 4, '', '', '', 1, 0, 'F', '0', '0', 'config:categories:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2194, '分类导出', 2080, 5, '', '', '', 1, 0, 'F', '0', '0', 'config:categories:export', '#', 'admin', sysdate(), '', NULL, ''),
-- 任务状态按钮
(2200, '状态查询', 2081, 1, '', '', '', 1, 0, 'F', '0', '0', 'config:status:query',  '#', 'admin', sysdate(), '', NULL, ''),
(2201, '状态新增', 2081, 2, '', '', '', 1, 0, 'F', '0', '0', 'config:status:add',    '#', 'admin', sysdate(), '', NULL, ''),
(2202, '状态修改', 2081, 3, '', '', '', 1, 0, 'F', '0', '0', 'config:status:edit',   '#', 'admin', sysdate(), '', NULL, ''),
(2203, '状态删除', 2081, 4, '', '', '', 1, 0, 'F', '0', '0', 'config:status:remove', '#', 'admin', sysdate(), '', NULL, ''),
(2204, '状态导出', 2081, 5, '', '', '', 1, 0, 'F', '0', '0', 'config:status:export', '#', 'admin', sysdate(), '', NULL, '');

-- ----------------------------
-- 17. 用户和角色关联表
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_role`;
CREATE TABLE `sys_user_role` (
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `role_id` BIGINT NOT NULL COMMENT '角色ID',
  PRIMARY KEY (`user_id`,`role_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户和角色关联表';

INSERT INTO `sys_user_role` VALUES (1, 1), (2, 2);

-- ----------------------------
-- 18. 角色和菜单关联表
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_menu`;
CREATE TABLE `sys_role_menu` (
  `role_id` BIGINT NOT NULL COMMENT '角色ID',
  `menu_id` BIGINT NOT NULL COMMENT '菜单ID',
  PRIMARY KEY (`role_id`,`menu_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色和菜单关联表';

INSERT INTO `sys_role_menu` VALUES
-- 业务目录
(2, 2000),(2, 2001),(2, 2002),(2, 2003),(2, 2004),(2, 2005),(2, 2006),(2, 2007),
-- 业务菜单
(2, 2010),(2, 2011),(2, 2020),(2, 2021),
(2, 2030),(2, 2031),(2, 2032),(2, 2033),(2, 2034),(2, 2035),
(2, 2040),(2, 2041),(2, 2042),(2, 2043),(2, 2044),
(2, 2050),(2, 2060),(2, 2070),(2, 2080),(2, 2081),
-- 业务按钮权限
(2, 2100),(2, 2101),(2, 2102),(2, 2103),(2, 2104),
(2, 2110),(2, 2111),(2, 2112),(2, 2113),(2, 2114),
(2, 2120),(2, 2121),(2, 2122),(2, 2123),(2, 2124),
(2, 2130),(2, 2131),(2, 2132),(2, 2133),(2, 2134),
(2, 2140),(2, 2141),(2, 2142),(2, 2143),(2, 2144),
(2, 2150),(2, 2151),(2, 2152),(2, 2153),(2, 2154),
(2, 2160),(2, 2161),(2, 2162),(2, 2163),(2, 2164),
(2, 2170),(2, 2171),(2, 2172),(2, 2173),(2, 2174),
(2, 2180),(2, 2181),(2, 2182),(2, 2183),(2, 2184),
(2, 2190),(2, 2191),(2, 2192),(2, 2193),(2, 2194),
(2, 2200),(2, 2201),(2, 2202),(2, 2203),(2, 2204);

-- ----------------------------
-- 19. 角色和部门关联表
-- ----------------------------
DROP TABLE IF EXISTS `sys_role_dept`;
CREATE TABLE `sys_role_dept` (
  `role_id` BIGINT NOT NULL COMMENT '角色ID',
  `dept_id` BIGINT NOT NULL COMMENT '部门ID',
  PRIMARY KEY (`role_id`,`dept_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='角色和部门关联表';

-- ----------------------------
-- 20. 岗位信息表
-- ----------------------------
DROP TABLE IF EXISTS `sys_post`;
CREATE TABLE `sys_post` (
  `post_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '岗位ID',
  `post_code` VARCHAR(64) NOT NULL COMMENT '岗位编码',
  `post_name` VARCHAR(50) NOT NULL COMMENT '岗位名称',
  `post_sort` INT NOT NULL COMMENT '显示顺序',
  `status` CHAR(1) NOT NULL COMMENT '状态（0正常 1停用）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`post_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COMMENT='岗位信息表';

INSERT INTO `sys_post` VALUES
(1, 'ceo',  '董事长',   1, '0', 'admin', sysdate(), '', NULL, ''),
(2, 'se',   '项目经理', 2, '0', 'admin', sysdate(), '', NULL, ''),
(3, 'hr',   '人力资源', 3, '0', 'admin', sysdate(), '', NULL, ''),
(4, 'user', '普通员工', 4, '0', 'admin', sysdate(), '', NULL, '');

-- ----------------------------
-- 21. 用户与岗位关联表
-- ----------------------------
DROP TABLE IF EXISTS `sys_user_post`;
CREATE TABLE `sys_user_post` (
  `user_id` BIGINT NOT NULL COMMENT '用户ID',
  `post_id` BIGINT NOT NULL COMMENT '岗位ID',
  PRIMARY KEY (`user_id`,`post_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户与岗位关联表';

INSERT INTO `sys_user_post` VALUES (1, 1), (2, 2);

-- ----------------------------
-- 22. 操作日志记录
-- ----------------------------
DROP TABLE IF EXISTS `sys_oper_log`;
CREATE TABLE `sys_oper_log` (
  `oper_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '日志主键',
  `title` VARCHAR(50) DEFAULT '' COMMENT '模块标题',
  `business_type` INT DEFAULT 0 COMMENT '业务类型',
  `method` VARCHAR(100) DEFAULT '' COMMENT '方法名称',
  `request_method` VARCHAR(10) DEFAULT '' COMMENT '请求方式',
  `operator_type` INT DEFAULT 0 COMMENT '操作类别',
  `oper_name` VARCHAR(50) DEFAULT '' COMMENT '操作人员',
  `dept_name` VARCHAR(50) DEFAULT '' COMMENT '部门名称',
  `oper_url` VARCHAR(255) DEFAULT '' COMMENT '请求URL',
  `oper_ip` VARCHAR(128) DEFAULT '' COMMENT '主机地址',
  `oper_location` VARCHAR(255) DEFAULT '' COMMENT '操作地点',
  `oper_param` VARCHAR(2000) DEFAULT '' COMMENT '请求参数',
  `json_result` VARCHAR(2000) DEFAULT '' COMMENT '返回参数',
  `status` INT DEFAULT 0 COMMENT '操作状态（0正常 1异常）',
  `error_msg` VARCHAR(2000) DEFAULT '' COMMENT '错误消息',
  `oper_time` DATETIME DEFAULT NULL COMMENT '操作时间',
  `cost_time` BIGINT DEFAULT 0 COMMENT '消耗时间',
  PRIMARY KEY (`oper_id`),
  KEY `idx_sys_oper_log_bt` (`business_type`),
  KEY `idx_sys_oper_log_s` (`status`),
  KEY `idx_sys_oper_log_ot` (`oper_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='操作日志记录';

-- ----------------------------
-- 23. 字典类型表
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_type`;
CREATE TABLE `sys_dict_type` (
  `dict_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '字典主键',
  `dict_name` VARCHAR(100) DEFAULT '' COMMENT '字典名称',
  `dict_type` VARCHAR(100) DEFAULT '' COMMENT '字典类型',
  `status` CHAR(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_id`),
  UNIQUE KEY `dict_type` (`dict_type`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='字典类型表';

INSERT INTO `sys_dict_type` VALUES
(1,  '用户性别', 'sys_user_sex',       '0', 'admin', sysdate(), '', NULL, '用户性别列表'),
(2,  '菜单状态', 'sys_show_hide',      '0', 'admin', sysdate(), '', NULL, '菜单状态列表'),
(3,  '系统开关', 'sys_normal_disable', '0', 'admin', sysdate(), '', NULL, '系统开关列表'),
(4,  '任务状态', 'sys_job_status',     '0', 'admin', sysdate(), '', NULL, '任务状态列表'),
(5,  '任务分组', 'sys_job_group',      '0', 'admin', sysdate(), '', NULL, '任务分组列表'),
(6,  '系统是否', 'sys_yes_no',         '0', 'admin', sysdate(), '', NULL, '系统是否列表'),
(7,  '通知类型', 'sys_notice_type',    '0', 'admin', sysdate(), '', NULL, '通知类型列表'),
(8,  '通知状态', 'sys_notice_status',  '0', 'admin', sysdate(), '', NULL, '通知状态列表'),
(9,  '操作类型', 'sys_oper_type',      '0', 'admin', sysdate(), '', NULL, '操作类型列表'),
(10, '系统状态', 'sys_common_status',  '0', 'admin', sysdate(), '', NULL, '登录状态列表');

-- ----------------------------
-- 24. 字典数据表
-- ----------------------------
DROP TABLE IF EXISTS `sys_dict_data`;
CREATE TABLE `sys_dict_data` (
  `dict_code` BIGINT NOT NULL AUTO_INCREMENT COMMENT '字典编码',
  `dict_sort` INT DEFAULT 0 COMMENT '字典排序',
  `dict_label` VARCHAR(100) DEFAULT '' COMMENT '字典标签',
  `dict_value` VARCHAR(100) DEFAULT '' COMMENT '字典键值',
  `dict_type` VARCHAR(100) DEFAULT '' COMMENT '字典类型',
  `css_class` VARCHAR(100) DEFAULT NULL COMMENT '样式属性',
  `list_class` VARCHAR(100) DEFAULT NULL COMMENT '表格回显样式',
  `is_default` CHAR(1) DEFAULT 'N' COMMENT '是否默认（Y是 N否）',
  `status` CHAR(1) DEFAULT '0' COMMENT '状态（0正常 1停用）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`dict_code`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='字典数据表';

INSERT INTO `sys_dict_data` VALUES
(1,  1, '男',       '0', 'sys_user_sex',       '', '',        'Y', '0', 'admin', sysdate(), '', NULL, '性别男'),
(2,  2, '女',       '1', 'sys_user_sex',       '', '',        'N', '0', 'admin', sysdate(), '', NULL, '性别女'),
(3,  3, '未知',     '2', 'sys_user_sex',       '', '',        'N', '0', 'admin', sysdate(), '', NULL, '性别未知'),
(4,  1, '显示',     '0', 'sys_show_hide',      '', 'primary', 'Y', '0', 'admin', sysdate(), '', NULL, '显示菜单'),
(5,  2, '隐藏',     '1', 'sys_show_hide',      '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '隐藏菜单'),
(6,  1, '正常',     '0', 'sys_normal_disable', '', 'primary', 'Y', '0', 'admin', sysdate(), '', NULL, '正常状态'),
(7,  2, '停用',     '1', 'sys_normal_disable', '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '停用状态'),
(8,  1, '正常',     '0', 'sys_job_status',     '', 'primary', 'Y', '0', 'admin', sysdate(), '', NULL, '正常状态'),
(9,  2, '暂停',     '1', 'sys_job_status',     '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '停用状态'),
(10, 1, '默认',     'DEFAULT', 'sys_job_group', '', '',       'Y', '0', 'admin', sysdate(), '', NULL, '默认分组'),
(11, 2, '系统',     'SYSTEM',  'sys_job_group', '', '',       'N', '0', 'admin', sysdate(), '', NULL, '系统分组'),
(12, 1, '是',       'Y', 'sys_yes_no',         '', 'primary', 'Y', '0', 'admin', sysdate(), '', NULL, '系统默认是'),
(13, 2, '否',       'N', 'sys_yes_no',         '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '系统默认否'),
(14, 1, '通知',     '1', 'sys_notice_type',    '', 'warning', 'Y', '0', 'admin', sysdate(), '', NULL, '通知'),
(15, 2, '公告',     '2', 'sys_notice_type',    '', 'success', 'N', '0', 'admin', sysdate(), '', NULL, '公告'),
(16, 1, '正常',     '0', 'sys_notice_status',  '', 'primary', 'Y', '0', 'admin', sysdate(), '', NULL, '正常状态'),
(17, 2, '关闭',     '1', 'sys_notice_status',  '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '关闭状态'),
(18, 99,'其他',     '0', 'sys_oper_type',      '', 'info',    'N', '0', 'admin', sysdate(), '', NULL, '其他操作'),
(19, 1, '新增',     '1', 'sys_oper_type',      '', 'info',    'N', '0', 'admin', sysdate(), '', NULL, '新增操作'),
(20, 2, '修改',     '2', 'sys_oper_type',      '', 'info',    'N', '0', 'admin', sysdate(), '', NULL, '修改操作'),
(21, 3, '删除',     '3', 'sys_oper_type',      '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '删除操作'),
(22, 4, '授权',     '4', 'sys_oper_type',      '', 'primary', 'N', '0', 'admin', sysdate(), '', NULL, '授权操作'),
(23, 5, '导出',     '5', 'sys_oper_type',      '', 'warning', 'N', '0', 'admin', sysdate(), '', NULL, '导出操作'),
(24, 6, '导入',     '6', 'sys_oper_type',      '', 'warning', 'N', '0', 'admin', sysdate(), '', NULL, '导入操作'),
(25, 7, '强退',     '7', 'sys_oper_type',      '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '强退操作'),
(26, 8, '生成代码', '8', 'sys_oper_type',      '', 'warning', 'N', '0', 'admin', sysdate(), '', NULL, '生成操作'),
(27, 9, '清空数据', '9', 'sys_oper_type',      '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '清空操作'),
(28, 1, '成功',     '0', 'sys_common_status',  '', 'primary', 'N', '0', 'admin', sysdate(), '', NULL, '正常状态'),
(29, 2, '失败',     '1', 'sys_common_status',  '', 'danger',  'N', '0', 'admin', sysdate(), '', NULL, '停用状态');

-- ----------------------------
-- 25. 参数配置表
-- ----------------------------
DROP TABLE IF EXISTS `sys_config`;
CREATE TABLE `sys_config` (
  `config_id` INT NOT NULL AUTO_INCREMENT COMMENT '参数主键',
  `config_name` VARCHAR(100) DEFAULT '' COMMENT '参数名称',
  `config_key` VARCHAR(100) DEFAULT '' COMMENT '参数键名',
  `config_value` VARCHAR(500) DEFAULT '' COMMENT '参数键值',
  `config_type` CHAR(1) DEFAULT 'N' COMMENT '系统内置（Y是 N否）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`config_id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='参数配置表';

INSERT INTO `sys_config` VALUES
(1, '主框架页-默认皮肤样式名称',     'sys.index.skinName',         'skin-blue',  'Y', 'admin', sysdate(), '', NULL, '蓝色 able skin-blue、绿色 able skin-green、紫色 able skin-purple、红色 able skin-red、黄色 able skin-yellow'),
(2, '用户管理-账号初始密码',         'sys.user.initPassword',       '123456',     'Y', 'admin', sysdate(), '', NULL, '初始化密码 123456'),
(3, '主框架页-侧边栏主题',           'sys.index.sideTheme',         'theme-dark', 'Y', 'admin', sysdate(), '', NULL, 'dark/light'),
(4, '账号自助-验证码开关',           'sys.account.captchaEnabled',   'true',       'Y', 'admin', sysdate(), '', NULL, 'true/false'),
(5, '账号自助-是否开启用户注册功能',  'sys.account.registerUser',     'false',      'Y', 'admin', sysdate(), '', NULL, 'true/false');

-- ----------------------------
-- 26. 系统访问记录
-- ----------------------------
DROP TABLE IF EXISTS `sys_logininfor`;
CREATE TABLE `sys_logininfor` (
  `info_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '访问ID',
  `user_name` VARCHAR(50) DEFAULT '' COMMENT '用户账号',
  `ipaddr` VARCHAR(128) DEFAULT '' COMMENT '登录IP地址',
  `login_location` VARCHAR(255) DEFAULT '' COMMENT '登录地点',
  `browser` VARCHAR(50) DEFAULT '' COMMENT '浏览器类型',
  `os` VARCHAR(50) DEFAULT '' COMMENT '操作系统',
  `status` CHAR(1) DEFAULT '0' COMMENT '登录状态（0成功 1失败）',
  `msg` VARCHAR(255) DEFAULT '' COMMENT '提示消息',
  `login_time` DATETIME DEFAULT NULL COMMENT '访问时间',
  PRIMARY KEY (`info_id`),
  KEY `idx_sys_logininfor_s` (`status`),
  KEY `idx_sys_logininfor_lt` (`login_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='系统访问记录';

-- ----------------------------
-- 27. 通知公告表
-- ----------------------------
DROP TABLE IF EXISTS `sys_notice`;
CREATE TABLE `sys_notice` (
  `notice_id` INT NOT NULL AUTO_INCREMENT COMMENT '公告ID',
  `notice_title` VARCHAR(50) NOT NULL COMMENT '公告标题',
  `notice_type` CHAR(1) NOT NULL COMMENT '公告类型（1通知 2公告）',
  `notice_content` LONGBLOB DEFAULT NULL COMMENT '公告内容',
  `status` CHAR(1) DEFAULT '0' COMMENT '公告状态（0正常 1关闭）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(255) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`notice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COMMENT='通知公告表';

INSERT INTO `sys_notice` VALUES
(1, '温馨提醒：新版本发布啦', '2', NULL, '0', 'admin', sysdate(), '', NULL, '管理员'),
(2, '维护通知：系统凌晨维护', '1', NULL, '0', 'admin', sysdate(), '', NULL, '管理员');

-- ----------------------------
-- 28. 定时任务调度表
-- ----------------------------
DROP TABLE IF EXISTS `sys_job`;
CREATE TABLE `sys_job` (
  `job_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '任务ID',
  `job_name` VARCHAR(64) NOT NULL DEFAULT '' COMMENT '任务名称',
  `job_group` VARCHAR(64) NOT NULL DEFAULT 'DEFAULT' COMMENT '任务组名',
  `invoke_target` VARCHAR(500) NOT NULL COMMENT '调用目标字符串',
  `cron_expression` VARCHAR(255) DEFAULT '' COMMENT 'cron执行表达式',
  `misfire_policy` VARCHAR(20) DEFAULT '3' COMMENT '计划执行错误策略',
  `concurrent` CHAR(1) DEFAULT '1' COMMENT '是否并发执行（0允许 1禁止）',
  `status` CHAR(1) DEFAULT '0' COMMENT '状态（0正常 1暂停）',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT '' COMMENT '备注信息',
  PRIMARY KEY (`job_id`,`job_name`,`job_group`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb4 COMMENT='定时任务调度表';

INSERT INTO `sys_job` VALUES
(1, '系统默认（无参）', 'DEFAULT', 'ryTask.ryNoParams',        '0/10 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', NULL, ''),
(2, '系统默认（有参）', 'DEFAULT', 'ryTask.ryParams(\'ry\')',  '0/15 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', NULL, ''),
(3, '系统默认（多参）', 'DEFAULT', 'ryTask.ryMultipleParams(\'ry\', true, 2000L, 316.50D, 100)', '0/20 * * * * ?', '3', '1', '1', 'admin', sysdate(), '', NULL, '');

-- ----------------------------
-- 29. 定时任务调度日志表
-- ----------------------------
DROP TABLE IF EXISTS `sys_job_log`;
CREATE TABLE `sys_job_log` (
  `job_log_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '任务日志ID',
  `job_name` VARCHAR(64) NOT NULL COMMENT '任务名称',
  `job_group` VARCHAR(64) NOT NULL COMMENT '任务组名',
  `invoke_target` VARCHAR(500) NOT NULL COMMENT '调用目标字符串',
  `job_message` VARCHAR(500) DEFAULT NULL COMMENT '日志信息',
  `status` CHAR(1) DEFAULT '0' COMMENT '执行状态（0正常 1失败）',
  `exception_info` VARCHAR(2000) DEFAULT '' COMMENT '异常信息',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`job_log_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='定时任务调度日志表';

-- ----------------------------
-- 30. 代码生成业务表
-- ----------------------------
DROP TABLE IF EXISTS `gen_table`;
CREATE TABLE `gen_table` (
  `table_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_name` VARCHAR(200) DEFAULT '' COMMENT '表名称',
  `table_comment` VARCHAR(500) DEFAULT '' COMMENT '表描述',
  `sub_table_name` VARCHAR(64) DEFAULT NULL COMMENT '关联子表的表名',
  `sub_table_fk_name` VARCHAR(64) DEFAULT NULL COMMENT '子表关联的外键名',
  `class_name` VARCHAR(100) DEFAULT '' COMMENT '实体类名称',
  `tpl_category` VARCHAR(200) DEFAULT 'crud' COMMENT '使用的模板',
  `package_name` VARCHAR(100) DEFAULT NULL COMMENT '生成包路径',
  `module_name` VARCHAR(30) DEFAULT NULL COMMENT '生成模块名',
  `business_name` VARCHAR(30) DEFAULT NULL COMMENT '生成业务名',
  `function_name` VARCHAR(50) DEFAULT NULL COMMENT '生成功能名',
  `function_author` VARCHAR(50) DEFAULT NULL COMMENT '生成功能作者',
  `gen_type` CHAR(1) DEFAULT '0' COMMENT '生成代码方式',
  `gen_path` VARCHAR(200) DEFAULT '/' COMMENT '生成路径',
  `options` VARCHAR(1000) DEFAULT NULL COMMENT '其他生成选项',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  `remark` VARCHAR(500) DEFAULT NULL COMMENT '备注',
  PRIMARY KEY (`table_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='代码生成业务表';

-- ----------------------------
-- 31. 代码生成业务表字段
-- ----------------------------
DROP TABLE IF EXISTS `gen_table_column`;
CREATE TABLE `gen_table_column` (
  `column_id` BIGINT NOT NULL AUTO_INCREMENT COMMENT '编号',
  `table_id` BIGINT DEFAULT NULL COMMENT '归属表编号',
  `column_name` VARCHAR(200) DEFAULT NULL COMMENT '列名称',
  `column_comment` VARCHAR(500) DEFAULT NULL COMMENT '列描述',
  `column_type` VARCHAR(100) DEFAULT NULL COMMENT '列类型',
  `java_type` VARCHAR(500) DEFAULT NULL COMMENT 'JAVA类型',
  `java_field` VARCHAR(200) DEFAULT NULL COMMENT 'JAVA字段名',
  `is_pk` CHAR(1) DEFAULT NULL COMMENT '是否主键（1是）',
  `is_increment` CHAR(1) DEFAULT NULL COMMENT '是否自增（1是）',
  `is_required` CHAR(1) DEFAULT NULL COMMENT '是否必填（1是）',
  `is_insert` CHAR(1) DEFAULT NULL COMMENT '是否为插入字段（1是）',
  `is_edit` CHAR(1) DEFAULT NULL COMMENT '是否编辑字段（1是）',
  `is_list` CHAR(1) DEFAULT NULL COMMENT '是否列表字段（1是）',
  `is_query` CHAR(1) DEFAULT NULL COMMENT '是否查询字段（1是）',
  `query_type` VARCHAR(200) DEFAULT 'EQ' COMMENT '查询方式',
  `html_type` VARCHAR(200) DEFAULT NULL COMMENT '显示类型',
  `dict_type` VARCHAR(200) DEFAULT '' COMMENT '字典类型',
  `sort` INT DEFAULT NULL COMMENT '排序',
  `create_by` VARCHAR(64) DEFAULT '' COMMENT '创建者',
  `create_time` DATETIME DEFAULT NULL COMMENT '创建时间',
  `update_by` VARCHAR(64) DEFAULT '' COMMENT '更新者',
  `update_time` DATETIME DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`column_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='代码生成业务表字段';

-- ----------------------------
-- QRTZ Quartz 相关表（RuoYi定时任务依赖）
-- ----------------------------
DROP TABLE IF EXISTS `QRTZ_JOB_DETAILS`;
CREATE TABLE `QRTZ_JOB_DETAILS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `job_name` VARCHAR(200) NOT NULL,
  `job_group` VARCHAR(200) NOT NULL,
  `description` VARCHAR(250) NULL,
  `job_class_name` VARCHAR(250) NOT NULL,
  `is_durable` VARCHAR(1) NOT NULL,
  `is_nonconcurrent` VARCHAR(1) NOT NULL,
  `is_update_data` VARCHAR(1) NOT NULL,
  `requests_recovery` VARCHAR(1) NOT NULL,
  `job_data` BLOB NULL,
  PRIMARY KEY (`sched_name`,`job_name`,`job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_TRIGGERS`;
CREATE TABLE `QRTZ_TRIGGERS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `trigger_name` VARCHAR(200) NOT NULL,
  `trigger_group` VARCHAR(200) NOT NULL,
  `job_name` VARCHAR(200) NOT NULL,
  `job_group` VARCHAR(200) NOT NULL,
  `description` VARCHAR(250) NULL,
  `next_fire_time` BIGINT(13) NULL,
  `prev_fire_time` BIGINT(13) NULL,
  `priority` INTEGER NULL,
  `trigger_state` VARCHAR(16) NOT NULL,
  `trigger_type` VARCHAR(8) NOT NULL,
  `start_time` BIGINT(13) NOT NULL,
  `end_time` BIGINT(13) NULL,
  `calendar_name` VARCHAR(200) NULL,
  `misfire_instr` SMALLINT(2) NULL,
  `job_data` BLOB NULL,
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`,`job_name`,`job_group`) REFERENCES `QRTZ_JOB_DETAILS`(`sched_name`,`job_name`,`job_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_SIMPLE_TRIGGERS`;
CREATE TABLE `QRTZ_SIMPLE_TRIGGERS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `trigger_name` VARCHAR(200) NOT NULL,
  `trigger_group` VARCHAR(200) NOT NULL,
  `repeat_count` BIGINT(7) NOT NULL,
  `repeat_interval` BIGINT(12) NOT NULL,
  `times_triggered` BIGINT(10) NOT NULL,
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_SIMPLE_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`,`trigger_name`,`trigger_group`) REFERENCES `QRTZ_TRIGGERS`(`sched_name`,`trigger_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_CRON_TRIGGERS`;
CREATE TABLE `QRTZ_CRON_TRIGGERS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `trigger_name` VARCHAR(200) NOT NULL,
  `trigger_group` VARCHAR(200) NOT NULL,
  `cron_expression` VARCHAR(200) NOT NULL,
  `time_zone_id` VARCHAR(80),
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_CRON_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`,`trigger_name`,`trigger_group`) REFERENCES `QRTZ_TRIGGERS`(`sched_name`,`trigger_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_BLOB_TRIGGERS`;
CREATE TABLE `QRTZ_BLOB_TRIGGERS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `trigger_name` VARCHAR(200) NOT NULL,
  `trigger_group` VARCHAR(200) NOT NULL,
  `blob_data` BLOB NULL,
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_BLOB_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`,`trigger_name`,`trigger_group`) REFERENCES `QRTZ_TRIGGERS`(`sched_name`,`trigger_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_CALENDARS`;
CREATE TABLE `QRTZ_CALENDARS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `calendar_name` VARCHAR(200) NOT NULL,
  `calendar` BLOB NOT NULL,
  PRIMARY KEY (`sched_name`,`calendar_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_PAUSED_TRIGGER_GRPS`;
CREATE TABLE `QRTZ_PAUSED_TRIGGER_GRPS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `trigger_group` VARCHAR(200) NOT NULL,
  PRIMARY KEY (`sched_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_FIRED_TRIGGERS`;
CREATE TABLE `QRTZ_FIRED_TRIGGERS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `entry_id` VARCHAR(95) NOT NULL,
  `trigger_name` VARCHAR(200) NOT NULL,
  `trigger_group` VARCHAR(200) NOT NULL,
  `instance_name` VARCHAR(200) NOT NULL,
  `fired_time` BIGINT(13) NOT NULL,
  `sched_time` BIGINT(13) NOT NULL,
  `priority` INTEGER NOT NULL,
  `state` VARCHAR(16) NOT NULL,
  `job_name` VARCHAR(200) NULL,
  `job_group` VARCHAR(200) NULL,
  `is_nonconcurrent` VARCHAR(1) NULL,
  `requests_recovery` VARCHAR(1) NULL,
  PRIMARY KEY (`sched_name`,`entry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_SCHEDULER_STATE`;
CREATE TABLE `QRTZ_SCHEDULER_STATE` (
  `sched_name` VARCHAR(120) NOT NULL,
  `instance_name` VARCHAR(200) NOT NULL,
  `last_checkin_time` BIGINT(13) NOT NULL,
  `checkin_interval` BIGINT(13) NOT NULL,
  PRIMARY KEY (`sched_name`,`instance_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_LOCKS`;
CREATE TABLE `QRTZ_LOCKS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `lock_name` VARCHAR(40) NOT NULL,
  PRIMARY KEY (`sched_name`,`lock_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `QRTZ_SIMPROP_TRIGGERS`;
CREATE TABLE `QRTZ_SIMPROP_TRIGGERS` (
  `sched_name` VARCHAR(120) NOT NULL,
  `trigger_name` VARCHAR(200) NOT NULL,
  `trigger_group` VARCHAR(200) NOT NULL,
  `str_prop_1` VARCHAR(512) NULL,
  `str_prop_2` VARCHAR(512) NULL,
  `str_prop_3` VARCHAR(512) NULL,
  `int_prop_1` INT NULL,
  `int_prop_2` INT NULL,
  `long_prop_1` BIGINT NULL,
  `long_prop_2` BIGINT NULL,
  `dec_prop_1` NUMERIC(13,4) NULL,
  `dec_prop_2` NUMERIC(13,4) NULL,
  `bool_prop_1` VARCHAR(1) NULL,
  `bool_prop_2` VARCHAR(1) NULL,
  PRIMARY KEY (`sched_name`,`trigger_name`,`trigger_group`),
  CONSTRAINT `QRTZ_SIMPROP_TRIGGERS_ibfk_1` FOREIGN KEY (`sched_name`,`trigger_name`,`trigger_group`) REFERENCES `QRTZ_TRIGGERS`(`sched_name`,`trigger_name`,`trigger_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;


-- =============================================
-- 第三部分：业务基础数据初始化
-- =============================================

-- 任务分类初始数据
INSERT INTO `task_categories` (`CategoryId`, `CategoryName`, `CategoryRemark`, `CategoryColor`) VALUES
(1, '代拿',     '帮忙代拿快递等', '#409EFF'),
(2, '代送',     '帮忙代送物品',   '#67C23A'),
(3, '打印',     '帮忙打印文件',   '#E6A23C'),
(4, '代购',     '帮忙代购物品',   '#F56C6C'),
(5, '跑腿',     '各类跑腿服务',   '#909399'),
(6, '转卖',     '二手物品转卖',   '#409EFF'),
(7, '失物招领', '失物招领信息',   '#67C23A'),
(8, '万能帮助', '其他帮助需求',   '#E6A23C');

-- 任务状态初始数据
INSERT INTO `task_status` (`status_id`, `status_name`, `status_remark`) VALUES
(1, '待接单', '任务已发布等待接单'),
(2, '进行中', '任务正在进行'),
(3, '已完成', '任务已完成'),
(4, '已取消', '任务已取消'),
(5, '售后中', '售后处理中');


-- =============================================
-- 第四部分：小程序业务测试数据
-- =============================================

-- ----------------------------
-- 大学数据
-- ----------------------------
INSERT INTO `university` (`university_id`, `university_name`, `university_icon_url`, `description`, `use_status`, `date_added`) VALUES
(1, '武汉大学',     NULL, '湖北省武汉市武昌区珞珈山',       '1', '2024-01-01'),
(2, '华中科技大学', NULL, '湖北省武汉市洪山区珞喻路1037号', '1', '2024-01-01'),
(3, '武汉理工大学', NULL, '湖北省武汉市洪山区珞狮路122号',  '1', '2024-01-01');

-- ----------------------------
-- 校区数据
-- ----------------------------
INSERT INTO `university_campus` (`campus_id`, `campus_name`, `university_id`, `description`, `date_added`) VALUES
(1, '文理学部',   1, '武汉大学文理学部',     '2024-01-01'),
(2, '工学部',     1, '武汉大学工学部',       '2024-01-01'),
(3, '信息学部',   1, '武汉大学信息学部',     '2024-01-01'),
(4, '主校区',     2, '华中科技大学主校区',   '2024-01-01'),
(5, '同济校区',   2, '华中科技大学同济校区', '2024-01-01'),
(6, '马房山校区', 3, '武汉理工大学马房山校区','2024-01-01'),
(7, '余家头校区', 3, '武汉理工大学余家头校区','2024-01-01');

-- ----------------------------
-- 用户数据（10个用户）
-- 注: 两端字段都填入相同值以保证兼容
-- 密码为 123456 的BCrypt加密
-- ----------------------------
INSERT INTO `user` (`user_id`, `university_id`, `campus_id`, `openid`, `phone_number`, `username`, `password`, `full_name`, `gender`, `registration_time`, `last_login_time`, `avatar_image`, `user_status`, `balance`, `auth_status`, `university`, `login_method`) VALUES
(1, 1, 1, 'ox_test_openid_001', 13800001001, '张三', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '张三', 1, '2024-03-01 10:00:00', '2024-04-15 08:30:00', NULL, 0, 100.00, '已认证', '武汉大学',       0),
(2, 1, 2, 'ox_test_openid_002', 13800001002, '李四', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '李四', 1, '2024-03-02 11:00:00', '2024-04-15 09:00:00', NULL, 0, 50.00,  '已认证', '武汉大学',       0),
(3, 1, 3, 'ox_test_openid_003', 13800001003, '王五', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '王五', 2, '2024-03-03 12:00:00', '2024-04-14 10:00:00', NULL, 0, 200.00, '已认证', '武汉大学',       0),
(4, 1, 1, 'ox_test_openid_004', 13800001004, '赵六', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '赵六', 1, '2024-03-05 08:00:00', '2024-04-13 11:00:00', NULL, 0, 30.00,  '未认证', '武汉大学',       0),
(5, 2, 4, 'ox_test_openid_005', 13800001005, '孙七', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '孙七', 1, '2024-03-06 09:00:00', '2024-04-12 14:00:00', NULL, 0, 80.00,  '已认证', '华中科技大学',   0),
(6, 2, 5, 'ox_test_openid_006', 13800001006, '周八', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '周八', 2, '2024-03-07 10:00:00', '2024-04-11 15:00:00', NULL, 0, 150.00, '已认证', '华中科技大学',   0),
(7, 2, 4, 'ox_test_openid_007', 13800001007, '吴九', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '吴九', 1, '2024-03-08 11:00:00', '2024-04-10 16:00:00', NULL, 0, 60.00,  '未认证', '华中科技大学',   0),
(8, 3, 6, 'ox_test_openid_008', 13800001008, '郑十', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '郑十', 1, '2024-03-09 12:00:00', '2024-04-09 17:00:00', NULL, 0, 90.00,  '已认证', '武汉理工大学',   0),
(9, 3, 7, 'ox_test_openid_009', 13800001009, '小明', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '小明', 1, '2024-03-10 13:00:00', '2024-04-08 18:00:00', NULL, 0, 120.00, '已认证', '武汉理工大学',   0),
(10,3, 6, 'ox_test_openid_010', 13800001010, '小红', '$2a$10$82fW9/t4eJqv/r65prExDe3K.48FaQJr.n1C7HDeWMAnAVrAZWKwm', '小红', 2, '2024-03-11 14:00:00', '2024-04-07 19:00:00', NULL, 0, 70.00,  '未认证', '武汉理工大学',   0);

-- ----------------------------
-- 骑手数据（5个已认证骑手）
-- ----------------------------
INSERT INTO `rider` (`rider_id`, `user_id`, `name`, `phone`, `email`, `scores`, `registration_date`, `identification_stu_number`, `identification_stu_image_url`, `identification_card_number`, `identification_card_image_url`, `auth_status`) VALUES
(1, 1, '张三', '13800001001', 'zhangsan@qq.com',  95, '2024-03-10 10:00:00', '2021001001', NULL, '420100200101010011', NULL, '已认证'),
(2, 2, '李四', '13800001002', 'lisi@qq.com',      88, '2024-03-11 11:00:00', '2021001002', NULL, '420100200202020022', NULL, '已认证'),
(3, 5, '孙七', '13800001005', 'sunqi@qq.com',     92, '2024-03-12 12:00:00', '2021002001', NULL, '420100200303030033', NULL, '已认证'),
(4, 8, '郑十', '13800001008', 'zhengshi@qq.com',  90, '2024-03-13 13:00:00', '2021003001', NULL, '420100200404040044', NULL, '已认证'),
(5, 9, '小明', '13800001009', 'xiaoming@qq.com',  85, '2024-03-14 14:00:00', '2021003002', NULL, '420100200505050055', NULL, '已认证');

-- ----------------------------
-- 地址数据（每个用户1~2个地址）
-- ----------------------------
INSERT INTO `address` (`address_id`, `user_id`, `recipient_name`, `phone_number`, `province`, `city`, `district`, `university`, `campus`, `detail_address`, `is_default`, `is_delete`, `create_time`, `update_time`) VALUES
(1,  1, '张三', 13800001001, '湖北省', '武汉市', '武昌区', '武汉大学',     '文理学部',   '桂园5舍203',       1, 0, '2024-03-15', '2024-03-15'),
(2,  1, '张三', 13800001001, '湖北省', '武汉市', '武昌区', '武汉大学',     '工学部',     '星湖苑快递柜',     0, 0, '2024-03-15', '2024-03-15'),
(3,  2, '李四', 13800001002, '湖北省', '武汉市', '武昌区', '武汉大学',     '工学部',     '湖滨8舍105',       1, 0, '2024-03-15', '2024-03-15'),
(4,  3, '王五', 13800001003, '湖北省', '武汉市', '武昌区', '武汉大学',     '信息学部',   '星光1舍312',       1, 0, '2024-03-15', '2024-03-15'),
(5,  3, '王五', 13800001003, '湖北省', '武汉市', '武昌区', '武汉大学',     '文理学部',   '教五楼101教室',    0, 0, '2024-03-15', '2024-03-15'),
(6,  4, '赵六', 13800001004, '湖北省', '武汉市', '武昌区', '武汉大学',     '文理学部',   '枫园12舍408',      1, 0, '2024-03-15', '2024-03-15'),
(7,  5, '孙七', 13800001005, '湖北省', '武汉市', '洪山区', '华中科技大学', '主校区',     '紫菘公寓6栋501',   1, 0, '2024-03-15', '2024-03-15'),
(8,  5, '孙七', 13800001005, '湖北省', '武汉市', '洪山区', '华中科技大学', '主校区',     '韵苑快递站',       0, 0, '2024-03-15', '2024-03-15'),
(9,  6, '周八', 13800001006, '湖北省', '武汉市', '洪山区', '华中科技大学', '同济校区',   '同济医学院宿舍3栋',1, 0, '2024-03-15', '2024-03-15'),
(10, 7, '吴九', 13800001007, '湖北省', '武汉市', '洪山区', '华中科技大学', '主校区',     '西十二楼302',      1, 0, '2024-03-15', '2024-03-15'),
(11, 8, '郑十', 13800001008, '湖北省', '武汉市', '洪山区', '武汉理工大学', '马房山校区', '升升公寓A栋601',   1, 0, '2024-03-15', '2024-03-15'),
(12, 8, '郑十', 13800001008, '湖北省', '武汉市', '洪山区', '武汉理工大学', '马房山校区', '南湖菜鸟驿站',     0, 0, '2024-03-15', '2024-03-15'),
(13, 9, '小明', 13800001009, '湖北省', '武汉市', '洪山区', '武汉理工大学', '余家头校区', '东院1舍215',       1, 0, '2024-03-15', '2024-03-15'),
(14,10, '小红', 13800001010, '湖北省', '武汉市', '洪山区', '武汉理工大学', '马房山校区', '鉴湖6舍102',       1, 0, '2024-03-15', '2024-03-15');

-- ----------------------------
-- 任务数据（15条，覆盖不同分类、不同状态、不同学校）
-- ----------------------------
INSERT INTO `task` (`task_id`, `user_id`, `task_code`, `task_category_id`, `task_title`, `task_description`, `task_homeAddress_id`, `task_goAddress_id`, `task_reward`, `task_status`, `task_start_time`, `task_deadline_time`, `task_university`, `task_sexDemand`, `task_fileUrl`, `task_imageUrl`, `task_goods_num`, `task_size`) VALUES
(1,  1, 'TASK20240401001', 1, '帮忙取快递',       '菜鸟驿站有个大件快递，麻烦帮忙取一下送到宿舍',         '2', '1', 5,  '已接单', '2024-04-15 08:00:00', '2024-04-16', '武汉大学', '不限', NULL, NULL, '1', '中'),
(2,  2, 'TASK20240401002', 1, '帮取两个快递',      '京东快递和顺丰各一个，都在快递柜',                     '2', '3', 8,  '待接单', '2024-04-15 09:00:00', '2024-04-16', '武汉大学', '不限', NULL, NULL, '2', '小'),
(3,  3, 'TASK20240401003', 2, '送文件到教五楼',    '一份纸质材料需要从宿舍送到教五楼101',                   '4', '5', 3,  '待接单', '2024-04-15 10:00:00', '2024-04-15', '武汉大学', '不限', NULL, NULL, '1', '小'),
(4,  4, 'TASK20240401004', 3, '帮忙打印论文',      '毕业论文需要打印3份，A4双面，共50页',                   '6', '6', 10, '待接单', '2024-04-15 11:00:00', '2024-04-17', '武汉大学', '不限', NULL, NULL, '3', '中'),
(5,  1, 'TASK20240401005', 4, '帮买一杯奶茶',      '一点点奶茶中杯波霸奶茶，三分甜加冰',                   '2', '1', 3,  '已接单', '2024-04-15 12:00:00', '2024-04-15', '武汉大学', '不限', NULL, NULL, '1', '小'),
(6,  5, 'TASK20240401006', 1, '取快递送到紫菘',    '圆通快递一个中等包裹，取件码已发',                       '8', '7', 5,  '已送达', '2024-04-15 08:30:00', '2024-04-16', '华中科技大学', '不限', NULL, NULL, '1', '中'),
(7,  6, 'TASK20240401007', 2, '帮送药到宿舍',      '在校医院取了药需要送到同济宿舍',                         '9', '9', 8,  '已接单', '2024-04-15 09:30:00', '2024-04-15', '华中科技大学', '不限', NULL, NULL, '1', '小'),
(8,  7, 'TASK20240401008', 5, '跑腿办事',          '去行政楼帮我交一份申请表',                               '10', '10', 6, '已接单', '2024-04-15 10:30:00', '2024-04-16', '华中科技大学', '不限', NULL, NULL, '1', '小'),
(9,  8, 'TASK20240401009', 1, '取快递送到升升公寓', '两个小包裹在菜鸟驿站',                                   '12', '11', 5, '待接单', '2024-04-15 11:30:00', '2024-04-16', '武汉理工大学', '不限', NULL, NULL, '2', '小'),
(10, 9, 'TASK20240401010', 4, '帮买午饭',          '食堂二楼打包一份红烧肉饭加一个鸡蛋',                     '13', '13', 3, '已完成', '2024-04-15 11:00:00', '2024-04-15', '武汉理工大学', '不限', NULL, NULL, '1', '小'),
(11, 1, 'TASK20240401011', 8, '万能帮助-搬东西',   '搬几箱书从宿舍到图书馆还书处，大概4箱',                   '1', '2', 15, '待接单', '2024-04-15 13:00:00', '2024-04-16', '武汉大学', '男',   NULL, NULL, '4', '大'),
(12, 3, 'TASK20240401012', 6, '二手教材转卖',      '高等数学上下册+线性代数，九成新，打包出',                 '4', '4', 25, '待接单', '2024-04-14 09:00:00', '2024-04-20', '武汉大学', '不限', NULL, NULL, '3', '中'),
(13, 5, 'TASK20240401013', 7, '寻找丢失的水杯',    '在西十二楼自习室丢了一个绿色保温杯，上面有贴纸',         '7', '7', 10, '待接单', '2024-04-14 15:00:00', '2024-04-18', '华中科技大学', '不限', NULL, NULL, NULL, NULL),
(14, 2, 'TASK20240401014', 2, '送伞到图书馆',      '突然下雨了，帮忙把伞从宿舍送到图书馆门口',               '3', '2', 5,  '已接单', '2024-04-14 14:00:00', '2024-04-14', '武汉大学', '不限', NULL, NULL, '1', '小'),
(15, 8, 'TASK20240401015', 1, '取快递已完成',      '顺丰快递一个，已取到',                                   '12', '11', 5, '已完成', '2024-04-13 10:00:00', '2024-04-14', '武汉理工大学', '不限', NULL, NULL, '1', '小');

-- ----------------------------
-- 订单数据（8条，覆盖不同分类和状态：代拿、代送、代购、跑腿）
-- ----------------------------
INSERT INTO `orders` (`order_id`, `user_id`, `task_id`, `courier_id`, `category_id`, `refund_id`, `order_addressHome`, `order_addressGo`, `order_code`, `order_reward`, `order_publishTime`, `order_deadlineTime`, `order_status`, `isdelete`, `order_remark`, `order_createTime`) VALUES
(1, 2, 14, 1, 2, NULL, 3,  2,  'ORD20240414001', 5, '2024-04-14', '2024-04-14', '待收货', 0, '骑手已接单正在配送', '2024-04-14'),
(2, 8, 15, 9, 1, NULL, 12, 11, 'ORD20240413001', 5, '2024-04-13', '2024-04-14', '已完成', 0, '快递已送达',         '2024-04-13'),
(3, 1, 1,  2, 1, NULL, 2,  1,  'ORD20240415001', 5, '2024-04-15', '2024-04-16', '待收货', 0, '正在取件中',         '2024-04-15'),
(4, 5, 6,  3, 1, NULL, 8,  7,  'ORD20240415002', 5, '2024-04-15', '2024-04-16', '已送达', 0, '已放到门口',         '2024-04-15'),
(5, 6, 7,  5, 2, NULL, 9,  9,  'ORD20240415003', 8, '2024-04-15', '2024-04-15', '售后中', 0, '药品有误需要退换',   '2024-04-15'),
(6, 1, 5,  2, 4, NULL, 2,  1,  'ORD20240415004', 3, '2024-04-15', '2024-04-15', '待收货', 0, '骑手正在购买奶茶',   '2024-04-15'),
(7, 9, 10, 4, 4, NULL, 13, 13, 'ORD20240415005', 3, '2024-04-15', '2024-04-15', '已完成', 0, '午饭已送到',         '2024-04-15'),
(8, 7, 8,  3, 5, NULL, 10, 10, 'ORD20240415006', 6, '2024-04-15', '2024-04-16', '待收货', 0, '正在前往行政楼',     '2024-04-15');

-- ----------------------------
-- 校园互助数据（6条）
-- ----------------------------
INSERT INTO `students_help` (`shelp_id`, `user_id`, `CategoryId`, `status_id`, `title`, `Price`, `imageURL`, `remark`, `Description`, `CreateTime`, `UpdateTime`) VALUES
(1, 1, 8, 1, '求组队参加数学建模比赛',       0.00, NULL, '三人组队',   '需要一名编程能力强的队友，一起参加五月份的数学建模竞赛',               '2024-04-15 08:00:00', '2024-04-15 08:00:00'),
(2, 3, 8, 1, '求借高数笔记',                 5.00, NULL, '有偿借阅',   '期末复习需要高等数学上册的笔记，可以有偿借阅',                       '2024-04-15 09:00:00', '2024-04-15 09:00:00'),
(3, 5, 7, 1, '丢失校园卡一张',               20.00,NULL, '信息学部',   '4月14日在食堂三楼丢失校园卡一张，姓名孙七，捡到有酬谢',             '2024-04-14 18:00:00', '2024-04-14 18:00:00'),
(4, 6, 8, 1, '求一起练口语',                 0.00, NULL, '免费',       '每周三晚上7点在英语角一起练习英语口语，欢迎加入',                     '2024-04-14 10:00:00', '2024-04-14 10:00:00'),
(5, 8, 6, 1, '出二手自行车',                 150.00,NULL,'九成新',     '大四毕业出一辆捷安特山地车，九成新，有意者联系',                       '2024-04-13 14:00:00', '2024-04-13 14:00:00'),
(6, 9, 8, 2, '寻找考研自习伙伴',             0.00, NULL, '图书馆5楼', '每天上午8点到晚上9点在图书馆5楼自习，寻找考研伙伴互相监督',           '2024-04-12 09:00:00', '2024-04-15 09:00:00');

-- ----------------------------
-- 轮播广告数据
-- ----------------------------
INSERT INTO `loop_advertisement` VALUES
(1, '校园跑腿服务上线', 'https://img1.baidu.com/it/u=3709586903,1286591012&fm=253&fmt=auto&app=138&f=JPEG?w=889&h=500', '桂林航天工业学院', NULL),
(2, '新用户注册优惠',   'https://img0.baidu.com/it/u=2028084904,3939052004&fm=253&fmt=auto&app=138&f=JPEG?w=889&h=500', '桂林航天工业学院', NULL),
(3, '骑手招募中',       'https://img2.baidu.com/it/u=1814268193,3619863984&fm=253&fmt=auto&app=138&f=JPEG?w=889&h=500', '桂林航天工业学院', NULL),
(4, '通用公告-欢迎使用', 'https://img1.baidu.com/it/u=1966616150,2146512490&fm=253&fmt=auto&app=138&f=JPEG?w=751&h=500', NULL, '是'),
(5, '通用公告-安全提示', 'https://img0.baidu.com/it/u=2661672974,4069498225&fm=253&fmt=auto&app=120&f=JPEG?w=1422&h=800', NULL, '是');
