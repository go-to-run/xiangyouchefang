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

    /**
     * 服务详情
     *
     * @user: YΩ
     * @date: 2026/4/24
     * @param $id
     * @return array|bool|\PDOStatement|string|\think\Model|null
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function getDetail($id)
    {
        return CarServer::with([
            'service_provider' => function ($query) {
                $query->field('id,image,name,business_hours,address,number_services');
            }
        ])->find($id);
    }
}