<?php

namespace app\api\logic;

use app\common\logic\BaseLogic;
use app\common\model\base\Announcement;
use app\common\model\base\Banner;
use app\common\model\base\KingKongZone;
use app\common\model\DesignatedDriver;
use app\common\model\ServerCate;
use think\Cache;

class IndexLogic extends BaseLogic
{
    public static function home()
    {
        if (!$banner = Cache::get('home_banner')) {
            $banner = Banner::where('is_show', 1)->order('sort', 'acs')->field('id,image,url,type')->select();
            Cache::set('home_banner', $banner);
        }

        if (!$kingKongZone = Cache::get('home_kingKongZone')) {
            $kingKongZone = KingKongZone::where('is_show', 1)->field('id,cover,url,name')->order('sort', 'acs')->select();
            Cache::set('home_kingKongZone', $kingKongZone);
        }

        if (!$announcement = Cache::get('home_announcement')) {
            $announcement = Announcement::where('is_show', 1)->field('id,title')->order('sort', 'acs')->select();
            Cache::set('home_announcement', $announcement);
        }
        if (!$designatedDriver = Cache::get(DesignatedDriver::$cacheKey)) {
            $designatedDriver = DesignatedDriver::where('switch', 1)->field('id,name,image')->order('weigh', 'acs')->select();
            Cache::set(DesignatedDriver::$cacheKey, $designatedDriver);
        }
        return [
            'banner' => $banner,
            'kingKongZone' => $kingKongZone,
            'announcement' => $announcement,
            'designatedDriver' => $designatedDriver,
        ];
    }

    /**
     * 金刚区数据
     *
     * @user: YΩ
     * @date: 2026/4/30
     * @return bool|mixed|\PDOStatement|string|\think\Collection
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException.
     */
    public static function getKingKongZone()
    {
        if (!$kingKongZone = Cache::get(KingKongZone::$cacheKey)) {
            $kingKongZone = KingKongZone::where('is_show', 1)->field('id,cover,url,name')->order('sort', 'acs')->select();
            Cache::set(KingKongZone::$cacheKey, $kingKongZone);
        }
        foreach ($kingKongZone as $item) {
            $item['cover'] = cdnurl($item['cover'], true);
        }
        return $kingKongZone;
    }

    public static function banner()
    {
        if (!$banner = Cache::get('home_banner')) {
            $banner = Banner::where('is_show', 1)->order('sort', 'acs')->field('id,image,url,type')->select()->toArray();
            Cache::set('home_banner', $banner);
        }
        return $banner;
    }

    public static function buttonServerCate()
    {
         $list = ServerCate::where('switch', 1)
            ->order('weigh', 'acs')
            ->field(['id', 'name'])
            ->with([
                'subCate' => function ($q) {
                    $q->field(['id', 'name', 'pid']);
                 }
            ])
            ->select();
        return $list->hidden(['create_time_text']);
    }

    /**
     * 协议相关数据
     *
     * @user: YΩ
     * @date: 2026/4/22
     * @return array
     */
    public static function agreement()
    {
         return [
             'user_agreement' => config('site.user_agreement'),
             'privacy_policy' => config('site.privacy_policy')
         ];
    }

    /**
     * 代驾服务列表
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @return bool|mixed|\PDOStatement|string|\think\Collection
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function getDesignatedDriverLists()
    {
        if (!$designatedDriver = Cache::get(DesignatedDriver::$cacheKey)) {
            $designatedDriver = DesignatedDriver::where('switch', 1)
                ->field('id,name,image')
                ->order('weigh', 'acs')
                ->select();
            Cache::set(DesignatedDriver::$cacheKey, $designatedDriver);
        }
        foreach ($designatedDriver as $item) {
            $item['image'] = cdnurl($item['image'], true);
        }
        return $designatedDriver;
    }
}