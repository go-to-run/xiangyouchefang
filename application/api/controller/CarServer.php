<?php

namespace app\api\controller;

use app\api\logic\CarServerLogic;
use app\common\controller\Api;

class CarServer extends Api
{
    protected $noNeedLogin = ['getCarServerList'];

    public function getCarServerList()
    {
        $params = $this->request->only(['server_cate_id', 'limit']);
        $this->success('ok', CarServerLogic::getCarServerList($params));
    }
}