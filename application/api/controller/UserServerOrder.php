<?php

namespace app\api\controller;

use app\api\logic\ServerOrderLogic;
use app\common\controller\Api;

class UserServerOrder extends Api
{
    protected $noNeedRight = ['*'];

    public function lists()
    {
        $params = $this->request->only(['limit']);
        $params['user_id'] = $this->auth->id;
        $this->success('ok', ServerOrderLogic::lists($params));
    }

    /**
     * 订单详情
     *
     * @user: YΩ
     * @date: 2026/4/29
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function detail()
    {
        $id = $this->request->param('id');
        $userId = $this->auth->id;
        $this->success('ok', ServerOrderLogic::detail($id, $userId));
    }

    /**
     * 服务预约下单
     *
     * @user: YΩ
     * @date: 2026/4/29
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function buy()
    {
        $param = $this->request->only(['server_id', 'car_name', 'car_num', 'application_time', 'contact', 'mobile', 'remark']);
        $validate = $this->validate($param, [
            'server_id' => 'require|integer',
            'car_name' => 'require',
            'car_num' => 'require',
            'application_time' => 'require|date',
            'contact' => 'require',
            'mobile' => 'require',
        ], [
            'server_id' => '服务数据异常',
            'car_name' => '请输入车辆品牌名称',
            'car_num' => '请输入车牌号',
            'application_time.require' => '请选择预约时间',
            'application_time.date' => '预约时间格式错误',
            'contact' => '请输入联系人',
            'mobile' => '请输入手机号',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }
        $param['user_id'] = $this->auth->id;
        $data = ServerOrderLogic::buy($param);
        if ($data === false) {
            $this->error(ServerOrderLogic::getError());
        }
        $this->success('ok', $data);
    }
}