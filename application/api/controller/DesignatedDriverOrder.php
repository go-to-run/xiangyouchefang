<?php

namespace app\api\controller;

use app\api\logic\DesignatedDriverOrderLogic;
use app\common\controller\Api;

class DesignatedDriverOrder extends Api
{
    protected $noNeedRight = ['*'];

    /**
     * 订单列表
     */
    public function lists()
    {
        $params = $this->request->only(['page', 'limit']);
        $params['user_id'] = $this->auth->id;
        $this->success('ok', DesignatedDriverOrderLogic::lists($params));
    }

    /**
     * 代驾下单
     */
    public function buy()
    {
        $param = $this->request->only([
            'designated_driver_id', 'car_id', 'application_time', 'start_add', 'end_add',
            'start_add_coordinates', 'end_add_coordinates', 'contact', 'mobile', 'remark'
        ]);

        $validate = $this->validate($param, [
            'designated_driver_id' => 'require|integer',
            'car_id' => 'require|integer',
            'start_add' => 'require',
            'end_add' => 'require',
            'start_add_coordinates' => 'require',
            'end_add_coordinates' => 'require',
            'contact' => 'require',
            'mobile' => 'require',
            'appointment_type' => 'require|in:1,2',
            'application_time' => 'require',
        ], [
            'designated_driver_id' => '代驾服务数据异常',
            'car_id' => '请选择车辆',
            'start_add' => '请输入出发地',
            'end_add' => '请输入目的地',
            'start_add_coordinates' => '请输入出发地经纬度',
            'end_add_coordinates' => '请输入目的地经纬度',
            'contact' => '请输入联系人',
            'mobile' => '请输入手机号',
            'appointment_type' => '请选择预约类型',
            'application_time.require' => '请选择预约时间'
        ]);

        if ($validate !== true) {
            $this->error($validate);
        }
        $param['application_time'] = strtotime($param['application_time']);
        if ($param['application_time'] < time()) {
            $this->error('预约时间不能小于当前时间');
        }

        $param['user_id'] = $this->auth->id;
        $data = DesignatedDriverOrderLogic::buy($param);
        if ($data === false) {
            $this->error(DesignatedDriverOrderLogic::getError());
        }
        $this->success('ok', $data);
    }
}
