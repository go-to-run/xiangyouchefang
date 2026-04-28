<?php

namespace app\api\validate;

use think\Validate;

class CarHosting extends Validate
{
    /**
     * 验证规则
     */
    protected $rule = [
        'car_id' => 'require|number',
        'user_id' => 'require|number',
        'name' => 'require|max:255',
        'mobile' => 'require|regex:/^1[3-9]\d{9}$/',
        'custody_time' => 'require|date',
        'custody_period' => 'require|max:255',
        'address' => 'require|max:255',
    ];

    /**
     * 字段描述
     */
    protected $field = [
        'car_id' => '车辆ID',
        'user_id' => '用户ID',
        'name' => '联系人',
        'mobile' => '联系方式',
        'custody_time' => '托管时间',
        'custody_period' => '托管期限',
        'address' => '车辆地址',
    ];

    /**
     * 提示消息
     */
    protected $message = [
        'car_id.require' => '车辆ID不能为空',
        'car_id.number' => '车辆ID必须是数字',
        'user_id.require' => '用户ID不能为空',
        'user_id.number' => '用户ID必须是数字',
        'name.require' => '联系人不能为空',
        'name.max' => '联系人不能超过255个字符',
        'mobile.require' => '联系方式不能为空',
        'mobile.regex' => '手机号格式不正确',
        'custody_time.require' => '托管时间不能为空',
        'custody_time.date' => '托管时间必须是日期格式',
        'custody_period.require' => '托管期限不能为空',
        'custody_period.max' => '托管期限不能超过255个字符',
        'address.require' => '车辆地址不能为空',
        'address.max' => '车辆地址不能超过255个字符',
    ];

    /**
     * 验证场景
     */
    protected $scene = [
        'add' => [
            'car_id', 'user_id', 'name', 'mobile',
            'custody_time', 'custody_period', 'address'
        ],
    ];
}
