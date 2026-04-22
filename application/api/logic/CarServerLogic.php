<?php

namespace app\api\logic;

use addons\wechatservice\logic\BaseLogic;
use app\common\model\CarServer;

class CarServerLogic extends BaseLogic
{
    public static function getCarServerList($params)
    {
         $data = CarServer::field(['id', 'name', 'server_cate_id', 'image', 'desc', 'price']);
         if (isset($params['server_cate_id'])) {
             $data = $data->where('server_cate_id', $params['server_cate_id']);
         }

         return $data->paginate($params['limit'] ?? 10);
    }
}