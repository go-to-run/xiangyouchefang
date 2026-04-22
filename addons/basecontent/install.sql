-- ----------------------------
-- Table structure for __PREFIX__base_banner
-- ----------------------------
CREATE TABLE `__PREFIX__basecontent_banner`
(
    `id`         int(10) unsigned    NOT NULL AUTO_INCREMENT COMMENT 'id',
    `image`      varchar(255)        NOT NULL COMMENT '封面',
    `url`        varchar(255)        NOT NULL COMMENT '跳转地址',
    `sort`       int(10) unsigned    NOT NULL COMMENT '排序',
    `is_show`    tinyint(3)          NOT NULL DEFAULT '1' COMMENT '1-显示，2-隐藏',
    `type`       tinyint(3) unsigned NOT NULL COMMENT '类型',
    `createtime` bigint(16)                   DEFAULT NULL COMMENT '创建时间',
    `updatetime` bigint(16)                   DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE utf8mb4_general_ci COMMENT ='轮播图表';

CREATE TABLE `__PREFIX__basecontent_announcement`
(
    `id`         int(10) unsigned    NOT NULL AUTO_INCREMENT COMMENT 'id',
    `title`      varchar(255)        NOT NULL COMMENT '标题',
    `content`    text COMMENT '内容',
    `sort`       int(10) unsigned    NOT NULL COMMENT '排序',
    `is_show`    tinyint(3) unsigned NOT NULL COMMENT '0-隐藏，1-显示',
    `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
    `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE utf8mb4_general_ci COMMENT ='公告表';

CREATE TABLE `__PREFIX__basecontent_king_kong_zone`
(
    `id`         int(10) unsigned    NOT NULL AUTO_INCREMENT COMMENT 'id',
    `cover`      varchar(255)        NOT NULL COMMENT '封面',
    `name`       varchar(255)        NOT NULL COMMENT '名称',
    `url`        varchar(255)        NOT NULL COMMENT '跳转地址',
    `sort`       int(10) unsigned    NOT NULL COMMENT '排序',
    `is_show`    tinyint(1) unsigned NOT NULL COMMENT '0-隐藏，1-显示',
    `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间',
    `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间',
    PRIMARY KEY (`id`)
) ENGINE = InnoDB
  DEFAULT CHARSET = utf8mb4
  COLLATE utf8mb4_general_ci COMMENT ='金刚区';