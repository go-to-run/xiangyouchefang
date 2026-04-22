<?php

namespace app\api\controller;

use app\api\logic\IndexLogic;
use app\common\controller\Api;

/**
 * 首页接口
 */
class Index extends Api
{
    protected $noNeedLogin = ['*'];
    protected $noNeedRight = ['*'];

    /**
     * 首页
     *
     */
    public function index()
    {
        $this->success('请求成功');
    }

    public function home()
    {
        $this->success('ok', IndexLogic::home());
    }

    public function banner()
    {
        $this->success('ok', IndexLogic::banner());
    }

    public function buttonServerCate()
    {
        $this->success('ok', IndexLogic::buttonServerCate());
    }

    public function agreement()
    {
        $this->success('ok', IndexLogic::agreement());
    }
}
