<?php

namespace app\api\controller;

use app\common\controller\Api;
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

        $statusMap = ['accepted' => 3, 'serving' => 4, 'completed' => 5];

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
