<?php

namespace app\api\controller;

use app\common\controller\Api;

class DesignatedDriver extends Api
{
    protected $noNeedRight = ['*'];
    public function lists()
    {
        $data = \app\common\model\DesignatedDriver::where('switch', 1)
            ->field(['id', 'name', 'image'])
            ->order('weigh', 'asc')
            ->select();
        $this->success('ok', $data);
    }
}