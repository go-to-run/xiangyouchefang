<?php

namespace app\api\logic;

use addons\epay\library\Service;
use app\common\enum\OrderEnum;
use app\common\logic\BaseLogic;
use app\common\model\DesignatedDriverOrder;
use app\common\model\ServerOrder;

class PaymentLogic extends BaseLogic
{
    /**
     * 统一支付
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $params
     * @return \addons\epay\library\Collection|\addons\epay\library\RedirectResponse|\addons\epay\library\Response|false|null
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function pay($params)
    {
        switch ($params['type']) {
            case OrderEnum::TYPE_SERVER:
                $order = ServerOrder::find($params['id']);
                break;
            default:
                self::setError('订单类型错误');
                return false;
        }
        if (empty($order)) {
            self::setError('订单不存在');
            return false;
        }
        if ($order->status != 0) {
            self::setError('订单状态错误');
            return false;
        }
        if ($order->pay_status != 0) {
            self::setError('订单已支付');
            return false;
        }

        $params = [
            'type' => $params['pay_type'],
            'out_trade_no' => $order['sn'],
            'title' => '享悠车坊订单',
            'amount' => $order['amount'],
            'method' => $params['method'],
            'openid' => $params['openid'],
            'notifyurl' => request()->root(true) . '/addons/epay/index/notifyx/paytype/' . $params['pay_type'] . '/ordertype/' . $params['type'],
        ];
        return Service::submitOrder($params);
    }

    /**
     * 回调
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $orderType
     * @param $outTradeNo
     * @param $transaction_id
     * @param $payAmount
     * @return bool
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function notify($orderType, $outTradeNo, $transaction_id, $payAmount)
    {
        switch ($orderType) {
            case OrderEnum::TYPE_SERVER:
                $order = ServerOrder::where('sn', $outTradeNo)->find();
                return self::serverOrderNotify($order, $transaction_id, $payAmount);
                break;
            case OrderEnum::TYPE_DESIGNATED_DRIVER:
                $order = DesignatedDriverOrder::where('sn', $outTradeNo)->find();
                return self::designatedDriverOrderNotify($order, $transaction_id, $payAmount);
                break;
            default:
                self::setError('订单类型错误');
                return false;
        }
    }

    /**
     * 服务订单支付成功通知
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $order
     * @param $transaction_id
     * @param $payAmount
     * @return bool
     */
    private static function serverOrderNotify($order, $transaction_id, $payAmount)
    {
        if (!self::orderCheck($order, $payAmount)) {
            return false;
        }

        try {
            $order->pay_status = 1;
            $order->pay_time = time();
            $order->payamount = $payAmount;
            $order->orderstate = 3; // 待服务
            $order->transaction_id = $transaction_id;
            $order->save();
            return true;
        } catch (\Exception $e) {
            self::setError($e->getMessage());
            return false;
        }
    }

    /**
     * 代驾订单支付成功通知
     *
     * @user: YΩ
     * @date: 2026/4/27
     * @param $order
     * @param $transaction_id
     * @param $payAmount
     * @return bool
     */
    private static function designatedDriverOrderNotify($order, $transaction_id, $payAmount)
    {
        if (!self::orderCheck($order, $payAmount)) {
            return false;
        }

        try {
            // 将订单加入抢单池
            DesignatedDriverOrderLogic::addToGrabPool($order->id);

            if (empty($order['driver_id'])) {
                $order->orderstate = 3; // 待接单
            } else {
                $order->orderstate = 4; // 待服务
            }
            $order->pay_status = 1;
            $order->pay_time = time();
            $order->payamount = $payAmount;
            $order->transaction_id = $transaction_id;
            $order->save();

            // 订单创建成功后，将订单加入Redis抢单池
            return true;
        } catch (\Exception $e) {
            self::setError($e->getMessage());
            return false;
        }
    }

    /**
     * 订单检查
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $order
     * @param $payAmount
     * @return bool
     */
    private static function orderCheck($order, $payAmount)
    {
        if (empty($order)) {
            self::setError('订单不存在');
            return false;
        } elseif ($order->pay_status != 0) {
            self::setError('订单已支付');
            return false;
        }

        if ($order->amount != $payAmount) {
            self::setError('订单金额不一致');
            return false;
        }
        return true;
    }
}