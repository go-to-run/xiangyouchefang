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

    /**
     * 获取金刚区列表
     *
     * @user: YΩ
     * @date: 2026/4/30
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function getKingKongZone()
    {
        $this->success('ok', IndexLogic::getKingKongZone());
    }

    /**
     * 获取代驾服务列表
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function getDesignatedDriverLists()
    {
        $this->success('ok', IndexLogic::getDesignatedDriverLists());
    }
}
