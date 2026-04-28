-- 用户提现表
CREATE TABLE `cf_user_withdraw` ( 
   `id` int(10) unsigned NOT NULL AUTO_INCREMENT COMMENT 'id', 
   `user_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT '用户ID', 
   `money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '提现金额', 
   `fee` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '手续费', 
   `actual_money` decimal(10,2) NOT NULL DEFAULT '0.00' COMMENT '实际到账金额', 
   `withdraw_type` tinyint(3) NOT NULL DEFAULT '0' COMMENT '提现方式：0-微信，1-支付宝，2-银行卡', 
   `account_name` varchar(255) NOT NULL DEFAULT '' COMMENT '账户名称', 
   `account_no` varchar(255) NOT NULL DEFAULT '' COMMENT '账户账号', 
   `status` tinyint(3) NOT NULL DEFAULT '0' COMMENT '状态：0-待审核，1-审核通过，2-已打款，3-已驳回', 
   `reject_reason` varchar(255) DEFAULT '' COMMENT '驳回原因', 
   `createtime` bigint(16) DEFAULT NULL COMMENT '创建时间', 
   `updatetime` bigint(16) DEFAULT NULL COMMENT '更新时间', 
   `delete_time` int(10) DEFAULT NULL COMMENT '删除时间', 
   PRIMARY KEY (`id`) USING BTREE 
 ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 ROW_FORMAT=DYNAMIC COMMENT='用户提现表';
