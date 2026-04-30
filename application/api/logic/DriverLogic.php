<?php

namespace app\api\logic;

use app\common\logic\BaseLogic;
use app\common\model\Driver;

class DriverLogic extends BaseLogic
{
    public static function lists($limit = 10)
    {
        return Driver::where('switch', 1)->where('online', 1)->paginate($limit);
    }
}