<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\RentCarOrder as RentCarOrderModel;
use app\common\model\ServiceProvider as ServiceProviderModel;

/**
 * 租赁订单（商家端）
 */
class RentCarOrder extends Api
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
     * 租赁订单列表
     * GET ?status=all|accepted|renting|completed&limit=10
     */
    public function list()
    {
        $provider = $this->getProvider();
        $status   = $this->request->get('status', 'all');
        $limit    = $this->request->get('limit', 10);

        $query = RentCarOrderModel::where('service_provider_id', $provider['id'])
            ->with([
                'car' => function ($q) {
                    $q->field('id,name,car_num,image,type,seating_capacity,car_type');
                },
            ])
            ->order('id', 'desc');

        $statusMap = ['accepted' => 3, 'renting' => 4, 'completed' => 5];

        if ($status !== 'all' && isset($statusMap[$status])) {
            $query->where('orderstate', $statusMap[$status]);
        } else {
            $query->where('orderstate', 'in', '0,3,4,5');
        }

        $this->success('ok', $query->paginate($limit));
    }

    /**
     * 租赁订单详情
     * GET ?id=
     */
    public function detail()
    {
        $provider = $this->getProvider();
        $id       = $this->request->get('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $order = RentCarOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->with([
                'car' => function ($q) {
                    $q->field('id,name,car_num,image,type,seating_capacity,car_type');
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

        $order = RentCarOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('orderstate', 0)
            ->find();

        if (empty($order)) {
            $this->error('订单不存在或状态异常');
        }

        $now              = time();
        $order->orderstate  = 3;
        $order->accept_time = $now;
        $order->update_time = $now;
        $order->save();

        $this->success('接单成功');
    }

    /**
     * 确认取车（已接单 → 租赁中）
     * POST id=
     */
    public function carPickup()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $order = RentCarOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('orderstate', 3)
            ->find();

        if (empty($order)) {
            $this->error('订单不存在或状态异常');
        }

        $now               = time();
        $order->orderstate  = 4;
        $order->pickup_time = $now;
        $order->update_time = $now;
        $order->save();

        $this->success('已确认取车');
    }

    /**
     * 确认还车（租赁中 → 已完成）
     * POST id=
     */
    public function carReturn()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $order = RentCarOrderModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('orderstate', 4)
            ->find();

        if (empty($order)) {
            $this->error('订单不存在或状态异常');
        }

        $now                       = time();
        $order->orderstate          = 5;
        $order->return_confirm_time = $now;
        $order->update_time         = $now;
        $order->save();

        $this->success('已确认还车，订单完成');
    }
}
