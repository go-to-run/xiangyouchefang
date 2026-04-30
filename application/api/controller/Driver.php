<?php

namespace app\api\controller;

use app\api\logic\DriverLogic;
use app\common\controller\Api;

class Driver extends Api
{
    protected $noNeedRight = '*';
    public function index()
    {
        $data = DriverLogic::lists();
        return $this->success('ok', $data);
    }
}