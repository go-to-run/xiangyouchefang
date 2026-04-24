<?php

namespace app\common\model;

use app\common\enum\UserCarEnum;
use think\Model;


class UserCar extends Model
{

    

    

    // 表名
    protected $name = 'user_car';
    
    // 自动写入时间戳字段
    protected $autoWriteTimestamp = false;

    // 定义时间戳字段名
    protected $createTime = false;
    protected $updateTime = false;
    protected $deleteTime = false;

    // 追加属性
    protected $append = [
        'type_text',
        'car_type_text'
    ];
    

    

    public function getTypeTextAttr($value, $data)
    {
        return UserCarEnum::getTypeText($data['type']);
    }

    public function getCarTypeTextAttr($value, $data)
    {
        return UserCarEnum::getCarTypeText($data['car_type']);
    }




    public function user()
    {
        return $this->belongsTo('User', 'user_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }
}
