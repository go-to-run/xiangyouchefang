ALTER TABLE `__PREFIX__user`
    ADD COLUMN `open_id` varchar(255) DEFAULT NULL COMMENT '微信openid',
    ADD COLUMN `share_qr_code` varchar(255) DEFAULT NULL COMMENT '分享二维码';