<?php

namespace app\common\model;

use think\Model;


class CarOwnerCertification extends Model
{

    

    

    // 表名
    protected $name = 'car_owner_certification';
    
    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';

    // 定义时间戳字段名
    protected $createTime = 'create_time';
    protected $updateTime = 'update_time';
    protected $deleteTime = false;

    // 追加属性
    protected $append = [
        'validity_period_time_text',
        'create_time_text',
        'update_time_text',
        'status_text',
    ];

    protected $status = [
        0 => '待审核',
        1 => '审核通过',
        2 => '审核不通过',
    ];

    public function getStatusTextAttr($value, $data)
    {
        return isset($data['status']) ? $this->status[$data['status']] ?? '' : '';
    }
    



    public function getValidityPeriodTimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['validity_period_time'] ?? '');
        return is_numeric($value) ? date("Y-m-d H:i:s", $value) : $value;
    }


    public function getCreateTimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['create_time'] ?? '');
        return is_numeric($value) ? date("Y-m-d H:i:s", $value) : $value;
    }


    public function getUpdateTimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['update_time'] ?? '');
        return is_numeric($value) ? date("Y-m-d H:i:s", $value) : $value;
    }

    protected function setValidityPeriodTimeAttr($value)
    {
        return $value === '' ? null : ($value && !is_numeric($value) ? strtotime($value) : $value);
    }

    protected function setCreateTimeAttr($value)
    {
        return $value === '' ? null : ($value && !is_numeric($value) ? strtotime($value) : $value);
    }

    protected function setUpdateTimeAttr($value)
    {
        return $value === '' ? null : ($value && !is_numeric($value) ? strtotime($value) : $value);
    }


}
