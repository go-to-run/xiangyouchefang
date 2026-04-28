<?php

namespace app\common\model;

use think\Model;

class DesignatedDriver extends Model
{
    // 表名
    protected $name = 'designated_driver';

    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';

    // 定义时间戳字段名
    protected $createTime = 'create_time';
    protected $updateTime = 'update_time';
    protected $deleteTime = 'delete_time';

    protected $resultSetType = 'collection';

    // 追加属性
    protected $append = [

    ];

    public function getSwitchTextAttr($value, $data)
    {
        $switch = [
            0 => '下架',
            1 => '上架'
        ];
        return isset($data['switch']) ? $switch[$data['switch']] ?? '' : '';
    }

    public function getImageAttr($value)
    {
        return empty($value) ? '' : cdnurl($value, true);
    }
}
