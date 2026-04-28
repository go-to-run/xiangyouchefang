<?php

namespace app\api\controller;

use app\api\logic\CarOwnerCertificationLogic;
use app\common\controller\Api;

class CarOwnerCertification extends Api
{
    protected $noNeedRight = ['*'];

    /**
     * 车主实名认证申请
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @return void
     */
    public function application()
    {
        $params = $this->request->only([
            'name', 'gender', 'mobile', 'id_card_number', 'validity_period_time', 'id_card_positive', 'id_card_back_side', 'vehicle_license'
        ]);
        $validate = $this->validate($params, [
            'name' => 'require',
            'gender' => 'require|in:1,2',
            'mobile' => 'require|mobile',
            'id_card_number' => 'require',
            'validity_period_time' => 'require|date',
            'id_card_positive' => 'require',
            'id_card_back_side' => 'require',
            'vehicle_license' => 'require',
        ], [
            'name' => '请输入姓名',
            'gender' => '请选择性别',
            'mobile' => '请输入手机号',
            'id_card_number' => '请输入身份证号',
            'validity_period_time' => '请选择有效期',
            'id_card_positive' => '请上传身份证正面',
            'id_card_back_side' => '请上传身份证反面',
            'vehicle_license' => '请上传车辆行驶证',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }
        $params['user_id'] = $this->auth->id;
        $data = CarOwnerCertificationLogic::application($params);
        if ($data === false) {
            $this->error(CarOwnerCertificationLogic::getError());
        }
        $this->success('ok');
    }

    /**
     * 获取车主认证详情
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function getDetail()
    {
        $userId = $this->auth->id;
        $detail = CarOwnerCertificationLogic::getDetail($userId);
        $this->success('ok', $detail);
    }

    /**
     * 车主认证重提
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function resubmit()
    {
        $params = $this->request->only([
            'id', 'name', 'gender', 'mobile', 'id_card_number', 'validity_period_time', 'id_card_positive', 'id_card_back_side', 'vehicle_license'
        ]);
        $validate = $this->validate($params, [
            'id' => 'require|integer',
            'name' => 'require',
            'gender' => 'require|in:1,2',
            'mobile' => 'require|mobile',
            'id_card_number' => 'require',
            'validity_period_time' => 'require|date',
            'id_card_positive' => 'require',
            'id_card_back_side' => 'require',
            'vehicle_license' => 'require',
        ], [
            'id' => '请输入ID',
            'name' => '请输入姓名',
            'gender' => '请选择性别',
            'mobile' => '请输入手机号',
            'id_card_number' => '请输入身份证号',
            'validity_period_time' => '请选择有效期',
            'id_card_positive' => '请上传身份证正面',
            'id_card_back_side' => '请上传身份证反面',
            'vehicle_license' => '请上传车辆行驶证',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }
        $params['user_id'] = $this->auth->id;
        $data = CarOwnerCertificationLogic::resubmit($params);
        if ($data === false) {
            $this->error(CarOwnerCertificationLogic::getError());
        }
        $this->success('ok');
    }
}