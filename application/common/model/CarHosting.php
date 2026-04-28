<?php

namespace app\common\model;

use think\Model;

class CarHosting extends Model
{
    // 表名
    protected $name = 'car_hosting';
    
    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';

    // 定义时间戳字段名
    protected $createTime = 'create_time';
    protected $updateTime = 'update_time';
    protected $deleteTime = 'delete_time';

    // 追加属性
    protected $append = [
        'status_text'
    ];

    public function getStatusTextAttr($value, $data)
    {
        $status = [
            0 => '已发布',
            1 => '已托管',
            2 => '已过期'
        ];
        return isset($status[$data['status']]) ? $status[$data['status']] : '';
    }

    public function car()
    {
        return $this->hasOne(UserCar::class, 'id', 'car_id');
    }

    public function user()
    {
        return $this->hasOne(User::class, 'id', 'user_id');
    }
}
