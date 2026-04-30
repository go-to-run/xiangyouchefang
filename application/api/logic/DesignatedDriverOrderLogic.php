<?php

namespace app\api\logic;

use app\common\enum\OrderEnum;
use app\common\logic\BaseLogic;
use app\common\logic\SnLogic;
use app\common\model\DesignatedDriver;
use app\common\model\DesignatedDriverOrder;
use app\common\model\Driver;
use fast\Geo;
use think\Cache;

class DesignatedDriverOrderLogic extends BaseLogic
{
    /**
     * 订单列表
     *
     * @param $params
     * @return \think\Paginator
     * @throws \think\exception\DbException
     */
    public static function lists($params)
    {
        $limit = $params['limit'] ?? 10;
        return DesignatedDriverOrder::with([
            'car' => function ($query) {
                $query->field('id,name,car_num,image,type,car_type');
            },
        ])
            ->field('id,sn,car_id,application_time,start_add,end_add,amount,payamount,pay_status,orderstate,create_time')
            ->where('user_id', $params['user_id'])
            ->order('id desc')
            ->paginate($limit);
    }

    /**
     * 代驾下单
     *
     * @param $params
     * @return array|false
     */
    public static function buy($params)
    {
        // 验证代驾服务是否存在
        $driverService = DesignatedDriver::find($params['designated_driver_id']);
        if (empty($driverService)) {
            self::setError('代驾服务数据异常');
            return false;
        } elseif ($driverService->switch == 0) {
            self::setError('代驾服务已下架');
            return false;
        }

        if (isset($params['driver_id'])) {
            $driver = Driver::find($params['driver_id']);
            if (empty($driver)) {
                self::setError('司机数据异常');
                return false;
            }
        }

        // 生成订单号
        $sn = SnLogic::generateContractNo('DJ');
        $params['distance'] = Geo::getDistance($params['start_add_coordinates'], $params['end_add_coordinates'], 2, true);

        // 计算订单金额（可根据距离、时间等计算）
        $amount = self::calculateAmount($driverService, $params['distance'] ?? 0);
        $orderData = [
            'sn' => $sn,
            'driver_id' => $params['driver_id'] ?? 0,
            'user_id' => $params['user_id'],
            'designated_driver_id' => $driverService['id'],
            'car_id' => $params['car_id'],
            'application_time' => $params['application_time'] ? strtotime($params['application_time']) : 0,
            'start_add' => $params['start_add'],
            'end_add' => $params['end_add'],
            'start_add_coordinates' => $params['start_add_coordinates'],
            'end_add_coordinates' => $params['end_add_coordinates'],
            'distance' => $params['distance'] ?? 0,
            'contact' => $params['contact'],
            'mobile' => $params['mobile'],
            'remark' => $params['remark'] ?? '',
            'amount' => $amount,
            'orderstate' => 0,
        ];

        try {
            $order = DesignatedDriverOrder::create($orderData);
            return [
                'id' => $order->id,
                'sn' => $sn,
                'type' => OrderEnum::TYPE_DESIGNATED_DRIVER
            ];
        } catch (\Exception $e) {
            self::setError($e->getMessage());
            return false;
        }
    }

    /**
     * 计算订单金额
     *
     * @param $driverService
     * @param $distance
     * @return float
     */
    private static function calculateAmount($driverService, $distance)
    {
        // 基础费用
        $basePrice = (float)$driverService['starting_price'] ?? 0;
        
        // 根据距离计算额外费用
        $distancePrice = 0;
        $startingDistance = bcsub($distance, $driverService['starting_distance'], 2);
        if ($startingDistance > 0) {
            $distancePrice += (float)bcmul($startingDistance, $driverService['exceed_price'], 2);
        }

        return $basePrice + $distancePrice;
    }

    /**
     * 将订单加入抢单池（使用Redis防止超卖）
     *
     * @param $orderId
     * @return bool
     */
    public static function addToGrabPool($orderId)
    {
        $key = 'designated_driver_order_grab:' . $orderId;
        
        // 设置订单为待抢单状态，有效期30分钟
        $expire = 1800;
        Cache::set($key, 0, $expire);
        
        return true;
    }

    /**
     * 司机抢单（使用Redis锁防止并发）
     *
     * @param $orderId
     * @param $driverId
     * @return bool
     */
    public static function grabOrder($orderId, $driverId)
    {
        $key = 'designated_driver_order_grab:' . $orderId;
        $lockKey = 'designated_driver_order_lock:' . $orderId;
        
        // 使用Redis分布式锁防止并发
        $lock = Cache::store('redis')->handler();
        if (!$lock) {
            self::setError('系统繁忙，请稍后重试');
            return false;
        }
        
        // 尝试获取锁
        $acquired = $lock->set($lockKey, $driverId, ['NX', 'EX' => 10]);
        if (!$acquired) {
            self::setError('订单正在被其他司机抢单，请稍后重试');
            return false;
        }
        
        try {
            // 检查订单是否已被抢
            $grabStatus = Cache::get($key);
            if ($grabStatus === false || $grabStatus === 1) {
                self::setError('订单已被其他司机抢走');
                return false;
            }
            
            // 标记订单已被抢
            Cache::set($key, 1, 1800);
            
            // 更新订单状态为待服务
            $order = DesignatedDriverOrder::find($orderId);
            if (!$order) {
                self::setError('订单不存在');
                return false;
            }
            
            $order->save([
                'orderstate' => 3, // 待服务
                'driver_id' => $driverId
            ]);
            
            return true;
        } finally {
            // 释放锁
            $lock->del($lockKey);
        }
    }
}
