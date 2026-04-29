<?php

namespace app\common\model;

use think\Model;


class ServiceProvider extends Model
{

    // 表名
    protected $name = 'service_provider';

    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';

    // 定义时间戳字段名
    protected $createTime = 'create_time';
    protected $updateTime = 'update_time';
    protected $deleteTime = false;

    // 追加属性
    protected $append = [
        'create_time_text',
        'update_time_text',
        'delete_time_text',
        'status_text'
    ];


    public $ststusText = ['待审核', '通过待签约', '已签约', '审核拒绝'];

    public function getImageAttr($value)
    {
        return empty($value) ? '' : cdnurl($value, true);
    }

    public function getBusinessLicenseImageAttr($value)
    {
        return empty($value) ? '' : cdnurl($value, true);
    }

    public function getIndustryLicenseAttr($value)
    {
        return empty($value) ? '' : cdnurl($value, true);
    }

    public function getStatusTextAttr($value, $data)
    {
        return isset($data['status']) ? $this->ststusText[$data['status']] ?? '-' : '-';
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


    public function getDeleteTimeTextAttr($value, $data)
    {
        $value = $value ?: ($data['delete_time'] ?? '');
        return is_numeric($value) ? date("Y-m-d H:i:s", $value) : $value;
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


    public function cate()
    {
        return $this->belongsTo('app\common\model\server\Cate', 'cate_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }
}
