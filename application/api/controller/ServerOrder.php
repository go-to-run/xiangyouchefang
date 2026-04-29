<?php

namespace app\api\controller;

use app\api\logic\ServerOrderLogic;
use app\common\controller\Api;
use app\common\library\FissionLog;
use app\common\model\ServerOrder as ServerOrderModel;
use app\common\model\ServiceProvider as ServiceProviderModel;

/**
 * 服务订单（商家端）
 */
class ServerOrder extends Api
{
    protected $noNeedRight = ['*'];

    protected function getProvider()
    {
        $provider = ServiceProviderModel::where('user_id', $this->auth->id)->find();
        if (empty($provider) || $provider['status'] != 2) {
            $this->error('商家账户异常，请联系客服');
        }
        return $provider;
    }

    /**
     * 用户预约服务下单
     * POST server_id= car_name= car_num= application_time= contact= mobile= remark=
     */
    public function buy()
    {
        $params = $this->request->only(['server_id', 'car_name', 'car_num', 'application_time', 'contact', 'mobile', 'remark']);
        $validate = $this->validate($params, [
            'server_id'        => 'require|integer',
            'car_name'         => 'require|max:255',
            'car_num'          => 'require|max:20',
            'application_time' => 'require|dateFormat:Y-m-d H:i:s',
            'contact'          => 'require|max:50',
            'mobile'           => 'require|regex:/^1[3-9]\d{9}$/',
        ], [
            'server_id.require'        => '请选择服务',
            'car_name.require'         => '请填写车辆品牌',
            'car_num.require'          => '请填写车牌号',
            'application_time.require' => '请选择预约时间',
            'application_time.dateFormat' => '预约时间格式错误，请用 Y-m-d H:i:s',
            'contact.require'          => '请填写联系人',
            'mobile.require'           => '请填写手机号',
            'mobile.regex'             => '手机号格式错误',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }

        $params['user_id'] = $this->auth->id;
        $result = ServerOrderLogic::buy($params);
        if ($result === false) {
            $this->error(ServerOrderLogic::getError());
        }
        $this->success('预约成功', $result);
    }

    /**
     * 服务订单列表
     * GET ?status=all|accepted|serving|completed&limit=10
     */
    public function list()
    {
        $provider   = $this->getProvider();
        $status     = $this->request->get('status', 'all');
        $limit      = $this->request->get('limit', 10);

        $query = ServerOrderModel::where('service_provider_id', $provider['id'])
            ->with([
                'server' => function ($q) {
                    $q->field('id,name,image,price');
                },
            ])
            ->order('id', 'desc');

        $statusMap = ['pending' => 0, 'accepted' => 3, 'serving' => 4, 'completed' => 5];

        if ($status !== 'all' && isset($statusMap[$status])) {
            $query->where('orderstate', $statusMap[$status]);
        } else {
            $query->where('orderstate', 'in', '0,3,4,5');
        }

        $this->success('ok', $query->paginate($limit));
    }

    /**
     * 服务订单详情
     * GET ?id=
     */
    public function detail()
    {
        $provider = $this->getProvider();
        $id       = $this->request->get('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $order = ServerOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->with([
                'server' => function ($q) {
                    $q->field('id,name,image,desc,price');
                },
            ])
            ->find();

        if (empty($order)) {
            $this->error('订单不存在');
        }
        $this->success('ok', $order);
    }

    /**
     * 接单（待接单 → 已接单）
     * POST id=
     */
    public function accept()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $rawOrder = ServerOrderModel::where('id', $id)->find();
        FissionLog::info('accept 诊断', [
            'request_id'          => $id,
            'provider_id'         => $provider['id'],
            'order_found'         => !empty($rawOrder),
            'orderstate'          => $rawOrder ? $rawOrder->orderstate : null,
            'pay_status'          => $rawOrder ? $rawOrder->pay_status : null,
            'service_provider_id' => $rawOrder ? $rawOrder->service_provider_id : null,
        ], 'server_order');

        $order = ServerOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('orderstate', 0)
            ->find();

        if (empty($order)) {
            $this->error('订单不存在或状态异常');
        }

        $now           = time();
        $order->orderstate   = 3;
        $order->accept_time  = $now;
        $order->update_time  = $now;
        $order->save();

        $this->success('接单成功');
    }

    /**
     * 立即服务（已接单 → 服务中）
     * POST id=
     */
    public function startService()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $order = ServerOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('orderstate', 3)
            ->find();

        if (empty($order)) {
            $this->error('订单不存在或状态异常');
        }

        $now                = time();
        $order->orderstate  = 4;
        $order->service_time = $now;
        $order->update_time = $now;
        $order->save();

        $this->success('操作成功');
    }

    /**
     * 确认完成（服务中 → 已完成）
     * POST id=
     */
    public function complete()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $order = ServerOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('orderstate', 4)
            ->find();

        if (empty($order)) {
            $this->error('订单不存在或状态异常');
        }

        $now                  = time();
        $order->orderstate    = 5;
        $order->complete_time = $now;
        $order->update_time   = $now;
        $order->save();

        $this->success('服务已完成');
    }
}
