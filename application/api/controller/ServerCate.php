<?php

namespace app\api\controller;

use app\api\logic\ServerCateLogic;
use app\common\controller\Api;

class ServerCate extends Api
{
    protected $noNeedLogin = ['getTwoLevelCate', 'getOneLevelCate'];
    /**
     * 二级分类
     *
     * @user: YΩ
     * @date: 2026/4/21
     * @return void
     */
    public function getTwoLevelCate()
    {
        $data = ServerCateLogic::getTwoLevelCate();
        $this->success('ok', $data);
    }

    /**
     * getOneLevelCate
     *
     * @user: YΩ
     * @date: 2026/4/27
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function getOneLevelCate()
    {
        $data = ServerCateLogic::getOneLevelCate();
        $this->success('ok', $data);
    }
}