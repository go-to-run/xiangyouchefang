<?php

namespace app\common\model;

use think\Model;

/**
 * 用户提现模型
 */
class UserWithdraw extends Model
{

    // 表名
    protected $name = 'user_withdraw';
    // 开启自动写入时间戳字段
    protected $autoWriteTimestamp = 'int';
    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = 'updatetime';
    protected $deleteTime = 'delete_time';
    // 追加属性
    protected $append = [
        'status_text',
        'withdraw_type_text'
    ];

    public function getStatusTextAttr($value, $data)
    {
        $status = [
            0 => '待审核',
            1 => '审核通过',
            2 => '已打款',
            3 => '已驳回'
        ];
        return isset($status[$data['status']]) ? $status[$data['status']] : '';
    }

    public function getWithdrawTypeTextAttr($value, $data)
    {
        $type = [
            0 => '微信',
            1 => '支付宝',
            2 => '银行卡'
        ];
        return isset($type[$data['withdraw_type']]) ? $type[$data['withdraw_type']] : '';
    }

    public function user()
    {
        return $this->belongsTo('User', 'user_id', 'id', [], 'LEFT')->setEagerlyType(0);
    }
}
