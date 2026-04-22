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
}