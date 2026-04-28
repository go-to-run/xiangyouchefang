<?php

namespace app\common\model;

use think\Model;
use traits\model\SoftDelete;

class ServerOrder extends Model
{
    use SoftDelete;

    protected $name = 'server_order';
    protected $autoWriteTimestamp = false;
    protected $createTime = false;
    protected $updateTime = false;
    protected $deleteTime = false;

    protected $append = [
        'orderstate_text',
        'application_time_text',
        'create_time_text',
        'accept_time_text',
        'service_time_text',
        'complete_time_text',
    ];

    public static $orderstateTexts = [
        0 => '待接单',
        1 => '已取消',
        2 => '已失效',
        3 => '已接单',
        4 => '服务中',
        5 => '已完成',
        6 => '退款',
    ];

    public function getOrderstateTextAttr($value, $data)
    {
        return self::$orderstateTexts[$data['orderstate']] ?? '-';
    }

    public function getApplicationTimeTextAttr($value, $data)
    {
        $v = $data['application_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getCreateTimeTextAttr($value, $data)
    {
        $v = $data['create_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getAcceptTimeTextAttr($value, $data)
    {
        $v = $data['accept_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getServiceTimeTextAttr($value, $data)
    {
        $v = $data['service_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getCompleteTimeTextAttr($value, $data)
    {
        $v = $data['complete_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function server()
    {
        return $this->hasOne(CarServer::class, 'id', 'server_id');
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
