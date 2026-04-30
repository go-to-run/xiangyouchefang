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
    

    

    public function getImageAttr($value)
    {
        return empty($value) ? '' : cdnurl($value, true);
    }

    public function getVlImageAttr($value)
    {
        return empty($value) ? '' : cdnurl($value, true);
    }

    public function getInsurancePolicyImagesAttr($value)
    {
        return empty($value) ? '' : cdnurl($value, true);
    }

    public function getTypeTextAttr($value, $data)
    {
        return isset($data['type']) ? UserCarEnum::getTypeText($data['type']) : '-';
    }

    public function getCarTypeTextAttr($value, $data)
    {
        return isset($data['car_type']) ? UserCarEnum::getCarTypeText($data['car_type']) : '-';
    }

    public function setVlValidityPeriodAttr($value)
    {
        return $value === '' ? null : ($value && !is_numeric($value) ? strtotime($value) : $value);
    }

    public function setInsuranceValidityPeriodAttr($value)
    {
        return $value === '' ? null : ($value && !is_numeric($value) ? strtotime($value) : $value);
    }




    public function user()
    {
        return $this->belongsTo('User', 'user_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }

    public function serviceProvider()
    {
        return $this->belongsTo('ServiceProvider', 'service_provider_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }
}
