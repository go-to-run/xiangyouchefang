<?php

namespace app\common\model;

use think\Model;

/**
 * 会员余额日志模型
 */
class UserMoneyLog extends Model
{

    // 表名
    protected $name = 'user_money_log';
    // 开启自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';
    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = '';
    // 追加属性
    protected $append = [
        'status_text',
        'type_text',
        'change_type_text'
    ];

    public function getStatusTextAttr($value, $data)
    {
        $status = [
            0 => '待结算',
            1 => '已结算'
        ];
        return isset($status[$data['status']]) ? $status[$data['status']] : '';
    }

    public function getTypeTextAttr($value, $data)
    {
        $type = [
            0 => '未知',
            1 => '长期租车收入',
            2 => '短期租车收入',
            3 => '托管收入'
        ];
        return isset($type[$data['type']]) ? $type[$data['type']] : '';
    }

    public function getChangeTypeTextAttr($value, $data)
    {
        $changeType = [
            0 => '收入',
            1 => '支出'
        ];
        return isset($changeType[$data['change_type']]) ? $changeType[$data['change_type']] : '';
    }

    public function user()
    {
        return $this->belongsTo('User', 'user_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }
}
