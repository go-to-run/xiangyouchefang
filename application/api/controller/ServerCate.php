<?php

namespace app\api\controller;

use app\api\logic\ServerCateLogic;
use app\common\controller\Api;

class ServerCate extends Api
{
    protected $noNeedLogin = ['getTwoLevelCate'];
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
}