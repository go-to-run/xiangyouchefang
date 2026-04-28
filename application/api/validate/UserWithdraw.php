<?php

namespace app\api\validate;

use think\Validate;

class UserWithdraw extends Validate
{
    /**
     * 验证规则
     */
    protected $rule = [
        'user_id' => 'require|number',
        'money' => 'require|float|gt:0',
        'withdraw_type' => 'require|in:0,1,2',
        'account_name' => 'require|max:255',
        'account_no' => 'require|max:255',
    ];

    /**
     * 字段描述
     */
    protected $field = [
        'user_id' => '用户ID',
        'money' => '提现金额',
        'withdraw_type' => '提现方式',
        'account_name' => '账户名称',
        'account_no' => '账户账号',
    ];

    /**
     * 提示消息
     */
    protected $message = [
        'user_id.require' => '用户ID不能为空',
        'user_id.number' => '用户ID必须是数字',
        'money.require' => '提现金额不能为空',
        'money.float' => '提现金额必须是数字',
        'money.gt' => '提现金额必须大于0',
        'withdraw_type.require' => '提现方式不能为空',
        'withdraw_type.in' => '提现方式不正确',
        'account_name.require' => '账户名称不能为空',
        'account_name.max' => '账户名称不能超过255个字符',
        'account_no.require' => '账户账号不能为空',
        'account_no.max' => '账户账号不能超过255个字符',
    ];

    /**
     * 验证场景
     */
    protected $scene = [
        'apply' => [
            'user_id', 'money'
        ],
    ];
}
