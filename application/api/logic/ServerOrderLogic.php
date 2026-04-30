<?php

namespace app\api\logic;

use app\common\enum\OrderEnum;
use app\common\logic\BaseLogic;
use app\common\logic\SnLogic;
use app\common\model\CarServer;
use app\common\model\ServerOrder;

class ServerOrderLogic extends BaseLogic
{
    /**
     * 服务预约列表
     *
     * @user: YΩ
     * @date: 2026/4/24
     * @param $params
     * @return \think\Paginator
     * @throws \think\exception\DbException
     */
    public static function lists($params)
    {
        $limit = $params['limit'] ?? 10;
        return ServerOrder::with([
            'server' => function ($query) {
                $query->field('id,name,image,desc');
            },
        ])
            ->field('id,server_id,amount,orderstate,pay_status')
            ->where('user_id', $params['user_id'])
            ->paginate($limit);
    }

    /**
     * 订单详情
     *
     * @user: YΩ
     * @date: 2026/4/29
     * @param $id
     * @param $userId
     * @return array|bool|\PDOStatement|string|\think\Model|null
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function detail($id, $userId)
    {
        return ServerOrder::with([
            'server' => function ($query) {
                $query->field('id,name,image,desc');
            },
            'service_provider' => function ($query) {
                $query->field('id,name,image,image,number_services,address');
            }
        ])
            ->field('id,server_id,service_provider_id,amount,orderstate,pay_status')
            ->where('user_id', $userId)
            ->find($id);
    }

    /**
     * 添加订单
     *
     * @user: YΩ
     * @date: 2026/4/24
     * @param $params
     * @return array|false
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function buy($params)
    {
        $server = CarServer::find($params['server_id']);

        if (empty($server)) {
            self::setError('服务不存在');
            return false;
        } elseif ($server->switch == 0) {
            self::setError('服务已下架');
            return false;
        }

        $sn = SnLogic::generateContractNo('YF');
        $orderData = [
            'sn' => $sn,
            'user_id' => $params['user_id'],
            'server_id' => $server['id'],
            'service_provider_id' => $server['service_provider_id'],
            'service_provider_user_id' => $server['service_provider_user_id'],
            'car_name' => $params['car_name'],
            'car_num' => $params['car_num'],
            'application_time' => strtotime($params['application_time']),
            'contact' => $params['contact'],
            'mobile' => $params['mobile'],
            'remark' => $params['remark'] ?? '',
            'amount' => $server['price']
        ];

        try {
            $data = ServerOrder::create($orderData);
            return [
                'id'   => (int) $data->id,
                'sn'   => $data->sn,
                'type' => OrderEnum::TYPE_SERVER,
            ];
        } catch (\Exception $e) {
            self::setError($e->getMessage());
            return false;
        }

    }
}