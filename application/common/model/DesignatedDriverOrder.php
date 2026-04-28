<?php

namespace app\common\model;

use think\Model;

class DesignatedDriverOrder extends Model
{
    // 表名
    protected $name = 'designated_driver_order';
    
    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';

    // 定义时间戳字段名
    protected $createTime = 'create_time';
    protected $updateTime = 'update_time';
    protected $deleteTime = 'delete_time';

    // 追加属性
    protected $append = [
        'orderstate_text',
        'pay_status_text',
        'application_time_text',
        'create_time_text',
        'pay_time_text'
    ];

    public function getOrderstateList()
    {
        return [
            '0' => '正常',
            '1' => '已取消',
            '2' => '已失效',
            '3' => '待服务',
            '4' => '服务中',
            '5' => '已完成',
            '6' => '退款'
        ];
    }

    public function getPayStatusList()
    {
        return [
            '0' => '待付款',
            '1' => '已付款'
        ];
    }

    public function getOrderstateTextAttr($value, $data)
    {
        $value = $value ?: ($data['orderstate'] ?? '');
        $list = $this->getOrderstateList();
        return $list[$value] ?? '';
    }

    public function getPayStatusTextAttr($value, $data)
    {
        $value = $value ?: ($data['pay_status'] ?? '');
        $list = $this->getPayStatusList();
        return $list[$value] ?? '';
    }

    public function getApplicationTimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['application_time'] ?? '');
        return is_numeric($value) ? date("Y-m-d H:i:s", $value) : $value;
    }

    public function getCreateTimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['create_time'] ?? '');
        return is_numeric($value) ? date("Y-m-d H:i:s", $value) : $value;
    }

    public function getPayTimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['pay_time'] ?? '');
        return is_numeric($value) ? date("Y-m-d H:i:s", $value) : $value;
    }

    protected function setApplicationTimeAttr($value)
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

    protected function setDeleteTimeAttr($value)
    {
        return $value === '' ? null : ($value && !is_numeric($value) ? strtotime($value) : $value);
    }

    protected function setPayTimeAttr($value)
    {
        return $value === '' ? null : ($value && !is_numeric($value) ? strtotime($value) : $value);
    }

    public function user()
    {
        return $this->belongsTo('User', 'user_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }

    public function car()
    {
        return $this->belongsTo(UserCar::class, 'car_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }
}
