<?php

namespace app\api\logic;

use app\common\library\FissionLog;
use app\common\logic\BaseLogic;
use app\common\logic\SnLogic;
use app\common\model\RentCar;
use app\common\model\RentCarOrder;

class RentCarOrderLogic extends BaseLogic
{
    /**
     * 用户下租赁订单
     *
     * @param array $params rent_car_id, take_time, take_address, return_time, return_address, contact, mobile, remark, user_id
     * @return array|false
     */
    public static function buy($params)
    {
        $rentCar = RentCar::find($params['rent_car_id']);
        FissionLog::info('RentCarOrder buy 诊断', [
            'rent_car_id'  => $params['rent_car_id'],
            'car_found'    => !empty($rentCar),
            'status'       => $rentCar ? $rentCar['status'] : null,
            'delete_time'  => $rentCar ? $rentCar['delete_time'] : null,
        ], 'rent_car_order');
        if (empty($rentCar)) {
            self::setError('租车信息不存在');
            return false;
        }
        if ($rentCar['status'] != 1) {
            self::setError('该车辆暂不可租');
            return false;
        }

        $sn = SnLogic::generateContractNo('RC');
        $orderData = [
            'sn'                        => $sn,
            'user_id'                   => $params['user_id'],
            'rent_car_id'               => $rentCar['id'],
            'car_id'                    => $rentCar['car_id'],
            'service_provider_id'       => $rentCar['service_provider_id'],
            'service_provider_user_id'  => $rentCar['user_id'],
            'type'                      => $rentCar['type'],
            'rent'                      => $rentCar['rent'],
            'deposit'                   => $rentCar['deposit'],
            'take_time'                 => is_numeric($params['take_time']) ? (int)$params['take_time'] : strtotime($params['take_time']),
            'take_address'              => $params['take_address'],
            'return_time'               => is_numeric($params['return_time']) ? (int)$params['return_time'] : strtotime($params['return_time']),
            'return_address'            => $params['return_address'],
            'contact'                   => $params['contact'],
            'mobile'                    => $params['mobile'],
            'remark'                    => $params['remark'] ?? '',
            'amount'                    => $rentCar['rent'],
            'orderstate'                => 0,
            'create_time'               => time(),
            'update_time'               => time(),
        ];

        try {
            $order = RentCarOrder::create($orderData);
            return [
                'id' => $order->id,
                'sn' => $sn,
            ];
        } catch (\Exception $e) {
            self::setError($e->getMessage());
            return false;
        }
    }
}
