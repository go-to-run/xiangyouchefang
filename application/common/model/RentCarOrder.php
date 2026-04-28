<?php

namespace app\common\model;

use think\Model;
use traits\model\SoftDelete;

class RentCarOrder extends Model
{
    use SoftDelete;

    protected $name = 'rent_car_order';
    protected $autoWriteTimestamp = false;
    protected $createTime = false;
    protected $updateTime = false;
    protected $deleteTime = false;

    protected $append = [
        'orderstate_text',
        'type_text',
        'take_time_text',
        'return_time_text',
        'accept_time_text',
        'pickup_time_text',
        'return_confirm_time_text',
        'create_time_text',
    ];

    public static $orderstateTexts = [
        0 => '待接单',
        1 => '已取消',
        2 => '已失效',
        3 => '已接单',
        4 => '租赁中',
        5 => '已完成',
        6 => '退款',
    ];

    public static $typeTexts = [0 => '按月', 1 => '按季度', 2 => '按天', 3 => '按小时'];

    public function getOrderstateTextAttr($value, $data)
    {
        return self::$orderstateTexts[$data['orderstate']] ?? '-';
    }

    public function getTypeTextAttr($value, $data)
    {
        return self::$typeTexts[$data['type']] ?? '-';
    }

    public function getTakeTimeTextAttr($value, $data)
    {
        $v = $data['take_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getReturnTimeTextAttr($value, $data)
    {
        $v = $data['return_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getAcceptTimeTextAttr($value, $data)
    {
        $v = $data['accept_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getPickupTimeTextAttr($value, $data)
    {
        $v = $data['pickup_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getReturnConfirmTimeTextAttr($value, $data)
    {
        $v = $data['return_confirm_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getCreateTimeTextAttr($value, $data)
    {
        $v = $data['create_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function car()
    {
        return $this->hasOne(UserCar::class, 'id', 'car_id');
    }

    public function rentCar()
    {
        return $this->hasOne(RentCar::class, 'id', 'rent_car_id');
    }

    public function user()
    {
        return $this->belongsTo('User', 'user_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }

    public function serviceProvider()
    {
        return $this->hasOne(ServiceProvider::class, 'id', 'service_provider_id');
    }
}
