<?php

namespace app\common\model;

use think\Model;
use traits\model\SoftDelete;

class CarHosting extends Model
{
    use SoftDelete;

    protected $name = 'car_hosting';
    protected $autoWriteTimestamp = false;
    protected $createTime = false;
    protected $updateTime = false;
    protected $deleteTime = false;

    protected $append = [
        'hosting_state_text',
        'create_time_text',
        'inspect_time_text',
        'last_maintain_time_text',
        'next_maintain_time_text',
    ];

    public static $statusTexts = [0 => '待托管', 1 => '已托管', 2 => '已过期'];

    public function getHostingStateTextAttr($value, $data)
    {
        if (($data['status'] ?? 0) == 1) {
            return '已托管';
        }
        // 有商家接管但还未完成验车 = 验收中
        if (!empty($data['service_provider_id']) && empty($data['inspection_items'])) {
            return '验收中';
        }
        return '待托管';
    }

    public function getCreateTimeTextAttr($value, $data)
    {
        $v = $data['create_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getInspectTimeTextAttr($value, $data)
    {
        $v = $data['inspect_time'] ?? 0;
        return $v ? date('Y-m-d H:i:s', $v) : '';
    }

    public function getLastMaintainTimeTextAttr($value, $data)
    {
        $v = $data['last_maintain_time'] ?? 0;
        return $v ? date('Y-m-d', $v) : '';
    }

    public function getNextMaintainTimeTextAttr($value, $data)
    {
        $v = $data['next_maintain_time'] ?? 0;
        return $v ? date('Y-m-d', $v) : '';
    }

    public function getInspectionItemsAttr($value)
    {
        return $value ? json_decode($value, true) : [];
    }

    public function setInspectionItemsAttr($value)
    {
        return is_array($value) ? json_encode($value, JSON_UNESCAPED_UNICODE) : $value;
    }

    public function car()
    {
        return $this->hasOne(UserCar::class, 'id', 'car_id');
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
