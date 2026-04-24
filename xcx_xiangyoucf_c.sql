/*
 Navicat Premium Dump SQL

 Source Server         : 00010享悠车坊
 Source Server Type    : MySQL
 Source Server Version : 50562 (5.5.62-log)
 Source Host           : 211.149.235.39:3306
 Source Schema         : xcx_xiangyoucf_c

 Target Server Type    : MySQL
 Target Server Version : 50562 (5.5.62-log)
 File Encoding         : 65001

 Date: 24/04/2026 13:55:25
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for cf_admin
-- ----------------------------
DROP TABLE IF EXISTS `cf_admin`;
CREATE TABLE `cf_admin`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) NOT NULL DEFAULT 0 COMMENT '关联用户id',
  `username` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户名',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '昵称',
  `password` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `salt` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码盐',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '电子邮箱',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号码',
  `loginfailure` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '失败次数',
  `logintime` bigint(16) NULL DEFAULT NULL COMMENT '登录时间',
  `loginip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '登录IP',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `token` varchar(59) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'Session标识',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'normal' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `username`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '管理员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_admin
-- ----------------------------
INSERT INTO `cf_admin` VALUES (1, 0, 'admin', 'Admin', 'f0b4196307a1a9b2638feddb6223df45', '12a974', '/assets/img/avatar.png', 'admin@admin.com', '', 0, 1776992020, '1.80.216.222', 1491635035, 1776992020, 'bb25300c-e5c5-4f29-8c01-68b1b84f0ded', 'normal');
INSERT INTO `cf_admin` VALUES (2, 1, 'fwscs', '服务商测试', '8f1a7c532721dd95912b5f98507cebfd', 'Cp0VJv', '/assets/img/avatar.png', '', '', 0, 1776756316, '1.80.219.47', 1776750923, 1776756316, '612effc3-0745-4247-a10d-d9481d1d978f', 'normal');
INSERT INTO `cf_admin` VALUES (3, 0, 'ccc', 'ccc', 'b1ba40fa7b2ebe805065ab080bb7817c', 'Qd3WHF', '/assets/img/avatar.png', '', '18665855485', 0, NULL, NULL, 1776751553, 1776751553, '', 'normal');

-- ----------------------------
-- Table structure for cf_admin_log
-- ----------------------------
DROP TABLE IF EXISTS `cf_admin_log`;
CREATE TABLE `cf_admin_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `admin_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '管理员ID',
  `username` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '管理员名字',
  `url` varchar(1500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '操作页面',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '日志标题',
  `content` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '内容',
  `ip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'IP',
  `useragent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'User-Agent',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '操作时间',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `name`(`username`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 308 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '管理员日志表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_admin_log
-- ----------------------------
INSERT INTO `cf_admin_log` VALUES (1, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"tcdx\",\"keeplogin\":\"1\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775200792);
INSERT INTO `cf_admin_log` VALUES (2, 0, 'Unknown', '/MvYLchonaj.php/index/logout', '', '{\"__token__\":\"***\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775202792);
INSERT INTO `cf_admin_log` VALUES (3, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"q3v4\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775202801);
INSERT INTO `cf_admin_log` VALUES (4, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203369);
INSERT INTO `cf_admin_log` VALUES (5, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"1\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203373);
INSERT INTO `cf_admin_log` VALUES (6, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"yllogin\",\"action\":\"enable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203373);
INSERT INTO `cf_admin_log` VALUES (7, 0, 'Unknown', '/MvYLchonaj.php/index/logout', '', '{\"__token__\":\"***\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203377);
INSERT INTO `cf_admin_log` VALUES (8, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"duat\",\"keeplogin\":\"1\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203384);
INSERT INTO `cf_admin_log` VALUES (9, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"yllogin\",\"action\":\"disable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203486);
INSERT INTO `cf_admin_log` VALUES (10, 1, 'admin', '/MvYLchonaj.php/addon/uninstall', '插件管理', '{\"name\":\"yllogin\",\"force\":\"0\",\"droptables\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203488);
INSERT INTO `cf_admin_log` VALUES (11, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203497);
INSERT INTO `cf_admin_log` VALUES (12, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"1\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203498);
INSERT INTO `cf_admin_log` VALUES (13, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"yllogin\",\"action\":\"enable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203498);
INSERT INTO `cf_admin_log` VALUES (14, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203538);
INSERT INTO `cf_admin_log` VALUES (15, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"1\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203546);
INSERT INTO `cf_admin_log` VALUES (16, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"basecontent\",\"action\":\"enable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203546);
INSERT INTO `cf_admin_log` VALUES (17, 1, 'admin', '/MvYLchonaj.php/addon/testdata', '插件管理', '{\"name\":\"basecontent\",\"version\":\"1.0.0\",\"faversion\":\"1.6.1.20250430\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203547);
INSERT INTO `cf_admin_log` VALUES (18, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203855);
INSERT INTO `cf_admin_log` VALUES (19, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"1\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203857);
INSERT INTO `cf_admin_log` VALUES (20, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"basecontent\",\"action\":\"disable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203861);
INSERT INTO `cf_admin_log` VALUES (21, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203863);
INSERT INTO `cf_admin_log` VALUES (22, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"1\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203864);
INSERT INTO `cf_admin_log` VALUES (23, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"basecontent\",\"action\":\"enable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203864);
INSERT INTO `cf_admin_log` VALUES (24, 1, 'admin', '/MvYLchonaj.php/addon/testdata', '插件管理', '{\"name\":\"basecontent\",\"version\":\"1.0.0\",\"faversion\":\"1.6.1.20250430\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203865);
INSERT INTO `cf_admin_log` VALUES (25, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"basecontent\",\"action\":\"disable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203934);
INSERT INTO `cf_admin_log` VALUES (26, 1, 'admin', '/MvYLchonaj.php/addon/uninstall', '插件管理', '{\"name\":\"basecontent\",\"force\":\"0\",\"droptables\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203939);
INSERT INTO `cf_admin_log` VALUES (27, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203943);
INSERT INTO `cf_admin_log` VALUES (28, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"basecontent\",\"action\":\"enable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203943);
INSERT INTO `cf_admin_log` VALUES (29, 1, 'admin', '/MvYLchonaj.php/addon/testdata', '插件管理', '{\"name\":\"basecontent\",\"version\":\"1.0.0\",\"faversion\":\"1.6.1.20250430\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775203944);
INSERT INTO `cf_admin_log` VALUES (30, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"basecontent\",\"action\":\"disable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775204143);
INSERT INTO `cf_admin_log` VALUES (31, 1, 'admin', '/MvYLchonaj.php/addon/uninstall', '插件管理', '{\"name\":\"basecontent\",\"force\":\"0\",\"droptables\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775204145);
INSERT INTO `cf_admin_log` VALUES (32, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775204149);
INSERT INTO `cf_admin_log` VALUES (33, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"basecontent\",\"action\":\"enable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775204149);
INSERT INTO `cf_admin_log` VALUES (34, 1, 'admin', '/MvYLchonaj.php/addon/testdata', '插件管理', '{\"name\":\"basecontent\",\"version\":\"1.0.0\",\"faversion\":\"1.6.1.20250430\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775204150);
INSERT INTO `cf_admin_log` VALUES (35, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205203);
INSERT INTO `cf_admin_log` VALUES (36, 1, 'admin', '/MvYLchonaj.php/base/banner/add?dialog=1', '轮播图管理', '{\"dialog\":\"1\",\"row\":{\"image\":\"\\/uploads\\/20260403\\/ea547ba8e378c01290bcf3bb770c7cab.png\",\"url\":\"0\",\"sort\":\"1\",\"type\":\"0\",\"is_show\":\"1\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205208);
INSERT INTO `cf_admin_log` VALUES (37, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205401);
INSERT INTO `cf_admin_log` VALUES (38, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205401);
INSERT INTO `cf_admin_log` VALUES (39, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205401);
INSERT INTO `cf_admin_log` VALUES (40, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205401);
INSERT INTO `cf_admin_log` VALUES (41, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205401);
INSERT INTO `cf_admin_log` VALUES (42, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205401);
INSERT INTO `cf_admin_log` VALUES (43, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205401);
INSERT INTO `cf_admin_log` VALUES (44, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205402);
INSERT INTO `cf_admin_log` VALUES (45, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205402);
INSERT INTO `cf_admin_log` VALUES (46, 1, 'admin', '/MvYLchonaj.php/ajax/upload', '', '{\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205402);
INSERT INTO `cf_admin_log` VALUES (47, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/237101a093eeaf4998c132d832415ffc.png\",\"name\":\"维修预约\",\"url\":\"0\",\"type\":\"0\",\"sort\":\"1\",\"is_show\":\"1\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205427);
INSERT INTO `cf_admin_log` VALUES (48, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/863f730dd308feb55cd1a7172a43064c.png\",\"name\":\"保养预约\",\"url\":\"1\",\"type\":\"0\",\"sort\":\"2\",\"is_show\":\"1\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205465);
INSERT INTO `cf_admin_log` VALUES (49, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/64fb5a6263cfb6203cd0fdab7043c051.png\",\"name\":\"洗车服务\",\"url\":\"\",\"type\":\"0\",\"sort\":\"3\",\"is_show\":\"1\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205605);
INSERT INTO `cf_admin_log` VALUES (50, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/dbe9c73b9efa98f00d9a3430f9baa096.png\",\"name\":\"内饰升级\",\"url\":\"\",\"type\":\"0\",\"sort\":\"4\",\"is_show\":\"1\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205621);
INSERT INTO `cf_admin_log` VALUES (51, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/ceb68765606faa64e1351bf8d2c28988.png\",\"name\":\"贴膜服务\",\"url\":\"\",\"type\":\"0\",\"sort\":\"5\",\"is_show\":\"1\"}}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 1775205647);
INSERT INTO `cf_admin_log` VALUES (52, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"65sf\",\"keeplogin\":\"1\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776047907);
INSERT INTO `cf_admin_log` VALUES (53, 1, 'admin', '/MvYLchonaj.php/addon/local', '插件管理', '{\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.6.1.20250430\",\"force\":\"0\",\"category\":\"\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776048361);
INSERT INTO `cf_admin_log` VALUES (54, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"wechatservice\",\"action\":\"enable\",\"force\":\"0\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776048361);
INSERT INTO `cf_admin_log` VALUES (55, 0, 'Unknown', '/MvYLchonaj.php/index/login', '', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"eex3\",\"keeplogin\":\"1\"}', '1.80.217.217', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776050020);
INSERT INTO `cf_admin_log` VALUES (56, 0, 'Unknown', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"pmyx\",\"keeplogin\":\"1\"}', '1.80.217.217', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776050031);
INSERT INTO `cf_admin_log` VALUES (57, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"lhav\",\"keeplogin\":\"1\"}', '1.80.217.217', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776050057);
INSERT INTO `cf_admin_log` VALUES (58, 1, 'admin', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/auth/rule?addtabs=1', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/auth\\/rule?addtabs=1\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"ntat\",\"keeplogin\":\"1\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776060151);
INSERT INTO `cf_admin_log` VALUES (59, 1, 'admin', '/MvYLchonaj.php/auth/rule/edit/ids/12?dialog=1', '权限管理 / 菜单规则 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"auth\\/rule\",\"title\":\"菜单规则\",\"url\":\"\",\"icon\":\"fa fa-bars\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"菜单规则通常对应一个控制器的方法,同时菜单栏数据也从规则中获取\",\"weigh\":\"104\",\"status\":\"normal\"},\"ids\":\"12\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776060185);
INSERT INTO `cf_admin_log` VALUES (60, 0, 'Unknown', '/MvYLchonaj.php/auth/rule/add?dialog=1', '', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"chefuwu\",\"title\":\"车服务管理\",\"url\":\"\",\"icon\":\"fa fa-shopping-basket\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776062079);
INSERT INTO `cf_admin_log` VALUES (61, 0, 'Unknown', '/MvYLchonaj.php/auth/rule/add?dialog=1', '', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"chefuwu\",\"title\":\"车服务管理\",\"url\":\"\",\"icon\":\"fa fa-shopping-basket\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776062081);
INSERT INTO `cf_admin_log` VALUES (62, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"chefuwu\",\"title\":\"车服务管理\",\"url\":\"\",\"icon\":\"fa fa-shopping-basket\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776062102);
INSERT INTO `cf_admin_log` VALUES (63, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"97\",\"name\":\"server_cate\\/index\",\"title\":\"服务分类\",\"url\":\"\",\"icon\":\"fa fa-list\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064585);
INSERT INTO `cf_admin_log` VALUES (64, 0, 'Unknown', '/MvYLchonaj.php/index/logout', '', '{\"__token__\":\"***\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064733);
INSERT INTO `cf_admin_log` VALUES (65, 0, 'Unknown', '/MvYLchonaj.php/index/login', '', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"ej08\",\"keeplogin\":\"1\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064741);
INSERT INTO `cf_admin_log` VALUES (66, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"vfhd\",\"keeplogin\":\"1\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064760);
INSERT INTO `cf_admin_log` VALUES (67, 1, 'admin', '/MvYLchonaj.php/addon/install', '插件管理', '{\"name\":\"command\",\"force\":\"0\",\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.1.3\",\"faversion\":\"1.6.1.20250430\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064917);
INSERT INTO `cf_admin_log` VALUES (68, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"command\",\"action\":\"enable\",\"force\":\"0\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064917);
INSERT INTO `cf_admin_log` VALUES (69, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064921);
INSERT INTO `cf_admin_log` VALUES (70, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064924);
INSERT INTO `cf_admin_log` VALUES (71, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776064972);
INSERT INTO `cf_admin_log` VALUES (72, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776065043);
INSERT INTO `cf_admin_log` VALUES (73, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776065048);
INSERT INTO `cf_admin_log` VALUES (74, 1, 'admin', '/MvYLchonaj.php/command/command/action/command', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_server_cate\",\"controller\":\"ServerCate\",\"model\":\"ServerCate\",\"fields\":[\"id\",\"image\",\"name\",\"switch\",\"weigh\",\"is_recommendation\",\"create_time\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"is_recommendation\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"command\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776065080);
INSERT INTO `cf_admin_log` VALUES (75, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_server_cate\",\"controller\":\"ServerCate\",\"model\":\"ServerCate\",\"fields\":[\"id\",\"image\",\"name\",\"switch\",\"weigh\",\"is_recommendation\",\"create_time\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"is_recommendation\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776065081);
INSERT INTO `cf_admin_log` VALUES (76, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_server_cate\",\"controller\":\"ServerCate\",\"model\":\"ServerCate\",\"fields\":[\"id\",\"image\",\"name\",\"switch\",\"weigh\",\"is_recommendation\",\"create_time\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"is_recommendation\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '1.80.217.121', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 1776065104);
INSERT INTO `cf_admin_log` VALUES (77, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"bhkh\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776672544);
INSERT INTO `cf_admin_log` VALUES (78, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/726799bc0eb97cf2bf5c7dd67b713428.png\",\"name\":\"保险代办\",\"url\":\"1\",\"type\":\"0\",\"sort\":\"6\",\"is_show\":\"1\"}}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776672699);
INSERT INTO `cf_admin_log` VALUES (79, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/d28e10d31b9a89ea5ce9d111b7919cc6.png\",\"name\":\"到店服务\",\"url\":\"2\",\"type\":\"0\",\"sort\":\"7\",\"is_show\":\"1\"}}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776672722);
INSERT INTO `cf_admin_log` VALUES (80, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/f9cb9a1c505185b8164baba8fdc1be79.png\",\"name\":\"道路救援\",\"url\":\"5\",\"type\":\"0\",\"sort\":\"8\",\"is_show\":\"1\"}}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776672740);
INSERT INTO `cf_admin_log` VALUES (81, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/5004d457e353de4aa4f3ceaed6abbde0.png\",\"name\":\"年审代办\",\"url\":\"q\",\"type\":\"0\",\"sort\":\"9\",\"is_show\":\"1\"}}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776672762);
INSERT INTO `cf_admin_log` VALUES (82, 1, 'admin', '/MvYLchonaj.php/base/king_kong_zone/add?dialog=1', '金刚区管理', '{\"dialog\":\"1\",\"row\":{\"cover\":\"\\/uploads\\/20260403\\/0b5e7a25918cb42b11e4849c050d6ce4.png\",\"name\":\"车辆过户\",\"url\":\"gh\",\"type\":\"0\",\"sort\":\"10\",\"is_show\":\"1\"}}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776672780);
INSERT INTO `cf_admin_log` VALUES (83, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"a8vr\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776678649);
INSERT INTO `cf_admin_log` VALUES (84, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680718);
INSERT INTO `cf_admin_log` VALUES (85, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680719);
INSERT INTO `cf_admin_log` VALUES (86, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680720);
INSERT INTO `cf_admin_log` VALUES (87, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680728);
INSERT INTO `cf_admin_log` VALUES (88, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680729);
INSERT INTO `cf_admin_log` VALUES (89, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680730);
INSERT INTO `cf_admin_log` VALUES (90, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680730);
INSERT INTO `cf_admin_log` VALUES (91, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680731);
INSERT INTO `cf_admin_log` VALUES (92, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680731);
INSERT INTO `cf_admin_log` VALUES (93, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680731);
INSERT INTO `cf_admin_log` VALUES (94, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680736);
INSERT INTO `cf_admin_log` VALUES (95, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"11\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"11\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680739);
INSERT INTO `cf_admin_log` VALUES (96, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680741);
INSERT INTO `cf_admin_log` VALUES (97, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680745);
INSERT INTO `cf_admin_log` VALUES (98, 1, 'admin', '/MvYLchonaj.php/server_cate/add?dialog=1', '', '{\"dialog\":\"1\",\"row\":{\"pid\":\"\",\"image\":\"\",\"name\":\"年审代办\",\"weigh\":\"1\",\"switch\":\"0\",\"is_recommendation\":\"0\",\"create_time\":\"2026-04-20 18:25:57\",\"update_time\":\"2026-04-20 18:25:57\"}}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680767);
INSERT INTO `cf_admin_log` VALUES (99, 1, 'admin', '/MvYLchonaj.php/server_cate/multi', '', '{\"action\":\"\",\"ids\":\"1\",\"params\":\"switch=1\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680800);
INSERT INTO `cf_admin_log` VALUES (100, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680820);
INSERT INTO `cf_admin_log` VALUES (101, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680821);
INSERT INTO `cf_admin_log` VALUES (102, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680822);
INSERT INTO `cf_admin_log` VALUES (103, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680843);
INSERT INTO `cf_admin_log` VALUES (104, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680853);
INSERT INTO `cf_admin_log` VALUES (105, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680940);
INSERT INTO `cf_admin_log` VALUES (106, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776680966);
INSERT INTO `cf_admin_log` VALUES (107, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776681000);
INSERT INTO `cf_admin_log` VALUES (108, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.218.17', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776681003);
INSERT INTO `cf_admin_log` VALUES (109, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"yenp\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776733301);
INSERT INTO `cf_admin_log` VALUES (110, 1, 'admin', '/MvYLchonaj.php/auth/rule/edit/ids/97?dialog=1', '权限管理 / 菜单规则 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"chefuwu\",\"title\":\"车主数据管理\",\"url\":\"\",\"icon\":\"fa fa-shopping-basket\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"},\"ids\":\"97\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776733868);
INSERT INTO `cf_admin_log` VALUES (111, 1, 'admin', '/MvYLchonaj.php/server_cate/edit/ids/1?dialog=1', '', '{\"dialog\":\"1\",\"row\":{\"pid\":\"0\",\"image\":\"\",\"name\":\"代办服务\",\"switch\":\"1\",\"weigh\":\"1\",\"is_recommendation\":\"0\",\"create_time\":\"2026-04-20 18:25:57\",\"update_time\":\"2026-04-20 18:25:57\"},\"ids\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776735248);
INSERT INTO `cf_admin_log` VALUES (112, 1, 'admin', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/auth/rule?addtabs=1', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/auth\\/rule?addtabs=1\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"fdxt\",\"keeplogin\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776738494);
INSERT INTO `cf_admin_log` VALUES (113, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"97\",\"name\":\"server\\/index\",\"title\":\"服务管理\",\"url\":\"\",\"icon\":\"fa fa-bolt\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776738523);
INSERT INTO `cf_admin_log` VALUES (114, 1, 'admin', '/MvYLchonaj.php/auth/group/roletree', '权限管理 / 角色组', '{\"pid\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776738543);
INSERT INTO `cf_admin_log` VALUES (115, 1, 'admin', '/MvYLchonaj.php/auth/group/del', '权限管理 / 角色组 / 删除', '{\"action\":\"del\",\"ids\":\"2,3,5,4\",\"params\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776738549);
INSERT INTO `cf_admin_log` VALUES (116, 1, 'admin', '/MvYLchonaj.php/auth/group/del', '权限管理 / 角色组 / 删除', '{\"action\":\"del\",\"ids\":\"2\",\"params\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776738553);
INSERT INTO `cf_admin_log` VALUES (117, 1, 'admin', '/MvYLchonaj.php/auth/group/roletree', '权限管理 / 角色组', '{\"pid\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776738555);
INSERT INTO `cf_admin_log` VALUES (118, 1, 'admin', '/MvYLchonaj.php/auth/group/add?dialog=1', '权限管理 / 角色组 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"rules\":\"107,97\",\"pid\":\"1\",\"name\":\"车服务商\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776738589);
INSERT INTO `cf_admin_log` VALUES (119, 1, 'admin', '/MvYLchonaj.php/server_cate/one', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776740268);
INSERT INTO `cf_admin_log` VALUES (120, 1, 'admin', '/MvYLchonaj.php/auth/admin/add?dialog=1', '权限管理 / 管理员管理 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"group\":[\"6\"],\"row\":{\"user_id\":\"1\",\"username\":\"fwscs\",\"mobile\":\"\",\"nickname\":\"服务商测试\",\"password\":\"***\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776750538);
INSERT INTO `cf_admin_log` VALUES (121, 1, 'admin', '/MvYLchonaj.php/auth/admin/add?dialog=1', '权限管理 / 管理员管理 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"group\":[\"6\"],\"row\":{\"user_id\":\"1\",\"username\":\"fwscs\",\"mobile\":\"\",\"nickname\":\"服务商测试\",\"password\":\"***\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776750873);
INSERT INTO `cf_admin_log` VALUES (122, 1, 'admin', '/MvYLchonaj.php/auth/admin/add?dialog=1', '权限管理 / 管理员管理 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"group\":[\"6\"],\"row\":{\"user_id\":\"1\",\"username\":\"fwscs\",\"mobile\":\"\",\"nickname\":\"服务商测试\",\"password\":\"***\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776750894);
INSERT INTO `cf_admin_log` VALUES (123, 1, 'admin', '/MvYLchonaj.php/auth/admin/add?dialog=1', '权限管理 / 管理员管理 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"group\":[\"6\"],\"row\":{\"user_id\":\"1\",\"username\":\"fwscs\",\"mobile\":\"\",\"nickname\":\"服务商测试\",\"password\":\"***\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776750923);
INSERT INTO `cf_admin_log` VALUES (124, 1, 'admin', '/MvYLchonaj.php/auth/admin/add?dialog=1', '权限管理 / 管理员管理 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"group\":[\"1\"],\"row\":{\"user_id\":\"0\",\"username\":\"ccc\",\"mobile\":\"18665855485\",\"nickname\":\"ccc\",\"password\":\"***\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776751553);
INSERT INTO `cf_admin_log` VALUES (125, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776752845);
INSERT INTO `cf_admin_log` VALUES (126, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776752849);
INSERT INTO `cf_admin_log` VALUES (127, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753023);
INSERT INTO `cf_admin_log` VALUES (128, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_car_server\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753027);
INSERT INTO `cf_admin_log` VALUES (129, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753048);
INSERT INTO `cf_admin_log` VALUES (130, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753048);
INSERT INTO `cf_admin_log` VALUES (131, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753048);
INSERT INTO `cf_admin_log` VALUES (132, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753048);
INSERT INTO `cf_admin_log` VALUES (133, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_category\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753050);
INSERT INTO `cf_admin_log` VALUES (134, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_category\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753050);
INSERT INTO `cf_admin_log` VALUES (135, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753065);
INSERT INTO `cf_admin_log` VALUES (136, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753065);
INSERT INTO `cf_admin_log` VALUES (137, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753073);
INSERT INTO `cf_admin_log` VALUES (138, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753073);
INSERT INTO `cf_admin_log` VALUES (139, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753073);
INSERT INTO `cf_admin_log` VALUES (140, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753073);
INSERT INTO `cf_admin_log` VALUES (141, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753088);
INSERT INTO `cf_admin_log` VALUES (142, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753088);
INSERT INTO `cf_admin_log` VALUES (143, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753088);
INSERT INTO `cf_admin_log` VALUES (144, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753088);
INSERT INTO `cf_admin_log` VALUES (145, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753091);
INSERT INTO `cf_admin_log` VALUES (146, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753091);
INSERT INTO `cf_admin_log` VALUES (147, 1, 'admin', '/MvYLchonaj.php/command/command/action/command', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_car_server\",\"controller\":\"CarServer\",\"model\":\"CarServer\",\"fields\":[\"id\",\"name\",\"desc\",\"price\",\"weigh\",\"switch\",\"sales\",\"create_time\",\"update_time\"],\"relation\":{\"2\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]},\"3\":{\"relation\":\"cf_admin\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_admin_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]},\"4\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"command\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753102);
INSERT INTO `cf_admin_log` VALUES (148, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_car_server\",\"controller\":\"CarServer\",\"model\":\"CarServer\",\"fields\":[\"id\",\"name\",\"desc\",\"price\",\"weigh\",\"switch\",\"sales\",\"create_time\",\"update_time\"],\"relation\":{\"2\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]},\"3\":{\"relation\":\"cf_admin\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_admin_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]},\"4\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753103);
INSERT INTO `cf_admin_log` VALUES (149, 1, 'admin', '/MvYLchonaj.php/auth/rule/edit/ids/107?dialog=1', '权限管理 / 菜单规则 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"97\",\"name\":\"car_server\\/index\",\"title\":\"服务管理\",\"url\":\"\",\"icon\":\"fa fa-bolt\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"},\"ids\":\"107\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753122);
INSERT INTO `cf_admin_log` VALUES (150, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753828);
INSERT INTO `cf_admin_log` VALUES (151, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753830);
INSERT INTO `cf_admin_log` VALUES (152, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753836);
INSERT INTO `cf_admin_log` VALUES (153, 1, 'admin', '/MvYLchonaj.php/car_server/add?dialog=1', '', '{\"dialog\":\"1\",\"row\":{\"server_cate_id\":\"9\",\"name\":\"车辆维修预约\",\"desc\":\"车辆维修预约\",\"contrnt\":\"车辆维修预约\",\"price\":\"199\",\"weigh\":\"1\",\"switch\":\"1\",\"sales\":\"0\",\"create_time\":\"2026-04-21 14:43:45\",\"update_time\":\"2026-04-21 14:43:45\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776753979);
INSERT INTO `cf_admin_log` VALUES (154, 1, 'admin', '/MvYLchonaj.php/auth/admin/edit/ids/2?dialog=1', '权限管理 / 管理员管理 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"group\":[\"6\"],\"row\":{\"user_id\":\"1\",\"username\":\"fwscs\",\"mobile\":\"\",\"nickname\":\"服务商测试\",\"password\":\"***\",\"loginfailure\":\"0\",\"status\":\"normal\"},\"ids\":\"2\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756038);
INSERT INTO `cf_admin_log` VALUES (155, 1, 'admin', '/MvYLchonaj.php/auth/admin/edit/ids/2?dialog=1', '权限管理 / 管理员管理 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"group\":[\"6\"],\"row\":{\"user_id\":\"1\",\"username\":\"fwscs\",\"mobile\":\"\",\"nickname\":\"服务商测试\",\"password\":\"***\",\"loginfailure\":\"0\",\"status\":\"normal\"},\"ids\":\"2\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756048);
INSERT INTO `cf_admin_log` VALUES (156, 0, 'Unknown', '/MvYLchonaj.php/index/logout', '', '{\"__token__\":\"***\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756053);
INSERT INTO `cf_admin_log` VALUES (157, 2, 'fwscs', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"fwscs\",\"password\":\"***\",\"captcha\":\"lskj\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756064);
INSERT INTO `cf_admin_log` VALUES (158, 0, 'Unknown', '/MvYLchonaj.php/index/logout', '', '{\"__token__\":\"***\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756074);
INSERT INTO `cf_admin_log` VALUES (159, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"tuvm\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756084);
INSERT INTO `cf_admin_log` VALUES (160, 1, 'admin', '/MvYLchonaj.php/auth/group/roletree', '权限管理 / 角色组', '{\"id\":\"6\",\"pid\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756095);
INSERT INTO `cf_admin_log` VALUES (161, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"0\",\"pid\":\"0\",\"name\":\"car_server\\/add\",\"title\":\"添加\",\"url\":\"\",\"icon\":\"fa fa-circle-o\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756149);
INSERT INTO `cf_admin_log` VALUES (162, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"0\",\"pid\":\"107\",\"name\":\"car_server\\/add\",\"title\":\"添加\",\"url\":\"\",\"icon\":\"fa fa-circle-o\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756158);
INSERT INTO `cf_admin_log` VALUES (163, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"0\",\"pid\":\"107\",\"name\":\"car_server\\/edit\",\"title\":\"编辑\",\"url\":\"\",\"icon\":\"fa fa-circle-o\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756172);
INSERT INTO `cf_admin_log` VALUES (164, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"0\",\"pid\":\"107\",\"name\":\"car_server\\/del\",\"title\":\"删除\",\"url\":\"\",\"icon\":\"fa fa-circle-o\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756188);
INSERT INTO `cf_admin_log` VALUES (165, 1, 'admin', '/MvYLchonaj.php/auth/group/roletree', '权限管理 / 角色组', '{\"id\":\"6\",\"pid\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756194);
INSERT INTO `cf_admin_log` VALUES (166, 1, 'admin', '/MvYLchonaj.php/auth/group/roletree', '权限管理 / 角色组', '{\"id\":\"6\",\"pid\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756199);
INSERT INTO `cf_admin_log` VALUES (167, 1, 'admin', '/MvYLchonaj.php/auth/group/edit/ids/6?dialog=1', '权限管理 / 角色组 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"rules\":\"97,98,107,108,109,110\",\"pid\":\"1\",\"name\":\"车服务商\",\"status\":\"normal\"},\"ids\":\"6\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756207);
INSERT INTO `cf_admin_log` VALUES (168, 0, 'Unknown', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/auth/group?ref=addtabs', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/auth\\/group?ref=addtabs\",\"__token__\":\"***\",\"username\":\"fwscs\",\"password\":\"***\",\"captcha\":\"tplj\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756227);
INSERT INTO `cf_admin_log` VALUES (169, 2, 'fwscs', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/auth/group?ref=addtabs', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/auth\\/group?ref=addtabs\",\"__token__\":\"***\",\"username\":\"fwscs\",\"password\":\"***\",\"captcha\":\"5eg4\",\"keeplogin\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756247);
INSERT INTO `cf_admin_log` VALUES (170, 1, 'admin', '/MvYLchonaj.php/auth/group/roletree', '权限管理 / 角色组', '{\"id\":\"6\",\"pid\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756262);
INSERT INTO `cf_admin_log` VALUES (171, 1, 'admin', '/MvYLchonaj.php/auth/group/edit/ids/6?dialog=1', '权限管理 / 角色组 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"rules\":\"108,109,110,107,97\",\"pid\":\"1\",\"name\":\"车服务商\",\"status\":\"normal\"},\"ids\":\"6\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756271);
INSERT INTO `cf_admin_log` VALUES (172, 0, 'Unknown', '/MvYLchonaj.php/index/logout', '', '{\"__token__\":\"***\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756298);
INSERT INTO `cf_admin_log` VALUES (173, 0, 'Unknown', '/MvYLchonaj.php/index/login', '', '{\"__token__\":\"***\",\"username\":\"fwscs\",\"password\":\"***\",\"captcha\":\"i2k8\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756309);
INSERT INTO `cf_admin_log` VALUES (174, 2, 'fwscs', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"fwscs\",\"password\":\"***\",\"captcha\":\"frrf\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756316);
INSERT INTO `cf_admin_log` VALUES (175, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756320);
INSERT INTO `cf_admin_log` VALUES (176, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756322);
INSERT INTO `cf_admin_log` VALUES (177, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"0\",\"pid\":\"98\",\"name\":\"server_cate\\/two\",\"title\":\"二级分类\",\"url\":\"\",\"icon\":\"fa fa-circle-o\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756353);
INSERT INTO `cf_admin_log` VALUES (178, 1, 'admin', '/MvYLchonaj.php/auth/group/roletree', '权限管理 / 角色组', '{\"id\":\"6\",\"pid\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756359);
INSERT INTO `cf_admin_log` VALUES (179, 1, 'admin', '/MvYLchonaj.php/auth/group/edit/ids/6?dialog=1', '权限管理 / 角色组 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"rules\":\"97,98,107,108,109,110,111\",\"pid\":\"1\",\"name\":\"车服务商\",\"status\":\"normal\"},\"ids\":\"6\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776756362);
INSERT INTO `cf_admin_log` VALUES (180, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756367);
INSERT INTO `cf_admin_log` VALUES (181, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"q_word\":[\"weixi\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"weixi\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756376);
INSERT INTO `cf_admin_log` VALUES (182, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"q_word\":[\"维修\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"维修\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756378);
INSERT INTO `cf_admin_log` VALUES (183, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"q_word\":[\"\"],\"pageNumber\":\"1\",\"pageSize\":\"10\",\"andOr\":\"OR \",\"orderBy\":[[\"name\",\"ASC\"]],\"searchTable\":\"tbl\",\"showField\":\"name\",\"keyField\":\"id\",\"searchField\":[\"name\"],\"name\":\"\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756382);
INSERT INTO `cf_admin_log` VALUES (184, 2, 'fwscs', '/MvYLchonaj.php/car_server/add?dialog=1', '添加', '{\"dialog\":\"1\",\"row\":{\"server_cate_id\":\"9\",\"name\":\"维修预约\",\"desc\":\"维修预约\",\"contrnt\":\"维修预约\",\"price\":\"199\",\"weigh\":\"1\",\"switch\":\"1\",\"sales\":\"0\",\"create_time\":\"2026-04-21 15:26:06\",\"update_time\":\"2026-04-21 15:26:06\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776756389);
INSERT INTO `cf_admin_log` VALUES (185, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776757558);
INSERT INTO `cf_admin_log` VALUES (186, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776757588);
INSERT INTO `cf_admin_log` VALUES (187, 1, 'admin', '/MvYLchonaj.php/addon/install', '插件管理', '{\"name\":\"summernote\",\"force\":\"0\",\"uid\":\"68865\",\"token\":\"***\",\"version\":\"1.2.2\",\"faversion\":\"1.6.1.20250430\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776757863);
INSERT INTO `cf_admin_log` VALUES (188, 1, 'admin', '/MvYLchonaj.php/addon/state', '插件管理 / 禁用启用', '{\"name\":\"summernote\",\"action\":\"enable\",\"force\":\"0\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776757863);
INSERT INTO `cf_admin_log` VALUES (189, 2, 'fwscs', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 1776757871);
INSERT INTO `cf_admin_log` VALUES (190, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776758025);
INSERT INTO `cf_admin_log` VALUES (191, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776758041);
INSERT INTO `cf_admin_log` VALUES (192, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776758052);
INSERT INTO `cf_admin_log` VALUES (193, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776758170);
INSERT INTO `cf_admin_log` VALUES (194, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776758252);
INSERT INTO `cf_admin_log` VALUES (195, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776758384);
INSERT INTO `cf_admin_log` VALUES (196, 0, 'Unknown', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/car_server/edit/ids/1?dialog=1', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/car_server\\/edit\\/ids\\/1?dialog=1\",\"__token__\":\"***\",\"username\":\"19935992244\",\"password\":\"***\",\"captcha\":\"8rjf\",\"keeplogin\":\"1\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776768982);
INSERT INTO `cf_admin_log` VALUES (197, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"ij7q\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776768989);
INSERT INTO `cf_admin_log` VALUES (198, 1, 'admin', '/MvYLchonaj.php/server_cate/two', '二级分类', '{\"searchTable\":\"tbl\",\"searchKey\":\"id\",\"searchValue\":\"9\",\"orderBy\":[[\"name\",\"ASC\"]],\"showField\":\"name\",\"keyField\":\"id\",\"keyValue\":\"9\",\"searchField\":[\"name\"]}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776768993);
INSERT INTO `cf_admin_log` VALUES (199, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"ns66\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845551);
INSERT INTO `cf_admin_log` VALUES (200, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"97\",\"name\":\"user_car\\/index\",\"title\":\"车辆管理\",\"url\":\"\",\"icon\":\"fa fa-list\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845633);
INSERT INTO `cf_admin_log` VALUES (201, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845637);
INSERT INTO `cf_admin_log` VALUES (202, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user_car\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845642);
INSERT INTO `cf_admin_log` VALUES (203, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845774);
INSERT INTO `cf_admin_log` VALUES (204, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845774);
INSERT INTO `cf_admin_log` VALUES (205, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845774);
INSERT INTO `cf_admin_log` VALUES (206, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845774);
INSERT INTO `cf_admin_log` VALUES (207, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845781);
INSERT INTO `cf_admin_log` VALUES (208, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845781);
INSERT INTO `cf_admin_log` VALUES (209, 1, 'admin', '/MvYLchonaj.php/command/command/action/command', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_user_car\",\"controller\":\"UserCar\",\"model\":\"UserCar\",\"fields\":[\"id\",\"image\",\"name\",\"car_num\",\"type\",\"seating_capacity\",\"car_type\",\"vl_validity_period\",\"insurance_validity_period\",\"vl_image\",\"insurance_policy_images\"],\"relation\":{\"2\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"command\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845790);
INSERT INTO `cf_admin_log` VALUES (210, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_user_car\",\"controller\":\"UserCar\",\"model\":\"UserCar\",\"fields\":[\"id\",\"image\",\"name\",\"car_num\",\"type\",\"seating_capacity\",\"car_type\",\"vl_validity_period\",\"insurance_validity_period\",\"vl_image\",\"insurance_policy_images\"],\"relation\":{\"2\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '1.80.219.47', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776845791);
INSERT INTO `cf_admin_log` VALUES (211, 1, 'admin', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/user/user?addtabs=1', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/user\\/user?addtabs=1\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"daym\"}', '1.80.216.35', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776846640);
INSERT INTO `cf_admin_log` VALUES (212, 1, 'admin', '/MvYLchonaj.php/user/user/edit/ids/1?dialog=1', '会员管理 / 会员管理 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"id\":\"1\",\"username\":\"admin\",\"nickname\":\"admin\",\"password\":\"***\",\"mobile\":\"13000000000\",\"avatar\":\"\\/assets\\/img\\/avatar.png\",\"gender\":\"0\",\"birthday\":\"2017-04-08\",\"money\":\"0.00\",\"score\":\"0\",\"status\":\"normal\"},\"ids\":\"1\"}', '1.80.216.35', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776846790);
INSERT INTO `cf_admin_log` VALUES (213, 1, 'admin', '/MvYLchonaj.php/user/user/edit/ids/1?dialog=1', '会员管理 / 会员管理 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"id\":\"1\",\"username\":\"admin\",\"nickname\":\"admin\",\"password\":\"***\",\"mobile\":\"13000000000\",\"avatar\":\"\\/assets\\/img\\/avatar.png\",\"gender\":\"0\",\"birthday\":\"2017-04-08\",\"money\":\"0.00\",\"score\":\"0\",\"status\":\"normal\"},\"ids\":\"1\"}', '1.80.216.35', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776847082);
INSERT INTO `cf_admin_log` VALUES (214, 1, 'admin', '/MvYLchonaj.php/user/user/edit/ids/1?dialog=1', '会员管理 / 会员管理 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"id\":\"1\",\"username\":\"admin\",\"nickname\":\"admin\",\"password\":\"***\",\"mobile\":\"13000000000\",\"avatar\":\"\\/assets\\/img\\/avatar.png\",\"gender\":\"0\",\"birthday\":\"2017-04-08\",\"money\":\"0.00\",\"score\":\"0\",\"status\":\"normal\"},\"ids\":\"1\"}', '1.80.216.35', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776847089);
INSERT INTO `cf_admin_log` VALUES (215, 1, 'admin', '/MvYLchonaj.php/user/user/edit/ids/1?dialog=1', '会员管理 / 会员管理 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"id\":\"1\",\"username\":\"admin\",\"nickname\":\"admin\",\"password\":\"***\",\"mobile\":\"13000000000\",\"avatar\":\"\\/assets\\/img\\/avatar.png\",\"gender\":\"0\",\"birthday\":\"2017-04-08\",\"money\":\"0.00\",\"score\":\"0\",\"status\":\"normal\"},\"ids\":\"1\"}', '1.80.216.35', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776847097);
INSERT INTO `cf_admin_log` VALUES (216, 1, 'admin', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/auth/rule?addtabs=1', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/auth\\/rule?addtabs=1\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"tkqm\",\"keeplogin\":\"1\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853697);
INSERT INTO `cf_admin_log` VALUES (217, 1, 'admin', '/MvYLchonaj.php/auth/rule/edit/ids/112?dialog=1', '权限管理 / 菜单规则 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"97\",\"name\":\"user_car\\/index\",\"title\":\"车辆管理\",\"url\":\"\",\"icon\":\"fa fa-car\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"},\"ids\":\"112\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853714);
INSERT INTO `cf_admin_log` VALUES (218, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"97\",\"name\":\"car_owner_certification\\/index\",\"title\":\"车主认证管理\",\"url\":\"\",\"icon\":\"fa fa-group\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853751);
INSERT INTO `cf_admin_log` VALUES (219, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853765);
INSERT INTO `cf_admin_log` VALUES (220, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_car_owner_certification\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853771);
INSERT INTO `cf_admin_log` VALUES (221, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853804);
INSERT INTO `cf_admin_log` VALUES (222, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853804);
INSERT INTO `cf_admin_log` VALUES (223, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853804);
INSERT INTO `cf_admin_log` VALUES (224, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853804);
INSERT INTO `cf_admin_log` VALUES (225, 1, 'admin', '/MvYLchonaj.php/command/command/action/command', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_car_owner_certification\",\"controller\":\"CarOwnerCertification\",\"model\":\"CarOwnerCertification\",\"fields\":[\"id\",\"name\",\"gender\",\"mobile\",\"id_card_number\",\"validity_period_time\",\"id_card_positive\",\"id_card_back_side\",\"vehicle_license\",\"status\",\"reason_rejection\",\"create_time\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"command\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853812);
INSERT INTO `cf_admin_log` VALUES (226, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_car_owner_certification\",\"controller\":\"CarOwnerCertification\",\"model\":\"CarOwnerCertification\",\"fields\":[\"id\",\"name\",\"gender\",\"mobile\",\"id_card_number\",\"validity_period_time\",\"id_card_positive\",\"id_card_back_side\",\"vehicle_license\",\"status\",\"reason_rejection\",\"create_time\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776853812);
INSERT INTO `cf_admin_log` VALUES (227, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"97\",\"name\":\"rent_car\\/index\",\"title\":\"租车管理\",\"url\":\"\",\"icon\":\"fa fa-truck\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911144);
INSERT INTO `cf_admin_log` VALUES (228, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911155);
INSERT INTO `cf_admin_log` VALUES (229, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911168);
INSERT INTO `cf_admin_log` VALUES (230, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911168);
INSERT INTO `cf_admin_log` VALUES (231, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911168);
INSERT INTO `cf_admin_log` VALUES (232, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin_log\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911168);
INSERT INTO `cf_admin_log` VALUES (233, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user_car\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911174);
INSERT INTO `cf_admin_log` VALUES (234, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user_car\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911174);
INSERT INTO `cf_admin_log` VALUES (235, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_rent_car\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911194);
INSERT INTO `cf_admin_log` VALUES (236, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911196);
INSERT INTO `cf_admin_log` VALUES (237, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911196);
INSERT INTO `cf_admin_log` VALUES (238, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911196);
INSERT INTO `cf_admin_log` VALUES (239, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911196);
INSERT INTO `cf_admin_log` VALUES (240, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user_car\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911198);
INSERT INTO `cf_admin_log` VALUES (241, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user_car\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911198);
INSERT INTO `cf_admin_log` VALUES (242, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911214);
INSERT INTO `cf_admin_log` VALUES (243, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911214);
INSERT INTO `cf_admin_log` VALUES (244, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911214);
INSERT INTO `cf_admin_log` VALUES (245, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911214);
INSERT INTO `cf_admin_log` VALUES (246, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911217);
INSERT INTO `cf_admin_log` VALUES (247, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911217);
INSERT INTO `cf_admin_log` VALUES (248, 1, 'admin', '/MvYLchonaj.php/command/command/action/command', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_rent_car\",\"controller\":\"RentCar\",\"model\":\"RentCar\",\"fields\":[\"id\",\"type\",\"rent\",\"deposit\",\"start_time\",\"end_time\",\"delivery_method\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_user_car\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"car_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"image\",\"name\",\"car_num\"]},\"4\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\",\"mobile\",\"avatar\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"command\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911237);
INSERT INTO `cf_admin_log` VALUES (249, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_rent_car\",\"controller\":\"RentCar\",\"model\":\"RentCar\",\"fields\":[\"id\",\"type\",\"rent\",\"deposit\",\"start_time\",\"end_time\",\"delivery_method\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_user_car\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"car_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"image\",\"name\",\"car_num\"]},\"4\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\",\"mobile\",\"avatar\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '219.144.204.111', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776911238);
INSERT INTO `cf_admin_log` VALUES (250, 1, 'admin', '/MvYLchonaj.php/index/login?url=/MvYLchonaj.php/auth/rule/add?dialog=1', '登录', '{\"url\":\"\\/MvYLchonaj.php\\/auth\\/rule\\/add?dialog=1\",\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"2qmq\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776926449);
INSERT INTO `cf_admin_log` VALUES (251, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"fuwushang\",\"title\":\"车服务商管理\",\"url\":\"\",\"icon\":\"fa fa-handshake-o\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776926497);
INSERT INTO `cf_admin_log` VALUES (252, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"service_provider\\/index\",\"title\":\"服务商管理\",\"url\":\"\",\"icon\":\"fa fa-list\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927349);
INSERT INTO `cf_admin_log` VALUES (253, 1, 'admin', '/MvYLchonaj.php/auth/rule/edit/ids/116?dialog=1', '权限管理 / 菜单规则 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"115\",\"name\":\"service_provider\\/index\",\"title\":\"服务商管理\",\"url\":\"\",\"icon\":\"fa fa-list\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"},\"ids\":\"116\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927356);
INSERT INTO `cf_admin_log` VALUES (254, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927371);
INSERT INTO `cf_admin_log` VALUES (255, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_service_provider\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927373);
INSERT INTO `cf_admin_log` VALUES (256, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927573);
INSERT INTO `cf_admin_log` VALUES (257, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927573);
INSERT INTO `cf_admin_log` VALUES (258, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927573);
INSERT INTO `cf_admin_log` VALUES (259, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927573);
INSERT INTO `cf_admin_log` VALUES (260, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927577);
INSERT INTO `cf_admin_log` VALUES (261, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927577);
INSERT INTO `cf_admin_log` VALUES (262, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927620);
INSERT INTO `cf_admin_log` VALUES (263, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_service_provider\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927621);
INSERT INTO `cf_admin_log` VALUES (264, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927640);
INSERT INTO `cf_admin_log` VALUES (265, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927640);
INSERT INTO `cf_admin_log` VALUES (266, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927640);
INSERT INTO `cf_admin_log` VALUES (267, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927640);
INSERT INTO `cf_admin_log` VALUES (268, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927643);
INSERT INTO `cf_admin_log` VALUES (269, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_server_cate\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927643);
INSERT INTO `cf_admin_log` VALUES (270, 1, 'admin', '/MvYLchonaj.php/command/command/action/command', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_service_provider\",\"controller\":\"ServiceProvider\",\"model\":\"ServiceProvider\",\"fields\":[\"id\",\"image\",\"name\",\"cate_id\",\"address\",\"mobile\",\"business_hours\",\"desc\",\"unified_credit_code\",\"legal_representative\",\"document_type\",\"id_number\",\"business_license_image\",\"industry_license\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"command\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927762);
INSERT INTO `cf_admin_log` VALUES (271, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_service_provider\",\"controller\":\"ServiceProvider\",\"model\":\"ServiceProvider\",\"fields\":[\"id\",\"image\",\"name\",\"cate_id\",\"address\",\"mobile\",\"business_hours\",\"desc\",\"unified_credit_code\",\"legal_representative\",\"document_type\",\"id_number\",\"business_license_image\",\"industry_license\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927762);
INSERT INTO `cf_admin_log` VALUES (272, 1, 'admin', '/MvYLchonaj.php/command/execute/ids/6', '在线命令管理 / 再次执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_service_provider\",\"controller\":\"ServiceProvider\",\"model\":\"ServiceProvider\",\"fields\":[\"id\",\"image\",\"name\",\"cate_id\",\"address\",\"mobile\",\"business_hours\",\"desc\",\"unified_credit_code\",\"legal_representative\",\"document_type\",\"id_number\",\"business_license_image\",\"industry_license\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"ids\":\"6\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776927824);
INSERT INTO `cf_admin_log` VALUES (273, 1, 'admin', '/MvYLchonaj.php/general/config/check', '常规管理 / 系统配置', '{\"row\":{\"name\":\"商家平台入驻合同\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933621);
INSERT INTO `cf_admin_log` VALUES (274, 1, 'admin', '/MvYLchonaj.php/general.config/add', '常规管理 / 系统配置 / 添加', '{\"__token__\":\"***\",\"row\":{\"group\":\"basic\",\"type\":\"editor\",\"name\":\"商家平台入驻合同\",\"title\":\"settlement_contract\",\"setting\":{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"},\"value\":\"\",\"content\":\"value1|title1\\r\\nvalue2|title2\",\"tip\":\"\",\"rule\":\"\",\"visible\":\"\",\"extend\":\"\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933634);
INSERT INTO `cf_admin_log` VALUES (275, 1, 'admin', '/MvYLchonaj.php/general/config/check', '常规管理 / 系统配置', '{\"row\":{\"name\":\"settlement_contract\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933683);
INSERT INTO `cf_admin_log` VALUES (276, 1, 'admin', '/MvYLchonaj.php/general/config/check', '常规管理 / 系统配置', '{\"row\":{\"name\":\"settlement_contract_notice\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933695);
INSERT INTO `cf_admin_log` VALUES (277, 1, 'admin', '/MvYLchonaj.php/general.config/add', '常规管理 / 系统配置 / 添加', '{\"__token__\":\"***\",\"row\":{\"group\":\"basic\",\"type\":\"editor\",\"name\":\"settlement_contract_notice\",\"title\":\"商家入驻合同须知\",\"setting\":{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"},\"value\":\"\",\"content\":\"value1|title1\\r\\nvalue2|title2\",\"tip\":\"\",\"rule\":\"\",\"visible\":\"\",\"extend\":\"\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933705);
INSERT INTO `cf_admin_log` VALUES (278, 1, 'admin', '/MvYLchonaj.php/general.config/edit', '常规管理 / 系统配置 / 编辑', '{\"__token__\":\"***\",\"row\":{\"name\":\"享悠车坊\",\"beian\":\"\",\"version\":\"1.0.2\",\"timezone\":\"Asia\\/Shanghai\",\"forbiddenip\":\"\",\"languages\":\"{&quot;backend&quot;:&quot;zh-cn&quot;,&quot;frontend&quot;:&quot;zh-cn&quot;}\",\"fixedpage\":\"dashboard\",\"user_agreement\":\"用户协议\",\"privacy_policy\":\"隐私协议\",\"商家平台入驻合同\":\"\",\"settlement_contract_notice\":\"保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933728);
INSERT INTO `cf_admin_log` VALUES (279, 1, 'admin', '/MvYLchonaj.php/general.config/edit', '常规管理 / 系统配置 / 编辑', '{\"__token__\":\"***\",\"row\":{\"name\":\"享悠车坊\",\"beian\":\"\",\"version\":\"1.0.2\",\"timezone\":\"Asia\\/Shanghai\",\"forbiddenip\":\"\",\"languages\":\"{&quot;backend&quot;:&quot;zh-cn&quot;,&quot;frontend&quot;:&quot;zh-cn&quot;}\",\"fixedpage\":\"dashboard\",\"user_agreement\":\"用户协议\",\"privacy_policy\":\"隐私协议\",\"settlement_contract\":\"商家平台入驻合同\",\"settlement_contract_notice\":\"保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933759);
INSERT INTO `cf_admin_log` VALUES (280, 1, 'admin', '/MvYLchonaj.php/general/config/check', '常规管理 / 系统配置', '{\"row\":{\"name\":\"settlement_contract\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933814);
INSERT INTO `cf_admin_log` VALUES (281, 1, 'admin', '/MvYLchonaj.php/general/config/check', '常规管理 / 系统配置', '{\"row\":{\"name\":\"settlement_contract_year\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933826);
INSERT INTO `cf_admin_log` VALUES (282, 1, 'admin', '/MvYLchonaj.php/general.config/add', '常规管理 / 系统配置 / 添加', '{\"__token__\":\"***\",\"row\":{\"group\":\"basic\",\"type\":\"number\",\"name\":\"settlement_contract_year\",\"title\":\"商家入驻默认年限\",\"setting\":{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"},\"value\":\"1\",\"content\":\"value1|title1\\r\\nvalue2|title2\",\"tip\":\"\",\"rule\":\"\",\"visible\":\"\",\"extend\":\"\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776933845);
INSERT INTO `cf_admin_log` VALUES (283, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"contract\\/index\",\"title\":\"合同签约管理\",\"url\":\"\",\"icon\":\"fa fa-tasks\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939661);
INSERT INTO `cf_admin_log` VALUES (284, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939675);
INSERT INTO `cf_admin_log` VALUES (285, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_contract\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939677);
INSERT INTO `cf_admin_log` VALUES (286, 1, 'admin', '/MvYLchonaj.php/auth/rule/edit/ids/117?dialog=1', '权限管理 / 菜单规则 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"hetong\",\"title\":\"合同签约管理\",\"url\":\"\",\"icon\":\"fa fa-tasks\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"},\"ids\":\"117\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939703);
INSERT INTO `cf_admin_log` VALUES (287, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"0\",\"name\":\"contract\\/index\",\"title\":\"商户入驻签约管理\",\"url\":\"\",\"icon\":\"fa fa-list\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939728);
INSERT INTO `cf_admin_log` VALUES (288, 1, 'admin', '/MvYLchonaj.php/auth/rule/edit/ids/118?dialog=1', '权限管理 / 菜单规则 / 编辑', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"117\",\"name\":\"contract\\/index\",\"title\":\"商户入驻签约管理\",\"url\":\"\",\"icon\":\"fa fa-list\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"},\"ids\":\"118\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939738);
INSERT INTO `cf_admin_log` VALUES (289, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939753);
INSERT INTO `cf_admin_log` VALUES (290, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_contract\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939758);
INSERT INTO `cf_admin_log` VALUES (291, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939781);
INSERT INTO `cf_admin_log` VALUES (292, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939781);
INSERT INTO `cf_admin_log` VALUES (293, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939781);
INSERT INTO `cf_admin_log` VALUES (294, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_admin\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776939782);
INSERT INTO `cf_admin_log` VALUES (295, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776940031);
INSERT INTO `cf_admin_log` VALUES (296, 1, 'admin', '/MvYLchonaj.php/command/get_field_list', '在线命令管理', '{\"table\":\"cf_user\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776940031);
INSERT INTO `cf_admin_log` VALUES (297, 1, 'admin', '/MvYLchonaj.php/command/command/action/command', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_contract\",\"controller\":\"Contract\",\"model\":\"Contract\",\"fields\":[\"id\",\"user_id\",\"sn\",\"data\",\"signature_image\",\"create_time\"],\"relation\":{\"2\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\",\"avatar\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"command\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776940041);
INSERT INTO `cf_admin_log` VALUES (298, 1, 'admin', '/MvYLchonaj.php/command/command/action/execute', '在线命令管理 / 生成并执行命令', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_contract\",\"controller\":\"Contract\",\"model\":\"Contract\",\"fields\":[\"id\",\"user_id\",\"sn\",\"data\",\"signature_image\",\"create_time\"],\"relation\":{\"2\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\",\"avatar\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\",\"action\":\"execute\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776940041);
INSERT INTO `cf_admin_log` VALUES (299, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"c6qx\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776992007);
INSERT INTO `cf_admin_log` VALUES (300, 0, 'Unknown', '/MvYLchonaj.php/index/logout', '', '{\"__token__\":\"***\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776992012);
INSERT INTO `cf_admin_log` VALUES (301, 1, 'admin', '/MvYLchonaj.php/index/login', '登录', '{\"__token__\":\"***\",\"username\":\"admin\",\"password\":\"***\",\"captcha\":\"evku\",\"keeplogin\":\"1\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776992020);
INSERT INTO `cf_admin_log` VALUES (302, 1, 'admin', '/MvYLchonaj.php/auth/rule/add?dialog=1', '权限管理 / 菜单规则 / 添加', '{\"dialog\":\"1\",\"__token__\":\"***\",\"row\":{\"ismenu\":\"1\",\"pid\":\"115\",\"name\":\"service_provider\\/applicationLists\",\"title\":\"服务商申请列表\",\"url\":\"\",\"icon\":\"fa fa-list\",\"condition\":\"\",\"menutype\":\"addtabs\",\"extend\":\"\",\"remark\":\"\",\"weigh\":\"0\",\"status\":\"normal\"}}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776992490);
INSERT INTO `cf_admin_log` VALUES (303, 1, 'admin', '/MvYLchonaj.php/auth/rule/multi', '权限管理 / 菜单规则', '{\"action\":\"\",\"ids\":\"119\",\"params\":\"ismenu=0\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776995384);
INSERT INTO `cf_admin_log` VALUES (304, 1, 'admin', '/MvYLchonaj.php/service_provider/audit/ids/1?dialog=1', '', '{\"dialog\":\"1\",\"status\":\"1\",\"reject_reason\":\"\",\"ids\":\"1\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776998046);
INSERT INTO `cf_admin_log` VALUES (305, 1, 'admin', '/MvYLchonaj.php/service_provider/audit/ids/1?dialog=1', '', '{\"dialog\":\"1\",\"status\":\"1\",\"reject_reason\":\"\",\"ids\":\"1\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776998084);
INSERT INTO `cf_admin_log` VALUES (306, 1, 'admin', '/MvYLchonaj.php/service_provider/audit/ids/1?dialog=1', '', '{\"dialog\":\"1\",\"status\":\"1\",\"reject_reason\":\"\",\"ids\":\"1\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1776999658);
INSERT INTO `cf_admin_log` VALUES (307, 1, 'admin', '/MvYLchonaj.php/service_provider/audit/ids/1?dialog=1', '', '{\"dialog\":\"1\",\"status\":\"1\",\"reject_reason\":\"\",\"ids\":\"1\"}', '1.80.216.222', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36 Edg/147.0.0.0', 1777000100);

-- ----------------------------
-- Table structure for cf_area
-- ----------------------------
DROP TABLE IF EXISTS `cf_area`;
CREATE TABLE `cf_area`  (
  `id` int(10) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `pid` int(10) NULL DEFAULT NULL COMMENT '父id',
  `shortname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '简称',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `mergename` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '全称',
  `level` tinyint(4) NULL DEFAULT NULL COMMENT '层级:1=省,2=市,3=区/县',
  `pinyin` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '拼音',
  `code` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '长途区号',
  `zip` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '邮编',
  `first` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '首字母',
  `lng` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '经度',
  `lat` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '纬度',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `pid`(`pid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '地区表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_area
-- ----------------------------

-- ----------------------------
-- Table structure for cf_attachment
-- ----------------------------
DROP TABLE IF EXISTS `cf_attachment`;
CREATE TABLE `cf_attachment`  (
  `id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `category` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '类别',
  `admin_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '管理员ID',
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '会员ID',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '物理路径',
  `imagewidth` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '宽度',
  `imageheight` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '高度',
  `imagetype` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '图片类型',
  `imageframes` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '图片帧数',
  `filename` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '文件名称',
  `filesize` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '文件大小',
  `mimetype` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'mime类型',
  `extparam` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '透传数据',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建日期',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `uploadtime` bigint(16) NULL DEFAULT NULL COMMENT '上传时间',
  `storage` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'local' COMMENT '存储位置',
  `sha1` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '文件 sha1编码',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 15 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '附件表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_attachment
-- ----------------------------
INSERT INTO `cf_attachment` VALUES (1, '', 1, 0, '/assets/img/qrcode.png', 150, 150, 'png', 0, 'qrcode.png', 21859, 'image/png', '', 1491635035, 1491635035, 1491635035, 'local', '17163603d0263e4838b9387ff2cd4877e8b018f6');
INSERT INTO `cf_attachment` VALUES (2, '', 1, 0, '/uploads/20260403/ea547ba8e378c01290bcf3bb770c7cab.png', 346, 161, 'png', 0, 'banner 1.png', 77443, 'image/png', '', 1775205203, 1775205203, 1775205203, 'local', 'a0ee55d0c34260c5cb003098627163d136d2d6c1');
INSERT INTO `cf_attachment` VALUES (3, '', 1, 0, '/uploads/20260403/d28e10d31b9a89ea5ce9d111b7919cc6.png', 51, 74, 'png', 0, 'Frame 445（1）.png', 4880, 'image/png', '', 1775205401, 1775205401, 1775205401, 'local', '151bcf5d190ad103e8ba6710ec3a3b8ee9518eb5');
INSERT INTO `cf_attachment` VALUES (4, '', 1, 0, '/uploads/20260403/726799bc0eb97cf2bf5c7dd67b713428.png', 51, 74, 'png', 0, 'Frame 445.png', 4822, 'image/png', '', 1775205401, 1775205401, 1775205401, 'local', '227e7883a342cda618dd70b9f27356ded9a96d67');
INSERT INTO `cf_attachment` VALUES (5, '', 1, 0, '/uploads/20260403/237101a093eeaf4998c132d832415ffc.png', 51, 74, 'png', 0, 'Frame 446（1）.png', 5094, 'image/png', '', 1775205401, 1775205401, 1775205401, 'local', 'f91c5f29b9b58c1e1cb866e5888db7ea9f3c745f');
INSERT INTO `cf_attachment` VALUES (6, '', 1, 0, '/uploads/20260403/dbe9c73b9efa98f00d9a3430f9baa096.png', 51, 74, 'png', 0, 'Frame 446.png', 4838, 'image/png', '', 1775205401, 1775205401, 1775205401, 'local', 'e513be0075da760f666d5498247f4e00ae8c753d');
INSERT INTO `cf_attachment` VALUES (7, '', 1, 0, '/uploads/20260403/64fb5a6263cfb6203cd0fdab7043c051.png', 51, 74, 'png', 0, 'Frame 447（1）.png', 5215, 'image/png', '', 1775205401, 1775205401, 1775205401, 'local', '0c3b3346f7dfdfe5f35ff4d6564212d79a55a70c');
INSERT INTO `cf_attachment` VALUES (8, '', 1, 0, '/uploads/20260403/0b5e7a25918cb42b11e4849c050d6ce4.png', 51, 74, 'png', 0, 'Frame 447.png', 4323, 'image/png', '', 1775205401, 1775205401, 1775205401, 'local', '04b52a0470157e140e193c1fc21a414bfbc25384');
INSERT INTO `cf_attachment` VALUES (9, '', 1, 0, '/uploads/20260403/ceb68765606faa64e1351bf8d2c28988.png', 51, 74, 'png', 0, 'Frame 448（1）.png', 4325, 'image/png', '', 1775205401, 1775205401, 1775205401, 'local', 'a195de9d391c0ecc3fc292022574c2ebc8c30227');
INSERT INTO `cf_attachment` VALUES (10, '', 1, 0, '/uploads/20260403/f9cb9a1c505185b8164baba8fdc1be79.png', 51, 74, 'png', 0, 'Frame 448.png', 4769, 'image/png', '', 1775205402, 1775205402, 1775205402, 'local', '6acddfafc9987f34490d47a52d8fa1ce5ea2e5ee');
INSERT INTO `cf_attachment` VALUES (11, '', 1, 0, '/uploads/20260403/863f730dd308feb55cd1a7172a43064c.png', 51, 74, 'png', 0, 'Frame 449（1）.png', 4491, 'image/png', '', 1775205402, 1775205402, 1775205402, 'local', '97c8bc37273eceb27977fe27f44eff61b6bc22e5');
INSERT INTO `cf_attachment` VALUES (12, '', 1, 0, '/uploads/20260403/5004d457e353de4aa4f3ceaed6abbde0.png', 51, 74, 'png', 0, 'Frame 449.png', 4559, 'image/png', '', 1775205402, 1775205402, 1775205402, 'local', 'c70dec43a88ee8234e48e8b620a5972eef54e854');
INSERT INTO `cf_attachment` VALUES (13, '', 0, 1, '/uploads/20260422/7ca34f2cfc465f2453050845d6d85647.jpg', 500, 400, 'jpg', 0, 'ceshi.jpg', 9020, 'image/jpeg', '', 1776847746, 1776847746, 1776847746, 'local', 'f01c166645a462c340f4b7799b49a1999fa7b89a');
INSERT INTO `cf_attachment` VALUES (14, '', 0, 1, '/uploads/20260423/7ca34f2cfc465f2453050845d6d85647.jpg', 500, 400, 'jpg', 0, 'ceshi.jpg', 9020, 'image/jpeg', '', 1776930710, 1776930710, 1776930710, 'local', 'f01c166645a462c340f4b7799b49a1999fa7b89a');

-- ----------------------------
-- Table structure for cf_auth_group
-- ----------------------------
DROP TABLE IF EXISTS `cf_auth_group`;
CREATE TABLE `cf_auth_group`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pid` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '父组别',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '组名',
  `rules` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '规则ID',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '分组表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_auth_group
-- ----------------------------
INSERT INTO `cf_auth_group` VALUES (1, 0, 'Admin group', '*', 1491635035, 1491635035, 'normal');
INSERT INTO `cf_auth_group` VALUES (6, 1, '车服务商', '97,98,107,108,109,110,111', 1776738589, 1776756362, 'normal');

-- ----------------------------
-- Table structure for cf_auth_group_access
-- ----------------------------
DROP TABLE IF EXISTS `cf_auth_group_access`;
CREATE TABLE `cf_auth_group_access`  (
  `uid` int(10) UNSIGNED NOT NULL COMMENT '会员ID',
  `group_id` int(10) UNSIGNED NOT NULL COMMENT '级别ID',
  UNIQUE INDEX `uid_group_id`(`uid`, `group_id`) USING BTREE,
  INDEX `uid`(`uid`) USING BTREE,
  INDEX `group_id`(`group_id`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '权限分组表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_auth_group_access
-- ----------------------------
INSERT INTO `cf_auth_group_access` VALUES (1, 1);
INSERT INTO `cf_auth_group_access` VALUES (2, 6);
INSERT INTO `cf_auth_group_access` VALUES (3, 1);

-- ----------------------------
-- Table structure for cf_auth_rule
-- ----------------------------
DROP TABLE IF EXISTS `cf_auth_rule`;
CREATE TABLE `cf_auth_rule`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `type` enum('menu','file') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'file' COMMENT 'menu为菜单,file为权限节点',
  `pid` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '父ID',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '规则名称',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '规则名称',
  `icon` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '图标',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '规则URL',
  `condition` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '条件',
  `remark` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  `ismenu` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '是否为菜单',
  `menutype` enum('addtabs','blank','dialog','ajax') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '菜单类型',
  `extend` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '扩展属性',
  `py` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '拼音首字母',
  `pinyin` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '拼音',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) NOT NULL DEFAULT 0 COMMENT '权重',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE,
  INDEX `pid`(`pid`) USING BTREE,
  INDEX `weigh`(`weigh`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 120 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '节点表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_auth_rule
-- ----------------------------
INSERT INTO `cf_auth_rule` VALUES (1, 'file', 0, 'dashboard', 'Dashboard', 'fa fa-dashboard', '', '', 'Dashboard tips', 1, NULL, '', 'kzt', 'kongzhitai', 1491635035, 1491635035, 143, 'normal');
INSERT INTO `cf_auth_rule` VALUES (2, 'file', 0, 'general', 'General', 'fa fa-cogs', '', '', '', 1, NULL, '', 'cggl', 'changguiguanli', 1491635035, 1491635035, 137, 'normal');
INSERT INTO `cf_auth_rule` VALUES (3, 'file', 0, 'category', 'Category', 'fa fa-leaf', '', '', 'Category tips', 0, NULL, '', 'flgl', 'fenleiguanli', 1491635035, 1491635035, 119, 'normal');
INSERT INTO `cf_auth_rule` VALUES (4, 'file', 0, 'addon', 'Addon', 'fa fa-rocket', '', '', 'Addon tips', 1, NULL, '', 'cjgl', 'chajianguanli', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (5, 'file', 0, 'auth', 'Auth', 'fa fa-group', '', '', '', 1, NULL, '', 'qxgl', 'quanxianguanli', 1491635035, 1491635035, 99, 'normal');
INSERT INTO `cf_auth_rule` VALUES (6, 'file', 2, 'general/config', 'Config', 'fa fa-cog', '', '', 'Config tips', 1, NULL, '', 'xtpz', 'xitongpeizhi', 1491635035, 1491635035, 60, 'normal');
INSERT INTO `cf_auth_rule` VALUES (7, 'file', 2, 'general/attachment', 'Attachment', 'fa fa-file-image-o', '', '', 'Attachment tips', 1, NULL, '', 'fjgl', 'fujianguanli', 1491635035, 1491635035, 53, 'normal');
INSERT INTO `cf_auth_rule` VALUES (8, 'file', 2, 'general/profile', 'Profile', 'fa fa-user', '', '', '', 1, NULL, '', 'grzl', 'gerenziliao', 1491635035, 1491635035, 34, 'normal');
INSERT INTO `cf_auth_rule` VALUES (9, 'file', 5, 'auth/admin', 'Admin', 'fa fa-user', '', '', 'Admin tips', 1, NULL, '', 'glygl', 'guanliyuanguanli', 1491635035, 1491635035, 118, 'normal');
INSERT INTO `cf_auth_rule` VALUES (10, 'file', 5, 'auth/adminlog', 'Admin log', 'fa fa-list-alt', '', '', 'Admin log tips', 1, NULL, '', 'glyrz', 'guanliyuanrizhi', 1491635035, 1491635035, 113, 'normal');
INSERT INTO `cf_auth_rule` VALUES (11, 'file', 5, 'auth/group', 'Group', 'fa fa-group', '', '', 'Group tips', 1, NULL, '', 'jsz', 'juesezu', 1491635035, 1491635035, 109, 'normal');
INSERT INTO `cf_auth_rule` VALUES (12, 'file', 0, 'auth/rule', '菜单规则', 'fa fa-bars', '', '', '菜单规则通常对应一个控制器的方法,同时菜单栏数据也从规则中获取', 1, 'addtabs', '', 'cdgz', 'caidanguize', 1491635035, 1776060185, 104, 'normal');
INSERT INTO `cf_auth_rule` VALUES (13, 'file', 1, 'dashboard/index', 'View', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 136, 'normal');
INSERT INTO `cf_auth_rule` VALUES (14, 'file', 1, 'dashboard/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 135, 'normal');
INSERT INTO `cf_auth_rule` VALUES (15, 'file', 1, 'dashboard/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 133, 'normal');
INSERT INTO `cf_auth_rule` VALUES (16, 'file', 1, 'dashboard/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 134, 'normal');
INSERT INTO `cf_auth_rule` VALUES (17, 'file', 1, 'dashboard/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 132, 'normal');
INSERT INTO `cf_auth_rule` VALUES (18, 'file', 6, 'general/config/index', 'View', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 52, 'normal');
INSERT INTO `cf_auth_rule` VALUES (19, 'file', 6, 'general/config/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 51, 'normal');
INSERT INTO `cf_auth_rule` VALUES (20, 'file', 6, 'general/config/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 50, 'normal');
INSERT INTO `cf_auth_rule` VALUES (21, 'file', 6, 'general/config/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 49, 'normal');
INSERT INTO `cf_auth_rule` VALUES (22, 'file', 6, 'general/config/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 48, 'normal');
INSERT INTO `cf_auth_rule` VALUES (23, 'file', 7, 'general/attachment/index', 'View', 'fa fa-circle-o', '', '', 'Attachment tips', 0, NULL, '', '', '', 1491635035, 1491635035, 59, 'normal');
INSERT INTO `cf_auth_rule` VALUES (24, 'file', 7, 'general/attachment/select', 'Select attachment', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 58, 'normal');
INSERT INTO `cf_auth_rule` VALUES (25, 'file', 7, 'general/attachment/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 57, 'normal');
INSERT INTO `cf_auth_rule` VALUES (26, 'file', 7, 'general/attachment/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 56, 'normal');
INSERT INTO `cf_auth_rule` VALUES (27, 'file', 7, 'general/attachment/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 55, 'normal');
INSERT INTO `cf_auth_rule` VALUES (28, 'file', 7, 'general/attachment/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 54, 'normal');
INSERT INTO `cf_auth_rule` VALUES (29, 'file', 8, 'general/profile/index', 'View', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 33, 'normal');
INSERT INTO `cf_auth_rule` VALUES (30, 'file', 8, 'general/profile/update', 'Update profile', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 32, 'normal');
INSERT INTO `cf_auth_rule` VALUES (31, 'file', 8, 'general/profile/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 31, 'normal');
INSERT INTO `cf_auth_rule` VALUES (32, 'file', 8, 'general/profile/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 30, 'normal');
INSERT INTO `cf_auth_rule` VALUES (33, 'file', 8, 'general/profile/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 29, 'normal');
INSERT INTO `cf_auth_rule` VALUES (34, 'file', 8, 'general/profile/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 28, 'normal');
INSERT INTO `cf_auth_rule` VALUES (35, 'file', 3, 'category/index', 'View', 'fa fa-circle-o', '', '', 'Category tips', 0, NULL, '', '', '', 1491635035, 1491635035, 142, 'normal');
INSERT INTO `cf_auth_rule` VALUES (36, 'file', 3, 'category/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 141, 'normal');
INSERT INTO `cf_auth_rule` VALUES (37, 'file', 3, 'category/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 140, 'normal');
INSERT INTO `cf_auth_rule` VALUES (38, 'file', 3, 'category/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 139, 'normal');
INSERT INTO `cf_auth_rule` VALUES (39, 'file', 3, 'category/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 138, 'normal');
INSERT INTO `cf_auth_rule` VALUES (40, 'file', 9, 'auth/admin/index', 'View', 'fa fa-circle-o', '', '', 'Admin tips', 0, NULL, '', '', '', 1491635035, 1491635035, 117, 'normal');
INSERT INTO `cf_auth_rule` VALUES (41, 'file', 9, 'auth/admin/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 116, 'normal');
INSERT INTO `cf_auth_rule` VALUES (42, 'file', 9, 'auth/admin/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 115, 'normal');
INSERT INTO `cf_auth_rule` VALUES (43, 'file', 9, 'auth/admin/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 114, 'normal');
INSERT INTO `cf_auth_rule` VALUES (44, 'file', 10, 'auth/adminlog/index', 'View', 'fa fa-circle-o', '', '', 'Admin log tips', 0, NULL, '', '', '', 1491635035, 1491635035, 112, 'normal');
INSERT INTO `cf_auth_rule` VALUES (45, 'file', 10, 'auth/adminlog/detail', 'Detail', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 111, 'normal');
INSERT INTO `cf_auth_rule` VALUES (46, 'file', 10, 'auth/adminlog/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 110, 'normal');
INSERT INTO `cf_auth_rule` VALUES (47, 'file', 11, 'auth/group/index', 'View', 'fa fa-circle-o', '', '', 'Group tips', 0, NULL, '', '', '', 1491635035, 1491635035, 108, 'normal');
INSERT INTO `cf_auth_rule` VALUES (48, 'file', 11, 'auth/group/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 107, 'normal');
INSERT INTO `cf_auth_rule` VALUES (49, 'file', 11, 'auth/group/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 106, 'normal');
INSERT INTO `cf_auth_rule` VALUES (50, 'file', 11, 'auth/group/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 105, 'normal');
INSERT INTO `cf_auth_rule` VALUES (51, 'file', 12, 'auth/rule/index', 'View', 'fa fa-circle-o', '', '', 'Rule tips', 0, NULL, '', '', '', 1491635035, 1491635035, 103, 'normal');
INSERT INTO `cf_auth_rule` VALUES (52, 'file', 12, 'auth/rule/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 102, 'normal');
INSERT INTO `cf_auth_rule` VALUES (53, 'file', 12, 'auth/rule/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 101, 'normal');
INSERT INTO `cf_auth_rule` VALUES (54, 'file', 12, 'auth/rule/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 100, 'normal');
INSERT INTO `cf_auth_rule` VALUES (55, 'file', 4, 'addon/index', 'View', 'fa fa-circle-o', '', '', 'Addon tips', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (56, 'file', 4, 'addon/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (57, 'file', 4, 'addon/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (58, 'file', 4, 'addon/del', 'Delete', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (59, 'file', 4, 'addon/downloaded', 'Local addon', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (60, 'file', 4, 'addon/state', 'Update state', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (63, 'file', 4, 'addon/config', 'Setting', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (64, 'file', 4, 'addon/refresh', 'Refresh', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (65, 'file', 4, 'addon/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (66, 'file', 0, 'user', 'User', 'fa fa-user-circle', '', '', '', 1, NULL, '', 'hygl', 'huiyuanguanli', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (67, 'file', 66, 'user/user', 'User', 'fa fa-user', '', '', '', 1, NULL, '', 'hygl', 'huiyuanguanli', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (68, 'file', 67, 'user/user/index', 'View', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (69, 'file', 67, 'user/user/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (70, 'file', 67, 'user/user/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (71, 'file', 67, 'user/user/del', 'Del', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (72, 'file', 67, 'user/user/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (73, 'file', 66, 'user/group', 'User group', 'fa fa-users', '', '', '', 0, NULL, '', 'hyfz', 'huiyuanfenzu', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (74, 'file', 73, 'user/group/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (75, 'file', 73, 'user/group/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (76, 'file', 73, 'user/group/index', 'View', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (77, 'file', 73, 'user/group/del', 'Del', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (78, 'file', 73, 'user/group/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (79, 'file', 66, 'user/rule', 'User rule', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'hygz', 'huiyuanguize', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (80, 'file', 79, 'user/rule/index', 'View', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (81, 'file', 79, 'user/rule/del', 'Del', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (82, 'file', 79, 'user/rule/add', 'Add', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (83, 'file', 79, 'user/rule/edit', 'Edit', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (84, 'file', 79, 'user/rule/multi', 'Multi', 'fa fa-circle-o', '', '', '', 0, NULL, '', '', '', 1491635035, 1491635035, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (93, 'file', 0, 'basecontent', '内容管理', 'fa fa-inbox', '', '', '内容管理', 1, NULL, '', 'nrgl', 'neirongguanli', 1775204148, 1775204148, 1, 'normal');
INSERT INTO `cf_auth_rule` VALUES (94, 'file', 93, 'base/banner', '轮播图管理', 'fa fa-cc-discover', '', '', '', 1, NULL, '', 'lbtgl', 'lunbotuguanli', 1775204148, 1775204148, 3, 'normal');
INSERT INTO `cf_auth_rule` VALUES (95, 'file', 93, 'base/king_kong_zone', '金刚区管理', 'fa fa-volume-up', '', '', '', 1, NULL, '', 'jgqgl', 'jingangquguanli', 1775204148, 1775204148, 3, 'normal');
INSERT INTO `cf_auth_rule` VALUES (96, 'file', 93, 'base/announcement', '公告管理', 'fa fa-flag', '', '', '', 1, NULL, '', 'gggl', 'gonggaoguanli', 1775204149, 1775204149, 3, 'normal');
INSERT INTO `cf_auth_rule` VALUES (97, 'file', 0, 'chefuwu', '车主数据管理', 'fa fa-shopping-basket', '', '', '', 1, 'addtabs', '', 'czsjgl', 'chezhushujuguanli', 1776062102, 1776733868, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (98, 'file', 97, 'server_cate/index', '服务分类', 'fa fa-list', '', '', '', 1, 'addtabs', '', 'fwfl', 'fuwufenlei', 1776064585, 1776064585, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (99, 'file', 0, 'command', '在线命令管理', 'fa fa-terminal', '', '', '', 1, NULL, '', 'zxmlgl', 'zaixianminglingguanli', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (100, 'file', 99, 'command/index', '查看', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'zk', 'zhakan', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (101, 'file', 99, 'command/add', '添加', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'tj', 'tianjia', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (102, 'file', 99, 'command/detail', '详情', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'xq', 'xiangqing', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (103, 'file', 99, 'command/command', '生成并执行命令', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'scbzxml', 'shengchengbingzhixingmingling', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (104, 'file', 99, 'command/execute', '再次执行命令', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'zczxml', 'zaicizhixingmingling', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (105, 'file', 99, 'command/del', '删除', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'sc', 'shanchu', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (106, 'file', 99, 'command/multi', '批量更新', 'fa fa-circle-o', '', '', '', 0, NULL, '', 'plgx', 'pilianggengxin', 1776064917, 1776064917, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (107, 'file', 97, 'car_server/index', '服务管理', 'fa fa-bolt', '', '', '', 1, 'addtabs', '', 'fwgl', 'fuwuguanli', 1776738523, 1776753122, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (108, 'file', 107, 'car_server/add', '添加', 'fa fa-circle-o', '', '', '', 0, 'addtabs', '', 'tj', 'tianjia', 1776756158, 1776756158, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (109, 'file', 107, 'car_server/edit', '编辑', 'fa fa-circle-o', '', '', '', 0, 'addtabs', '', 'bj', 'bianji', 1776756172, 1776756172, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (110, 'file', 107, 'car_server/del', '删除', 'fa fa-circle-o', '', '', '', 0, 'addtabs', '', 'sc', 'shanchu', 1776756188, 1776756188, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (111, 'file', 98, 'server_cate/two', '二级分类', 'fa fa-circle-o', '', '', '', 0, 'addtabs', '', 'ejfl', 'erjifenlei', 1776756353, 1776756353, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (112, 'file', 97, 'user_car/index', '车辆管理', 'fa fa-car', '', '', '', 1, 'addtabs', '', 'clgl', 'cheliangguanli', 1776845633, 1776853714, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (113, 'file', 97, 'car_owner_certification/index', '车主认证管理', 'fa fa-group', '', '', '', 1, 'addtabs', '', 'czrzgl', 'chezhurenzhengguanli', 1776853751, 1776853751, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (114, 'file', 97, 'rent_car/index', '租车管理', 'fa fa-truck', '', '', '', 1, 'addtabs', '', 'zcgl', 'zucheguanli', 1776911144, 1776911144, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (115, 'file', 0, 'fuwushang', '车服务商管理', 'fa fa-handshake-o', '', '', '', 1, 'addtabs', '', 'cfwsgl', 'chefuwushangguanli', 1776926497, 1776926497, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (116, 'file', 115, 'service_provider/index', '服务商管理', 'fa fa-list', '', '', '', 1, 'addtabs', '', 'fwsgl', 'fuwushangguanli', 1776927349, 1776927356, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (117, 'file', 0, 'hetong', '合同签约管理', 'fa fa-tasks', '', '', '', 1, 'addtabs', '', 'htqygl', 'hetongqianyueguanli', 1776939660, 1776939703, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (118, 'file', 117, 'contract/index', '商户入驻签约管理', 'fa fa-list', '', '', '', 1, 'addtabs', '', 'shrzqygl', 'shanghuruzhuqianyueguanli', 1776939728, 1776939738, 0, 'normal');
INSERT INTO `cf_auth_rule` VALUES (119, 'file', 115, 'service_provider/applicationLists', '服务商申请列表', 'fa fa-list', '', '', '', 0, 'addtabs', '', 'fwssqlb', 'fuwushangshenqingliebiao', 1776992490, 1776995384, 0, 'normal');

-- ----------------------------
-- Table structure for cf_basecontent_announcement
-- ----------------------------
DROP TABLE IF EXISTS `cf_basecontent_announcement`;
CREATE TABLE `cf_basecontent_announcement`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `sort` int(10) UNSIGNED NOT NULL COMMENT '排序',
  `is_show` tinyint(3) UNSIGNED NOT NULL COMMENT '0-隐藏，1-显示',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '公告表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_basecontent_announcement
-- ----------------------------

-- ----------------------------
-- Table structure for cf_basecontent_banner
-- ----------------------------
DROP TABLE IF EXISTS `cf_basecontent_banner`;
CREATE TABLE `cf_basecontent_banner`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '封面',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '跳转地址',
  `sort` int(10) UNSIGNED NOT NULL COMMENT '排序',
  `is_show` tinyint(3) NOT NULL DEFAULT 1 COMMENT '1-显示，2-隐藏',
  `type` tinyint(3) UNSIGNED NOT NULL COMMENT '类型',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '轮播图表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_basecontent_banner
-- ----------------------------
INSERT INTO `cf_basecontent_banner` VALUES (1, '/uploads/20260403/ea547ba8e378c01290bcf3bb770c7cab.png', '0', 1, 1, 0, 1775205208, 1775205208);

-- ----------------------------
-- Table structure for cf_basecontent_king_kong_zone
-- ----------------------------
DROP TABLE IF EXISTS `cf_basecontent_king_kong_zone`;
CREATE TABLE `cf_basecontent_king_kong_zone`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `cover` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '封面',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '名称',
  `url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '跳转地址',
  `sort` int(10) UNSIGNED NOT NULL COMMENT '排序',
  `is_show` tinyint(1) UNSIGNED NOT NULL COMMENT '0-隐藏，1-显示',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 11 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '金刚区' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_basecontent_king_kong_zone
-- ----------------------------
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (1, '/uploads/20260403/237101a093eeaf4998c132d832415ffc.png', '维修预约', '0', 1, 1, 1775205427, 1775205427);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (2, '/uploads/20260403/863f730dd308feb55cd1a7172a43064c.png', '保养预约', '1', 2, 1, 1775205465, 1775205465);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (3, '/uploads/20260403/64fb5a6263cfb6203cd0fdab7043c051.png', '洗车服务', '', 3, 1, 1775205605, 1775205605);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (4, '/uploads/20260403/dbe9c73b9efa98f00d9a3430f9baa096.png', '内饰升级', '', 4, 1, 1775205621, 1775205621);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (5, '/uploads/20260403/ceb68765606faa64e1351bf8d2c28988.png', '贴膜服务', '', 5, 1, 1775205647, 1775205647);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (6, '/uploads/20260403/726799bc0eb97cf2bf5c7dd67b713428.png', '保险代办', '1', 6, 1, 1776672699, 1776672699);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (7, '/uploads/20260403/d28e10d31b9a89ea5ce9d111b7919cc6.png', '到店服务', '2', 7, 1, 1776672722, 1776672722);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (8, '/uploads/20260403/f9cb9a1c505185b8164baba8fdc1be79.png', '道路救援', '5', 8, 1, 1776672740, 1776672740);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (9, '/uploads/20260403/5004d457e353de4aa4f3ceaed6abbde0.png', '年审代办', 'q', 9, 1, 1776672762, 1776672762);
INSERT INTO `cf_basecontent_king_kong_zone` VALUES (10, '/uploads/20260403/0b5e7a25918cb42b11e4849c050d6ce4.png', '车辆过户', 'gh', 10, 1, 1776672780, 1776672780);

-- ----------------------------
-- Table structure for cf_car_hosting
-- ----------------------------
DROP TABLE IF EXISTS `cf_car_hosting`;
CREATE TABLE `cf_car_hosting`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `car_id` int(10) NOT NULL COMMENT '车id',
  `user_id` int(10) NOT NULL COMMENT '用户id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '联系人',
  `mobile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '联系方式',
  `custody_time` int(10) NOT NULL COMMENT '托管时间',
  `custody_period` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '托管期限',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车辆地址',
  `status` tinyint(3) NOT NULL DEFAULT 0 COMMENT '0-已发布，1-已托管，2-已过期',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  `delete_time` int(10) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车辆托管表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_car_hosting
-- ----------------------------

-- ----------------------------
-- Table structure for cf_car_owner_certification
-- ----------------------------
DROP TABLE IF EXISTS `cf_car_owner_certification`;
CREATE TABLE `cf_car_owner_certification`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '姓名',
  `gender` tinyint(3) NOT NULL DEFAULT 1 COMMENT '性别1-男，2-女',
  `mobile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '联系电话',
  `id_card_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '身份证号',
  `validity_period_time` int(10) NOT NULL COMMENT '有效期',
  `id_card_positive` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '正面',
  `id_card_back_side` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '背面',
  `vehicle_license` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车辆行驶证',
  `status` tinyint(3) NOT NULL DEFAULT 0 COMMENT '0-待审核，1-已通过，2-已拒绝',
  `reason_rejection` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '拒绝理由',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车主实名认证表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_car_owner_certification
-- ----------------------------

-- ----------------------------
-- Table structure for cf_car_server
-- ----------------------------
DROP TABLE IF EXISTS `cf_car_server`;
CREATE TABLE `cf_car_server`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `server_admin_id` int(10) NOT NULL COMMENT '服务商adminid',
  `service_provider_id` int(10) NOT NULL COMMENT '服务商id',
  `server_cate_id` int(10) NOT NULL COMMENT '服务分类id',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '标题',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '封面',
  `images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '轮播图',
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '简介',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '图文介绍',
  `price` decimal(10, 2) NOT NULL COMMENT '价格',
  `weigh` int(10) NOT NULL COMMENT '排序',
  `switch` int(10) NOT NULL DEFAULT 1 COMMENT '上下架',
  `sales` int(10) NOT NULL DEFAULT 0 COMMENT '销量',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '服务商车服务' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_car_server
-- ----------------------------
INSERT INTO `cf_car_server` VALUES (1, 2, 1, 9, '维修预约', '', '', '维修预约', '维修预约', 199.00, 1, 1, 0, 1776756366, 1776756366);

-- ----------------------------
-- Table structure for cf_category
-- ----------------------------
DROP TABLE IF EXISTS `cf_category`;
CREATE TABLE `cf_category`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pid` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '父ID',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '栏目类型',
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `flag` set('hot','index','recommend') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '',
  `image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '图片',
  `keywords` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '关键字',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '描述',
  `diyname` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '自定义名称',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) NOT NULL DEFAULT 0 COMMENT '权重',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `weigh`(`weigh`, `id`) USING BTREE,
  INDEX `pid`(`pid`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 14 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '分类表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_category
-- ----------------------------
INSERT INTO `cf_category` VALUES (1, 0, 'page', '官方新闻', 'news', 'recommend', '/assets/img/qrcode.png', '', '', 'news', 1491635035, 1491635035, 1, 'normal');
INSERT INTO `cf_category` VALUES (2, 0, 'page', '移动应用', 'mobileapp', 'hot', '/assets/img/qrcode.png', '', '', 'mobileapp', 1491635035, 1491635035, 2, 'normal');
INSERT INTO `cf_category` VALUES (3, 2, 'page', '微信公众号', 'wechatpublic', 'index', '/assets/img/qrcode.png', '', '', 'wechatpublic', 1491635035, 1491635035, 3, 'normal');
INSERT INTO `cf_category` VALUES (4, 2, 'page', 'Android开发', 'android', 'recommend', '/assets/img/qrcode.png', '', '', 'android', 1491635035, 1491635035, 4, 'normal');
INSERT INTO `cf_category` VALUES (5, 0, 'page', '软件产品', 'software', 'recommend', '/assets/img/qrcode.png', '', '', 'software', 1491635035, 1491635035, 5, 'normal');
INSERT INTO `cf_category` VALUES (6, 5, 'page', '网站建站', 'website', 'recommend', '/assets/img/qrcode.png', '', '', 'website', 1491635035, 1491635035, 6, 'normal');
INSERT INTO `cf_category` VALUES (7, 5, 'page', '企业管理软件', 'company', 'index', '/assets/img/qrcode.png', '', '', 'company', 1491635035, 1491635035, 7, 'normal');
INSERT INTO `cf_category` VALUES (8, 6, 'page', 'PC端', 'website-pc', 'recommend', '/assets/img/qrcode.png', '', '', 'website-pc', 1491635035, 1491635035, 8, 'normal');
INSERT INTO `cf_category` VALUES (9, 6, 'page', '移动端', 'website-mobile', 'recommend', '/assets/img/qrcode.png', '', '', 'website-mobile', 1491635035, 1491635035, 9, 'normal');
INSERT INTO `cf_category` VALUES (10, 7, 'page', 'CRM系统 ', 'company-crm', 'recommend', '/assets/img/qrcode.png', '', '', 'company-crm', 1491635035, 1491635035, 10, 'normal');
INSERT INTO `cf_category` VALUES (11, 7, 'page', 'SASS平台软件', 'company-sass', 'recommend', '/assets/img/qrcode.png', '', '', 'company-sass', 1491635035, 1491635035, 11, 'normal');
INSERT INTO `cf_category` VALUES (12, 0, 'test', '测试1', 'test1', 'recommend', '/assets/img/qrcode.png', '', '', 'test1', 1491635035, 1491635035, 12, 'normal');
INSERT INTO `cf_category` VALUES (13, 0, 'test', '测试2', 'test2', 'recommend', '/assets/img/qrcode.png', '', '', 'test2', 1491635035, 1491635035, 13, 'normal');

-- ----------------------------
-- Table structure for cf_command
-- ----------------------------
DROP TABLE IF EXISTS `cf_command`;
CREATE TABLE `cf_command`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '类型',
  `params` varchar(1500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '参数',
  `command` varchar(1500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '命令',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '返回结果',
  `executetime` bigint(16) UNSIGNED NULL DEFAULT NULL COMMENT '执行时间',
  `createtime` bigint(16) UNSIGNED NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) UNSIGNED NULL DEFAULT NULL COMMENT '更新时间',
  `status` enum('successed','failured') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'failured' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 9 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '在线命令表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_command
-- ----------------------------
INSERT INTO `cf_command` VALUES (1, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_server_cate\",\"controller\":\"ServerCate\",\"model\":\"ServerCate\",\"fields\":[\"id\",\"image\",\"name\",\"switch\",\"weigh\",\"is_recommendation\",\"create_time\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"is_recommendation\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_server_cate --controller=ServerCate --model=ServerCate --fields=id,image,name,switch,weigh,is_recommendation,create_time --local=0 --enumradiosuffix=is_recommendation', 'Build Successed', 1776065104, 1776065104, 1776065104, 'successed');
INSERT INTO `cf_command` VALUES (2, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_car_server\",\"controller\":\"CarServer\",\"model\":\"CarServer\",\"fields\":[\"id\",\"name\",\"desc\",\"price\",\"weigh\",\"switch\",\"sales\",\"create_time\",\"update_time\"],\"relation\":{\"2\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]},\"3\":{\"relation\":\"cf_admin\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_admin_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]},\"4\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"server_user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_car_server --controller=CarServer --model=CarServer --fields=id,name,desc,price,weigh,switch,sales,create_time,update_time --local=0 --relation=cf_server_cate --relationmode=belongsto --relationforeignkey=server_cate_id --relationprimarykey=id --relationfields=name --relation=cf_admin --relationmode=belongsto --relationforeignkey=server_admin_id --relationprimarykey=id --relationfields=nickname --relation=cf_user --relationmode=belongsto --relationforeignkey=server_user_id --relationprimarykey=id --relationfields=nickname', 'Build Successed', 1776753103, 1776753103, 1776753103, 'successed');
INSERT INTO `cf_command` VALUES (3, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_user_car\",\"controller\":\"UserCar\",\"model\":\"UserCar\",\"fields\":[\"id\",\"image\",\"name\",\"car_num\",\"type\",\"seating_capacity\",\"car_type\",\"vl_validity_period\",\"insurance_validity_period\",\"vl_image\",\"insurance_policy_images\"],\"relation\":{\"2\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_user_car --controller=UserCar --model=UserCar --fields=id,image,name,car_num,type,seating_capacity,car_type,vl_validity_period,insurance_validity_period,vl_image,insurance_policy_images --local=0 --relation=cf_user --relationmode=belongsto --relationforeignkey=user_id --relationprimarykey=id --relationfields=nickname', 'Build Successed', 1776845791, 1776845791, 1776845791, 'successed');
INSERT INTO `cf_command` VALUES (4, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"0\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_car_owner_certification\",\"controller\":\"CarOwnerCertification\",\"model\":\"CarOwnerCertification\",\"fields\":[\"id\",\"name\",\"gender\",\"mobile\",\"id_card_number\",\"validity_period_time\",\"id_card_positive\",\"id_card_back_side\",\"vehicle_license\",\"status\",\"reason_rejection\",\"create_time\"],\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_car_owner_certification --controller=CarOwnerCertification --model=CarOwnerCertification --fields=id,name,gender,mobile,id_card_number,validity_period_time,id_card_positive,id_card_back_side,vehicle_license,status,reason_rejection,create_time --local=0', 'Build Successed', 1776853812, 1776853812, 1776853812, 'successed');
INSERT INTO `cf_command` VALUES (5, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_rent_car\",\"controller\":\"RentCar\",\"model\":\"RentCar\",\"fields\":[\"id\",\"type\",\"rent\",\"deposit\",\"start_time\",\"end_time\",\"delivery_method\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_user_car\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"car_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"image\",\"name\",\"car_num\"]},\"4\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\",\"mobile\",\"avatar\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_rent_car --controller=RentCar --model=RentCar --fields=id,type,rent,deposit,start_time,end_time,delivery_method,status,create_time --local=0 --relation=cf_user_car --relationmode=belongsto --relationforeignkey=car_id --relationprimarykey=id --relationfields=image,name,car_num --relation=cf_user --relationmode=belongsto --relationforeignkey=user_id --relationprimarykey=id --relationfields=nickname,mobile,avatar', 'Build Successed', 1776911238, 1776911238, 1776911238, 'successed');
INSERT INTO `cf_command` VALUES (6, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_service_provider\",\"controller\":\"ServiceProvider\",\"model\":\"ServiceProvider\",\"fields\":[\"id\",\"image\",\"name\",\"cate_id\",\"address\",\"mobile\",\"business_hours\",\"desc\",\"unified_credit_code\",\"legal_representative\",\"document_type\",\"id_number\",\"business_license_image\",\"industry_license\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_service_provider --controller=ServiceProvider --model=ServiceProvider --fields=id,image,name,cate_id,address,mobile,business_hours,desc,unified_credit_code,legal_representative,document_type,id_number,business_license_image,industry_license,status,create_time --relation=cf_server_cate --relationmode=belongsto --relationforeignkey=cate_id --relationprimarykey=id --relationfields=name', 'Build Successed', 1776927762, 1776927762, 1776927762, 'successed');
INSERT INTO `cf_command` VALUES (7, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"1\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_service_provider\",\"controller\":\"ServiceProvider\",\"model\":\"ServiceProvider\",\"fields\":[\"id\",\"image\",\"name\",\"cate_id\",\"address\",\"mobile\",\"business_hours\",\"desc\",\"unified_credit_code\",\"legal_representative\",\"document_type\",\"id_number\",\"business_license_image\",\"industry_license\",\"status\",\"create_time\"],\"relation\":{\"3\":{\"relation\":\"cf_server_cate\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"cate_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"name\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_service_provider --controller=ServiceProvider --model=ServiceProvider --fields=id,image,name,cate_id,address,mobile,business_hours,desc,unified_credit_code,legal_representative,document_type,id_number,business_license_image,industry_license,status,create_time', 'controller already exists!\nIf you need to rebuild again, use the parameter --force=true', 1776927824, 1776927824, 1776927824, 'failured');
INSERT INTO `cf_command` VALUES (8, 'crud', '{\"commandtype\":\"crud\",\"isrelation\":\"1\",\"local\":\"0\",\"delete\":\"0\",\"force\":\"0\",\"table\":\"cf_contract\",\"controller\":\"Contract\",\"model\":\"Contract\",\"fields\":[\"id\",\"user_id\",\"sn\",\"data\",\"signature_image\",\"create_time\"],\"relation\":{\"2\":{\"relation\":\"cf_user\",\"relationmode\":\"belongsto\",\"relationforeignkey\":\"user_id\",\"relationprimarykey\":\"id\",\"relationfields\":[\"nickname\",\"avatar\"]}},\"setcheckboxsuffix\":\"\",\"enumradiosuffix\":\"\",\"imagefield\":\"\",\"filefield\":\"\",\"intdatesuffix\":\"\",\"switchsuffix\":\"\",\"citysuffix\":\"\",\"selectpagesuffix\":\"\",\"selectpagessuffix\":\"\",\"ignorefields\":\"\",\"sortfield\":\"\",\"editorsuffix\":\"\",\"headingfilterfield\":\"\",\"tagsuffix\":\"\",\"jsonsuffix\":\"\",\"fixedcolumns\":\"\"}', 'php think crud --table=cf_contract --controller=Contract --model=Contract --fields=id,user_id,sn,data,signature_image,create_time --local=0 --relation=cf_user --relationmode=belongsto --relationforeignkey=user_id --relationprimarykey=id --relationfields=nickname,avatar', 'Build Successed', 1776940041, 1776940041, 1776940041, 'successed');

-- ----------------------------
-- Table structure for cf_config
-- ----------------------------
DROP TABLE IF EXISTS `cf_config`;
CREATE TABLE `cf_config`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '变量名',
  `group` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '分组',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '变量标题',
  `tip` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '变量描述',
  `type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '类型:string,text,int,bool,array,datetime,date,file',
  `visible` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '可见条件',
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '变量值',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '变量字典数据',
  `rule` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '验证规则',
  `extend` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '扩展属性',
  `setting` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '配置',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `name`(`name`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 24 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '系统配置' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_config
-- ----------------------------
INSERT INTO `cf_config` VALUES (1, 'name', 'basic', 'Site name', '请填写站点名称', 'string', '', '享悠车坊', '', 'required', '', NULL);
INSERT INTO `cf_config` VALUES (2, 'beian', 'basic', 'Beian', '粤ICP备15000000号-1', 'string', '', '', '', '', '', NULL);
INSERT INTO `cf_config` VALUES (3, 'cdnurl', 'basic', 'Cdn url', '如果全站静态资源使用第三方云储存请配置该值', 'string', '', '', '', '', '', '');
INSERT INTO `cf_config` VALUES (4, 'version', 'basic', 'Version', '如果静态资源有变动请重新配置该值', 'string', '', '1.0.2', '', 'required', '', NULL);
INSERT INTO `cf_config` VALUES (5, 'timezone', 'basic', 'Timezone', '', 'string', '', 'Asia/Shanghai', '', 'required', '', NULL);
INSERT INTO `cf_config` VALUES (6, 'forbiddenip', 'basic', 'Forbidden ip', '一行一条记录', 'text', '', '', '', '', '', NULL);
INSERT INTO `cf_config` VALUES (7, 'languages', 'basic', 'Languages', '', 'array', '', '{\"backend\":\"zh-cn\",\"frontend\":\"zh-cn\"}', '', 'required', '', NULL);
INSERT INTO `cf_config` VALUES (8, 'fixedpage', 'basic', 'Fixed page', '请输入左侧菜单栏存在的链接', 'string', '', 'dashboard', '', 'required', '', NULL);
INSERT INTO `cf_config` VALUES (9, 'categorytype', 'dictionary', 'Category type', '', 'array', '', '{\"default\":\"Default\",\"page\":\"Page\",\"article\":\"Article\",\"test\":\"Test\"}', '', '', '', '');
INSERT INTO `cf_config` VALUES (10, 'configgroup', 'dictionary', 'Config group', '', 'array', '', '{\"basic\":\"Basic\",\"email\":\"Email\",\"dictionary\":\"Dictionary\",\"user\":\"User\",\"example\":\"Example\"}', '', '', '', '');
INSERT INTO `cf_config` VALUES (11, 'mail_type', 'email', 'Mail type', '选择邮件发送方式', 'select', '', '1', '[\"请选择\",\"SMTP\"]', '', '', '');
INSERT INTO `cf_config` VALUES (12, 'mail_smtp_host', 'email', 'Mail smtp host', '错误的配置发送邮件会导致服务器超时', 'string', '', 'smtp.qq.com', '', '', '', '');
INSERT INTO `cf_config` VALUES (13, 'mail_smtp_port', 'email', 'Mail smtp port', '(不加密默认25,SSL默认465,TLS默认587)', 'string', '', '465', '', '', '', '');
INSERT INTO `cf_config` VALUES (14, 'mail_smtp_user', 'email', 'Mail smtp user', '（填写完整用户名）', 'string', '', '', '', '', '', '');
INSERT INTO `cf_config` VALUES (15, 'mail_smtp_pass', 'email', 'Mail smtp password', '（填写您的密码或授权码）', 'password', '', '', '', '', '', '');
INSERT INTO `cf_config` VALUES (16, 'mail_verify_type', 'email', 'Mail vertify type', '（SMTP验证方式[推荐SSL]）', 'select', '', '2', '[\"无\",\"TLS\",\"SSL\"]', '', '', '');
INSERT INTO `cf_config` VALUES (17, 'mail_from', 'email', 'Mail from', '', 'string', '', '', '', '', '', '');
INSERT INTO `cf_config` VALUES (18, 'attachmentcategory', 'dictionary', 'Attachment category', '', 'array', '', '{\"category1\":\"Category1\",\"category2\":\"Category2\",\"custom\":\"Custom\"}', '', '', '', '');
INSERT INTO `cf_config` VALUES (19, 'user_agreement', 'basic', '用户协议', '', 'editor', '', '用户协议', '', '', '', '{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"}');
INSERT INTO `cf_config` VALUES (20, 'privacy_policy', 'basic', '隐私协议', '', 'editor', '', '隐私协议', '', '', '', '{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"}');
INSERT INTO `cf_config` VALUES (21, 'settlement_contract', 'basic', '商家平台入驻合同', '', 'editor', '', '<p>商家平台入驻合同</p>', '', '', '', '{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"}');
INSERT INTO `cf_config` VALUES (22, 'settlement_contract_notice', 'basic', '商家入驻合同须知', '', 'editor', '', '<p>保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息保险责任包含交强险、三者险100万，违章处理如发生违章，用户需配合处理等文字合同信息</p>', '', '', '', '{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"}');
INSERT INTO `cf_config` VALUES (23, 'settlement_contract_year', 'basic', '商家入驻默认年限', '', 'number', '', '1', '', '', '', '{\"table\":\"\",\"conditions\":\"\",\"key\":\"\",\"value\":\"\"}');

-- ----------------------------
-- Table structure for cf_contract
-- ----------------------------
DROP TABLE IF EXISTS `cf_contract`;
CREATE TABLE `cf_contract`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(10) NOT NULL COMMENT '用户id',
  `sn` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '合同编号',
  `type` tinyint(3) NOT NULL COMMENT '1-商户入驻合同',
  `data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '合同数据',
  `signature_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '签字图片',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  `delete_time` int(10) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '合同管理表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_contract
-- ----------------------------
INSERT INTO `cf_contract` VALUES (1, 1, 'QY202604240vZOTy', 1, '{\"contract_type_text\":\"\\u5546\\u5bb6\\u5e73\\u53f0\\u5165\\u9a7b\\u5408\\u540c\",\"partyB\":\"\\u5f20\\u4e09\\u6c7d\\u8f66\\u670d\\u52a1\",\"mobile\":\"13800138000\",\"cate_id\":\"1\",\"cate_name\":\"\\u4ee3\\u529e\\u670d\\u52a1\",\"address\":\"\\u5317\\u4eac\\u5e02\\u671d\\u9633\\u533a\\u5efa\\u56fd\\u8def88\\u53f7\",\"deadline_start\":\"2026-04-24\",\"deadline_end\":\"2027-04-24\",\"deadline\":\"1\"}', 'asdasd', 1777008534, 1777008534, NULL);

-- ----------------------------
-- Table structure for cf_ems
-- ----------------------------
DROP TABLE IF EXISTS `cf_ems`;
CREATE TABLE `cf_ems`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `event` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '事件',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '邮箱',
  `code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '验证码',
  `times` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '验证次数',
  `ip` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'IP',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '邮箱验证码表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_ems
-- ----------------------------

-- ----------------------------
-- Table structure for cf_rent_car
-- ----------------------------
DROP TABLE IF EXISTS `cf_rent_car`;
CREATE TABLE `cf_rent_car`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `car_id` int(10) NOT NULL COMMENT '车id',
  `user_id` int(10) NOT NULL COMMENT '用户id',
  `type` tinyint(3) NOT NULL COMMENT '0-按月计价，1-季度，2-天，3-小时',
  `rent` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '租金',
  `deposit` decimal(10, 2) NOT NULL COMMENT '租金',
  `start_time` int(10) NOT NULL COMMENT '开始时间',
  `end_time` int(10) NOT NULL COMMENT '结束时间',
  `delivery_method` tinyint(3) NOT NULL DEFAULT 0 COMMENT '0-指定地点交车，1-从车上门',
  `status` tinyint(3) NOT NULL DEFAULT 1 COMMENT '0-下架，1-上架',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  `delete_time` int(10) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '租车管理表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_rent_car
-- ----------------------------
INSERT INTO `cf_rent_car` VALUES (1, 1, 1, 0, 5000.00, 10000.00, 1776873600, 1808409600, 0, 1, 1776922385, 1776925094, 1776925094);
INSERT INTO `cf_rent_car` VALUES (2, 1, 1, 0, 5000.00, 10000.00, 1776873600, 1808409600, 0, 1, 1776923894, 1776923894, NULL);

-- ----------------------------
-- Table structure for cf_server_cate
-- ----------------------------
DROP TABLE IF EXISTS `cf_server_cate`;
CREATE TABLE `cf_server_cate`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `pid` int(10) NOT NULL COMMENT '上级id',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '封面图',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '分类名',
  `switch` tinyint(3) NOT NULL COMMENT '开关',
  `weigh` int(10) NOT NULL COMMENT '排序',
  `is_recommendation` tinyint(10) NOT NULL COMMENT '是否推荐',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 19 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '服务分类' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_server_cate
-- ----------------------------
INSERT INTO `cf_server_cate` VALUES (1, 0, '', '代办服务', 1, 1, 1, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (2, 0, '', '维修保养', 1, 2, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (3, 0, '', '装饰美容', 1, 3, 1, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (4, 0, '', '代驾服务', 1, 4, 1, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (5, 1, '', '年审代办', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (6, 1, '', '违章处理', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (7, 1, '', '车辆过户', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (8, 1, '', '道路救援', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (9, 2, '', '维修预约', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (10, 2, '', '保养预约', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (11, 2, '', '到店服务', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (12, 3, '', '洗车服务', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (13, 3, '', '贴膜服务', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (14, 3, '', '内饰升级', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (15, 4, '', '即时叫代驾', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (16, 4, '', '预约代驾', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (17, 4, '', '代客泊车', 1, 0, 0, 1776680757, 1776680757);
INSERT INTO `cf_server_cate` VALUES (18, 4, '', '代客充电', 1, 0, 0, 1776680757, 1776680757);

-- ----------------------------
-- Table structure for cf_service_provider
-- ----------------------------
DROP TABLE IF EXISTS `cf_service_provider`;
CREATE TABLE `cf_service_provider`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(10) NOT NULL COMMENT '用户id',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '店铺头像',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '店铺名称',
  `cate_id` int(10) NOT NULL COMMENT '店铺类型',
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '店铺地址',
  `mobile` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '联系电话',
  `business_hours` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '营业时间',
  `desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '店铺简介',
  `unified_credit_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '统一信用代码',
  `legal_representative` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '法人代表',
  `document_type` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '证件类型',
  `id_number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '证件号码',
  `business_license_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '营业执照',
  `industry_license` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '行业许可证',
  `status` tinyint(3) NOT NULL DEFAULT 0 COMMENT '0-待审核，1-通过待签约，2-已签约，3-拒绝',
  `reason_rejection` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '拒绝理由',
  `number_services` int(10) NOT NULL DEFAULT 0 COMMENT '服务数量',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  `delete_time` int(10) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '车服务商表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_service_provider
-- ----------------------------
INSERT INTO `cf_service_provider` VALUES (1, 1, 'https://xcx.xiangyoucf.com/uploads/20260423/7ca34f2cfc465f2453050845d6d85647.jpg', '张三汽车服务', 1, '北京市朝阳区建国路88号', '13800138000', '09:00-18:00', '专业汽车服务提供商', '91110000MA12345678', '张三', '身份证', '110101199001011234', 'https://xcx.xiangyoucf.com/uploads/20260423/7ca34f2cfc465f2453050845d6d85647.jpg', 'https://xcx.xiangyoucf.com/uploads/20260423/7ca34f2cfc465f2453050845d6d85647.jpg', 2, NULL, 0, 1777000018, 1777008534, NULL);

-- ----------------------------
-- Table structure for cf_sms
-- ----------------------------
DROP TABLE IF EXISTS `cf_sms`;
CREATE TABLE `cf_sms`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `event` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '事件',
  `mobile` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号',
  `code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '验证码',
  `times` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '验证次数',
  `ip` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'IP',
  `createtime` bigint(16) UNSIGNED NULL DEFAULT 0 COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '短信验证码表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_sms
-- ----------------------------

-- ----------------------------
-- Table structure for cf_test
-- ----------------------------
DROP TABLE IF EXISTS `cf_test`;
CREATE TABLE `cf_test`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `user_id` int(10) NULL DEFAULT 0 COMMENT '会员ID',
  `admin_id` int(10) NULL DEFAULT 0 COMMENT '管理员ID',
  `category_id` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '分类ID(单选)',
  `category_ids` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分类ID(多选)',
  `tags` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '标签',
  `week` enum('monday','tuesday','wednesday') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '星期(单选):monday=星期一,tuesday=星期二,wednesday=星期三',
  `flag` set('hot','index','recommend') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '标志(多选):hot=热门,index=首页,recommend=推荐',
  `genderdata` enum('male','female') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'male' COMMENT '性别(单选):male=男,female=女',
  `hobbydata` set('music','reading','swimming') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '爱好(多选):music=音乐,reading=读书,swimming=游泳',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '标题',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '内容',
  `image` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '图片',
  `images` varchar(1500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '图片组',
  `attachfile` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '附件',
  `keywords` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '关键字',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '描述',
  `city` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '省市',
  `array` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '数组:value=值',
  `json` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '配置:key=名称,value=值',
  `multiplejson` varchar(1500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '二维数组:title=标题,intro=介绍,author=作者,age=年龄',
  `price` decimal(10, 2) UNSIGNED NULL DEFAULT 0.00 COMMENT '价格',
  `views` int(10) UNSIGNED NULL DEFAULT 0 COMMENT '点击',
  `workrange` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '时间区间',
  `startdate` date NULL DEFAULT NULL COMMENT '开始日期',
  `activitytime` datetime NULL DEFAULT NULL COMMENT '活动时间(datetime)',
  `year` year(4) NULL DEFAULT NULL COMMENT '年',
  `times` time NULL DEFAULT NULL COMMENT '时间',
  `refreshtime` bigint(16) NULL DEFAULT NULL COMMENT '刷新时间',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `deletetime` bigint(16) NULL DEFAULT NULL COMMENT '删除时间',
  `weigh` int(10) NULL DEFAULT 0 COMMENT '权重',
  `switch` tinyint(1) NULL DEFAULT 0 COMMENT '开关',
  `status` enum('normal','hidden') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT 'normal' COMMENT '状态',
  `state` enum('0','1','2') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '1' COMMENT '状态值:0=禁用,1=正常,2=推荐',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '测试表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_test
-- ----------------------------
INSERT INTO `cf_test` VALUES (1, 1, 1, 12, '12,13', '互联网,计算机', 'monday', 'hot,index', 'male', 'music,reading', '我是一篇测试文章', '<p>我是测试内容</p>', '/assets/img/avatar.png', '/assets/img/avatar.png,/assets/img/qrcode.png', '/assets/img/avatar.png', '关键字', '我是一篇测试文章描述，内容过多时将自动隐藏', '广西壮族自治区/百色市/平果县', '[\"a\",\"b\"]', '{\"a\":\"1\",\"b\":\"2\"}', '[{\"title\":\"标题一\",\"intro\":\"介绍一\",\"author\":\"小明\",\"age\":\"21\"}]', 0.00, 0, '2020-10-01 00:00:00 - 2021-10-31 23:59:59', '2017-07-10', '2017-07-10 18:24:45', 2017, '18:24:45', 1491635035, 1491635035, 1491635035, NULL, 0, 1, 'normal', '1');

-- ----------------------------
-- Table structure for cf_user
-- ----------------------------
DROP TABLE IF EXISTS `cf_user`;
CREATE TABLE `cf_user`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `group_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '组别ID',
  `username` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '用户名',
  `nickname` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '昵称',
  `password` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码',
  `salt` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '密码盐',
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '电子邮箱',
  `mobile` varchar(11) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '手机号',
  `avatar` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '头像',
  `level` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '等级',
  `gender` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '性别',
  `birthday` date NULL DEFAULT NULL COMMENT '生日',
  `bio` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '格言',
  `money` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '余额',
  `score` int(10) NOT NULL DEFAULT 0 COMMENT '积分',
  `successions` int(10) UNSIGNED NOT NULL DEFAULT 1 COMMENT '连续登录天数',
  `maxsuccessions` int(10) UNSIGNED NOT NULL DEFAULT 1 COMMENT '最大连续登录天数',
  `prevtime` bigint(16) NULL DEFAULT NULL COMMENT '上次登录时间',
  `logintime` bigint(16) NULL DEFAULT NULL COMMENT '登录时间',
  `loginip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '登录IP',
  `loginfailure` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '失败次数',
  `loginfailuretime` bigint(16) NULL DEFAULT NULL COMMENT '最后登录失败时间',
  `joinip` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '加入IP',
  `jointime` bigint(16) NULL DEFAULT NULL COMMENT '加入时间',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `token` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT 'Token',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '状态',
  `verification` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '验证',
  `open_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '微信openid',
  `share_qr_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '分享二维码',
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `username`(`username`) USING BTREE,
  INDEX `email`(`email`) USING BTREE,
  INDEX `mobile`(`mobile`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_user
-- ----------------------------
INSERT INTO `cf_user` VALUES (1, 1, 'admin', 'admin', 'c0dc52962eead0fbad5c79d8faa15f7f', '208Nxe', 'admin@163.com', '13000000000', '/assets/img/avatar.png', 0, 0, '2017-04-08', '', 0.00, 0, 1, 1, 1491635035, 1776847102, '1.80.216.35', 0, 1776846908, '127.0.0.1', 1491635035, 0, 1776847102, '', 'normal', '', NULL, NULL);

-- ----------------------------
-- Table structure for cf_user_car
-- ----------------------------
DROP TABLE IF EXISTS `cf_user_car`;
CREATE TABLE `cf_user_car`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int(10) NOT NULL COMMENT '用户id',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车辆照片',
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '品牌名',
  `car_num` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '车牌号',
  `type` int(10) NOT NULL DEFAULT 0 COMMENT '类型，0-经济型......',
  `seating_capacity` tinyint(3) NOT NULL COMMENT '座位数',
  `car_type` tinyint(3) NOT NULL DEFAULT 0 COMMENT '0-油车，1-纯电，2-混动',
  `vl_validity_period` int(10) NOT NULL COMMENT '行驶证有效期',
  `insurance_validity_period` int(10) NOT NULL COMMENT '保险有效期',
  `vl_image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '行驶证图片',
  `insurance_policy_images` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '保险单图片',
  `create_time` int(10) NOT NULL COMMENT '添加时间',
  `update_time` int(10) NOT NULL COMMENT '修改时间',
  `delete_time` int(10) NULL DEFAULT NULL COMMENT '删除时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '用户车表' ROW_FORMAT = Compact;

-- ----------------------------
-- Records of cf_user_car
-- ----------------------------
INSERT INTO `cf_user_car` VALUES (1, 1, 'https://xcx.xiangyoucf.com/uploads/20260422/7ca34f2cfc465f2453050845d6d85647.jpg', '小米', '陕A98554', 1, 5, 0, 2029, 2027, 'https://xcx.xiangyoucf.com/uploads/20260422/7ca34f2cfc465f2453050845d6d85647.jpg', 'https://xcx.xiangyoucf.com/uploads/20260422/7ca34f2cfc465f2453050845d6d85647.jpg', 1776848524, 1776848524, NULL);

-- ----------------------------
-- Table structure for cf_user_group
-- ----------------------------
DROP TABLE IF EXISTS `cf_user_group`;
CREATE TABLE `cf_user_group`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '组名',
  `rules` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL COMMENT '权限节点',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '添加时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `status` enum('normal','hidden') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 2 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员组表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_user_group
-- ----------------------------
INSERT INTO `cf_user_group` VALUES (1, '默认组', '1,2,3,4,5,6,7,8,9,10,11,12', 1491635035, 1491635035, 'normal');

-- ----------------------------
-- Table structure for cf_user_money_log
-- ----------------------------
DROP TABLE IF EXISTS `cf_user_money_log`;
CREATE TABLE `cf_user_money_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '会员ID',
  `money` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '变更余额',
  `before` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '变更前余额',
  `after` decimal(10, 2) NOT NULL DEFAULT 0.00 COMMENT '变更后余额',
  `memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员余额变动表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_user_money_log
-- ----------------------------

-- ----------------------------
-- Table structure for cf_user_rule
-- ----------------------------
DROP TABLE IF EXISTS `cf_user_rule`;
CREATE TABLE `cf_user_rule`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `pid` int(10) NULL DEFAULT NULL COMMENT '父ID',
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '名称',
  `title` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '标题',
  `remark` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '备注',
  `ismenu` tinyint(1) NULL DEFAULT NULL COMMENT '是否菜单',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) NULL DEFAULT 0 COMMENT '权重',
  `status` enum('normal','hidden') CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT NULL COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员规则表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_user_rule
-- ----------------------------
INSERT INTO `cf_user_rule` VALUES (1, 0, 'index', 'Frontend', '', 1, 1491635035, 1491635035, 1, 'normal');
INSERT INTO `cf_user_rule` VALUES (2, 0, 'api', 'API Interface', '', 1, 1491635035, 1491635035, 2, 'normal');
INSERT INTO `cf_user_rule` VALUES (3, 1, 'user', 'User Module', '', 1, 1491635035, 1491635035, 12, 'normal');
INSERT INTO `cf_user_rule` VALUES (4, 2, 'user', 'User Module', '', 1, 1491635035, 1491635035, 11, 'normal');
INSERT INTO `cf_user_rule` VALUES (5, 3, 'index/user/login', 'Login', '', 0, 1491635035, 1491635035, 5, 'normal');
INSERT INTO `cf_user_rule` VALUES (6, 3, 'index/user/register', 'Register', '', 0, 1491635035, 1491635035, 7, 'normal');
INSERT INTO `cf_user_rule` VALUES (7, 3, 'index/user/index', 'User Center', '', 0, 1491635035, 1491635035, 9, 'normal');
INSERT INTO `cf_user_rule` VALUES (8, 3, 'index/user/profile', 'Profile', '', 0, 1491635035, 1491635035, 4, 'normal');
INSERT INTO `cf_user_rule` VALUES (9, 4, 'api/user/login', 'Login', '', 0, 1491635035, 1491635035, 6, 'normal');
INSERT INTO `cf_user_rule` VALUES (10, 4, 'api/user/register', 'Register', '', 0, 1491635035, 1491635035, 8, 'normal');
INSERT INTO `cf_user_rule` VALUES (11, 4, 'api/user/index', 'User Center', '', 0, 1491635035, 1491635035, 10, 'normal');
INSERT INTO `cf_user_rule` VALUES (12, 4, 'api/user/profile', 'Profile', '', 0, 1491635035, 1491635035, 3, 'normal');

-- ----------------------------
-- Table structure for cf_user_score_log
-- ----------------------------
DROP TABLE IF EXISTS `cf_user_score_log`;
CREATE TABLE `cf_user_score_log`  (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '会员ID',
  `score` int(10) NOT NULL DEFAULT 0 COMMENT '变更积分',
  `before` int(10) NOT NULL DEFAULT 0 COMMENT '变更前积分',
  `after` int(10) NOT NULL DEFAULT 0 COMMENT '变更后积分',
  `memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '备注',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员积分变动表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_user_score_log
-- ----------------------------

-- ----------------------------
-- Table structure for cf_user_token
-- ----------------------------
DROP TABLE IF EXISTS `cf_user_token`;
CREATE TABLE `cf_user_token`  (
  `token` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT 'Token',
  `user_id` int(10) UNSIGNED NOT NULL DEFAULT 0 COMMENT '会员ID',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `expiretime` bigint(16) NULL DEFAULT NULL COMMENT '过期时间',
  PRIMARY KEY (`token`) USING BTREE
) ENGINE = InnoDB CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '会员Token表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_user_token
-- ----------------------------
INSERT INTO `cf_user_token` VALUES ('a231d06650f768bac2fb28dbd5fcb3a1a9644c85', 1, 1776847102, 1779439102);

-- ----------------------------
-- Table structure for cf_version
-- ----------------------------
DROP TABLE IF EXISTS `cf_version`;
CREATE TABLE `cf_version`  (
  `id` int(11) NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `oldversion` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '旧版本号',
  `newversion` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '新版本号',
  `packagesize` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '包大小',
  `content` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '升级内容',
  `downloadurl` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '下载地址',
  `enforce` tinyint(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT '强制更新',
  `createtime` bigint(16) NULL DEFAULT NULL COMMENT '创建时间',
  `updatetime` bigint(16) NULL DEFAULT NULL COMMENT '更新时间',
  `weigh` int(10) NOT NULL DEFAULT 0 COMMENT '权重',
  `status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NULL DEFAULT '' COMMENT '状态',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 1 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_general_ci COMMENT = '版本表' ROW_FORMAT = DYNAMIC;

-- ----------------------------
-- Records of cf_version
-- ----------------------------

SET FOREIGN_KEY_CHECKS = 1;
