<?php

namespace addons\basecontent;

use app\common\library\Menu;
use think\Addons;
use think\Db;

/**
 * 插件
 */
class Basecontent extends Addons
{
    protected $menu = [
        [
            'name'    => 'basecontent',
            'title'   => '内容管理',
            'icon'    => 'fa fa-inbox',
            'ismenu'  => 1,
            'weigh'   => 1,
            'remark'  => '内容管理',
            'sublist' => [
                [
                    'name'    => 'base/banner',
                    'title'   => '轮播图管理',
                    'icon'    => 'fa fa-cc-discover',
                    'ismenu'  => 1,
                    'weigh'   => 3,
                ],
                [
                    'name'    => 'base/king_kong_zone',
                    'title'   => '金刚区管理',
                    'icon'    => 'fa fa-volume-up',
                    'ismenu'  => 1,
                    'weigh'   => 3,
                ],
                [
                    'name'    => 'base/announcement',
                    'title'   => '公告管理',
                    'icon'    => 'fa fa-flag',
                    'ismenu'  => 1,
                    'weigh'   => 3,
                ],
            ]
        ]
    ];

    /**
     * 插件安装方法
     * @return bool
     */
    public function install()
    {
        Menu::create($this->menu);
        return true;
    }

    /**
     * 插件卸载方法
     * @return bool
     */
    public function uninstall()
    {
        Menu::delete('basecontent');
        Db::name('config')->where('name', 'user_agreement')->delete();
        Db::name('config')->where('name', 'privacy_policy')->delete();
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
