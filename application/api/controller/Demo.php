<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\RentCarOrder;
use app\common\model\ServerOrder;

/**
 * 示例接口
 */
class Demo extends Api
{

    //如果$noNeedLogin为空表示所有接口都需要登录才能请求
    //如果$noNeedRight为空表示所有接口都需要验证权限才能请求
    //如果接口已经设置无需登录,那也就无需鉴权了
    //
    // 无需登录的接口,*表示全部
    protected $noNeedLogin = ['test', 'test1', 'mockPay'];
    // 无需鉴权的接口,*表示全部
    protected $noNeedRight = ['test2', 'mockPay'];

    /**
     * 测试方法
     *
     * @ApiTitle    (测试名称)
     * @ApiSummary  (测试描述信息)
     * @ApiMethod   (POST)
     * @ApiRoute    (/api/demo/test/id/{id}/name/{name})
     * @ApiHeaders  (name=token, type=string, required=true, description="请求的Token")
     * @ApiParams   (name="id", type="integer", required=true, description="会员ID")
     * @ApiParams   (name="name", type="string", required=true, description="用户名")
     * @ApiParams   (name="data", type="object", sample="{'user_id':'int','user_name':'string','profile':{'email':'string','age':'integer'}}", description="扩展数据")
     * @ApiReturnParams   (name="code", type="integer", required=true, sample="0")
     * @ApiReturnParams   (name="msg", type="string", required=true, sample="返回成功")
     * @ApiReturnParams   (name="data", type="object", sample="{'user_id':'int','user_name':'string','profile':{'email':'string','age':'integer'}}", description="扩展数据返回")
     * @ApiReturn   ({
         'code':'1',
         'msg':'返回成功'
        })
     */
    public function test()
    {
        $this->success('返回成功', $this->request->param());
    }

    /**
     * 无需登录的接口
     *
     */
    public function test1()
    {
        $this->success('返回成功', ['action' => 'test1']);
    }

    /**
     * 需要登录的接口
     *
     */
    public function test2()
    {
        $this->success('返回成功', ['action' => 'test2']);
    }

    /**
     * 需要登录且需要验证有相应组的权限
     *
     */
    public function test3()
    {
        $this->success('返回成功', ['action' => 'test3']);
    }

    /**
     * 模拟支付回调（仅供测试使用，生产环境请关闭）
     *
     * 直接将指定订单标记为已支付，无需真实付款。
     *
     * type 取值：
     *   1 = 服务订单（server_order）  支付后 orderstate 变为 3（待服务）
     *   3 = 租赁订单（rent_car_order）支付后 orderstate 保持 0（待接单，等商家接单）
     *
     * POST /api/demo/mockPay
     * 参数：type（订单类型）、sn（订单编号）
     */
    public function mockPay()
    {
        $type = (int)$this->request->post('type');
        $sn   = trim($this->request->post('sn', ''));

        if (!$type || !$sn) {
            $this->error('缺少参数：type 和 sn 必填');
        }

        $now           = time();
        $transactionId = 'MOCK_' . $now . '_' . mt_rand(1000, 9999);

        switch ($type) {
            case 1: // 服务订单
                $order = ServerOrder::where('sn', $sn)->find();
                if (empty($order)) {
                    $this->error('服务订单不存在，sn=' . $sn);
                }
                if ($order->pay_status != 0) {
                    $this->error('该订单已支付，无需重复操作');
                }
                $order->pay_status    = 1;
                $order->payamount     = $order->amount;
                $order->pay_time      = $now;
                $order->transactionid = $transactionId;
                $order->orderstate    = 3; // 待服务（与真实支付回调行为一致）
                $order->update_time   = $now;
                $order->save();
                break;

            case 3: // 租赁订单
                $order = RentCarOrder::where('sn', $sn)->find();
                if (empty($order)) {
                    $this->error('租赁订单不存在，sn=' . $sn);
                }
                if ($order->pay_status != 0) {
                    $this->error('该订单已支付，无需重复操作');
                }
                $order->pay_status    = 1;
                $order->payamount     = $order->amount;
                $order->pay_time      = $now;
                $order->transactionid = $transactionId;
                // 租赁订单支付后保持 orderstate=0，等商家接单后变 3
                $order->update_time   = $now;
                $order->save();
                break;

            default:
                $this->error('不支持的订单类型，type 只能是 1（服务订单）或 3（租赁订单）');
        }

        $this->success('模拟支付成功', [
            'sn'             => $sn,
            'transaction_id' => $transactionId,
            'pay_time'       => date('Y-m-d H:i:s', $now),
        ]);
    }

}
