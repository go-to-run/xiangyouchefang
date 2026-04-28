<?php

namespace app\api\logic;

use app\common\logic\BaseLogic;
use app\common\model\ServerCate;

class ServerCateLogic extends BaseLogic
{
    public static function getTwoLevelCate()
    {
         return ServerCate::where('pid', '>', 0)
             ->where('switch', 1)
             ->order('weigh')
             ->field(['id', 'name'])
             ->select();
    }

    /**
     * 一级分类
     *
     * @user: YΩ
     * @date: 2026/4/27
     * @return bool|\PDOStatement|string|\think\Collection
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function getOneLevelCate()
    {
        return ServerCate::where('pid', 0)
            ->where('switch', 1)
            ->order('weigh')
            ->field(['id', 'name'])
            ->select();
    }
}