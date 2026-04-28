<?php

namespace app\api\controller;

use app\api\logic\CarServerLogic;
use app\common\controller\Api;

class CarServer extends Api
{
    protected $noNeedLogin = ['getCarServerList'];
    protected $noNeedRight = ['*'];

    /**
     * 分类下商品
     *
     * @user: YΩ
     * @date: 2026/4/23
     * @return void
     */
    public function getCarServerList()
    {
        $params = $this->request->only(['server_cate_id', 'limit']);
        $this->success('ok', CarServerLogic::getCarServerList($params));
    }

    public function getDetail()
    {
        $id = $this->request->param('id');
        if (empty($id)) {
            $this->error('参数异常');
        }
        $data = CarServerLogic::getDetail($id);
        $this->success('ok', $data);
    }
}