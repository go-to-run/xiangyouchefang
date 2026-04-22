<?php

namespace addons\wechatservice;

use app\common\library\Menu;
use think\Addons;

/**
 * 插件
 */
class Wechatservice extends Addons
{

    /**
     * 插件安装方法
     * @return bool
     */
    public function install()
    {
        return true;
    }

    /**
     * 插件卸载方法
     * @return bool
     */
    public function uninstall()
    {
        $fix = \think\Config::get('database.prefix');
        // 删除表字段
        $sql = <<<EOF
            ALTER TABLE `{$fix}user`
            DROP COLUMN `open_id`,
            DROP COLUMN `share_qr_code`;
            EOF;
        \think\Db::execute($sql);

        return true;
    }

    /**
     * 插件启用方法
     * @return bool
     */
    public function enable()
    {

        return true;
    }

    /**
     * 插件禁用方法
     * @return bool
     */
    public function disable()
    {

        return true;
    }

}
