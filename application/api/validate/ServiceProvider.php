<?php

namespace app\api\validate;

use think\Validate;

class ServiceProvider extends Validate
{
    /**
     * 验证规则
     */
    protected $rule = [
        'user_id' => 'require|number',
        'image' => 'require',
        'name' => 'require|max:255',
        'cate_id' => 'require|number',
        'address' => 'require|max:255',
        'mobile' => 'require|regex:/^1[3-9]\d{9}$/',
        'business_hours' => 'require|max:255',
        'desc' => 'require|max:2000',
        'unified_credit_code' => 'require|max:255',
        'legal_representative' => 'require|max:255',
        'document_type' => 'require|max:255',
        'id_number' => 'require|max:255',
        'business_license_image' => 'require',
        'industry_license' => 'require',
    ];

    /**
     * 字段描述
     */
    protected $field = [
        'user_id' => '用户ID',
        'image' => '店铺头像',
        'name' => '店铺名称',
        'cate_id' => '店铺类型',
        'address' => '店铺地址',
        'mobile' => '联系电话',
        'business_hours' => '营业时间',
        'desc' => '店铺简介',
        'unified_credit_code' => '统一信用代码',
        'legal_representative' => '法人代表',
        'document_type' => '证件类型',
        'id_number' => '证件号码',
        'business_license_image' => '营业执照',
        'industry_license' => '行业许可证',
    ];

    /**
     * 提示消息
     */
    protected $message = [
        'user_id.require' => '用户ID不能为空',
        'user_id.number' => '用户ID必须是数字',
        'image.require' => '店铺头像不能为空',
        'name.require' => '店铺名称不能为空',
        'name.max' => '店铺名称不能超过255个字符',
        'cate_id.require' => '店铺类型不能为空',
        'cate_id.number' => '店铺类型必须是数字',
        'address.require' => '店铺地址不能为空',
        'address.max' => '店铺地址不能超过255个字符',
        'mobile.require' => '联系电话不能为空',
        'mobile.regex' => '手机号格式不正确',
        'business_hours.require' => '营业时间不能为空',
        'business_hours.max' => '营业时间不能超过255个字符',
        'desc.require' => '店铺简介不能为空',
        'desc.max' => '店铺简介不能超过2000个字符',
        'unified_credit_code.require' => '统一信用代码不能为空',
        'unified_credit_code.max' => '统一信用代码不能超过255个字符',
        'legal_representative.require' => '法人代表不能为空',
        'legal_representative.max' => '法人代表不能超过255个字符',
        'document_type.require' => '证件类型不能为空',
        'document_type.max' => '证件类型不能超过255个字符',
        'id_number.require' => '证件号码不能为空',
        'id_number.max' => '证件号码不能超过255个字符',
        'business_license_image.require' => '营业执照不能为空',
        'industry_license.require' => '行业许可证不能为空',
    ];

    /**
     * 验证场景
     */
    protected $scene = [
        'apply' => [
            'user_id', 'image', 'name', 'cate_id', 'address', 'mobile',
            'business_hours', 'desc', 'unified_credit_code', 'legal_representative',
            'document_type', 'id_number', 'business_license_image', 'industry_license'
        ],
    ];
}