<?php

namespace app\api\controller;

use addons\epay\library\Service;
use app\api\logic\PaymentLogic;
use app\common\controller\Api;
use app\common\enum\OrderEnum;
use think\Exception;

class Payment extends Api
{
    /**
     * 获取支付信息
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @return void
     */
    public function pay()
    {
        $param = $this->request->only(['id', 'type', 'method', 'pay_type']);
        $validate = $this->validate($param, [
            'id' => 'require|integer',
            'type' => 'require|in:' . implode(',', OrderEnum::getTypeText()),
            'pay_type' => 'require|in:wxpay,alipay',
            'method' => 'require|in:web,app,miniapp',
        ], [
            'id' => '请输入ID',
            'type' => '请选择订单类型',
            'pay_type' => '请选择支付类型',
            'method' => '请选择支付方式',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }
        $openId = $this->auth->open_id;
        if (empty($openId)) {
            $this->error('请绑定微信信息后重试');
        }
        $param['openid'] = $openId;
        $data = PaymentLogic::pay($param);
        if ($data === false) {
            $this->error(PaymentLogic::getError());
        }
        $this->success($data);
    }

    /**
     * 支付回调
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @return \Psr\Http\Message\ResponseInterface|string|\Symfony\Component\HttpFoundation\Response|\think\response\Json
     * @throws \Yansongda\Artful\Exception\ContainerException
     * @throws \Yansongda\Artful\Exception\InvalidParamsException
     * @throws \Yansongda\Pay\Exception\ContainerException
     * @throws \Yansongda\Pay\Exception\InvalidParamsException
     * @throws \Yansongda\Pay\Exceptions\InvalidArgumentException
     * @throws \Yansongda\Pay\Exceptions\InvalidConfigException
     * @throws \Yansongda\Pay\Exceptions\InvalidSignException
     */
    public function notify()
    {
        $payType = $this->request->param('paytype');
        $pay = Service::checkNotify($payType);
        if (!$pay) {
            return json(['code' => 'FAIL', 'message' => '失败'], 500, ['Content-Type' => 'application/json']);
        }
        $orderType = $this->request->param('ordertype');
        // 获取回调数据，V3和V2的回调接收不同
        $data = Service::isVersionV3() ? $pay->callback() : $pay->verify();

        try {
            //微信支付V3返回和V2不同
            if (Service::isVersionV3() && $payType === 'wechat') {
                $data = $data['resource']['ciphertext'];
                $data['total_fee'] = $data['amount']['total'];
            }

            //获取支付金额、订单号
            $payAmount = $payType == 'alipay' ? $data['total_amount'] : $data['total_fee'] / 100;
            $outTradeNo = $data['out_trade_no'];
            $transaction_id = $payType == 'alipay' ? $data['trade_no'] : $data['transaction_id'];

            $result = PaymentLogic::notify($orderType, $outTradeNo, $transaction_id, $payAmount);
            if ($result === false) {
                throw new Exception(PaymentLogic::getError());
            }

            \think\Log::record("回调成功，订单号：{$outTradeNo}，金额：{$payAmount}");

            //你可以在此编写订单逻辑
        } catch (Exception $e) {
            \think\Log::record("回调逻辑处理错误:" . $e->getMessage(), "error");
        }

        //下面这句必须要执行,且在此之前不能有任何输出
        if (Service::isVersionV3()) {
            return $pay->success()->getBody()->getContents();
        } else {
            return $pay->success()->send();
        }
    }
}