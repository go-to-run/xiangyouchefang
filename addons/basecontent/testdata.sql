INSERT INTO `__PREFIX__config` (`id`, `name`, `group`, `title`, `tip`, `type`, `visible`, `value`,`content`, `rule`, `extend`, `setting`)
VALUES (19, 'user_agreement', 'basic', '用户协议', '', 'editor', '', '用户协议', '', '', '', '{"table":"","conditions":"","key":"","value":""}'),
       (20, 'privacy_policy', 'basic', '隐私协议', '', 'editor', '', '隐私协议', '', '', '', '{"table":"","conditions":"","key":"","value":""}');

UPDATE `__PREFIX__auth_rule` SET `ismenu` = 0 WHERE id in (73, 79);
