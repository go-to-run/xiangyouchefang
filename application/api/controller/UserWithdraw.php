<?php

namespace app\api\controller;

use app\api\validate\UserWithdraw as UserWithdrawValidate;
use app\common\controller\Api;
use app\common\model\User;
use app\common\model\UserWithdraw as UserWithdrawModel;
use think\Db;

/**
 * 用户提现API
 */
class UserWithdraw extends Api
{
    // 无需鉴权的方法
    protected $noNeedRight = ['*'];

    /**
     * 申请提现
     */
    public function apply()
    {
        $data = $this->request->post();
        $data['user_id'] = $this->auth->id;
        // 参数校验
        $validate = new UserWithdrawValidate();
        if (!$validate->scene('apply')->check($data)) {
            $this->error($validate->getError());
        }

        // 检查用户余额
        $user = User::find($data['user_id']);
        if (!$user) {
            $this->error('用户不存在');
        }

        if ($user->money < $data['money']) {
            $this->error('余额不足');
        }

        // 计算手续费和实际到账金额（假设手续费率为1%）
        $fee_rate = 0.01;
        $fee = bcmul($data['money'], $fee_rate, 2);
        $actual_money = bcsub($data['money'], $fee, 2);

        Db::startTrans();
        try {
            // 创建提现记录
            $withdrawData = [
                'user_id' => $data['user_id'],
                'money' => $data['money'],
                'fee' => 0,
                'actual_money' => $actual_money,
                'withdraw_type' => $data['withdraw_type'] ?? 0,
                'account_name' => $data['account_name'] ?? null,
                'account_no' => $data['account_no'] ?? null,
                'status' => 0,
            ];

            $withdraw = UserWithdrawModel::create($withdrawData);

            // 扣除用户余额
            User::money(-$data['money'], $data['user_id'], '提现申请');

            Db::commit();
            $this->success('提现申请成功', $withdraw);
        } catch (\Exception $e) {
            Db::rollback();
            $this->error('提现申请失败：' . $e->getMessage());
        }
    }

    /**
     * 提现列表
     */
    public function index()
    {
        $limit = $this->request->get('limit', 10);
        $user_id = $this->auth->id;
        $where = ['user_id' => $user_id];
        $list = UserWithdrawModel::where($where)
            ->order('createtime', 'desc')
            ->paginate($limit);

        $this->success('获取成功', $list);
    }

    /**
     * 提现详情
     */
    public function read($id)
    {
        $withdraw = UserWithdrawModel::find($id);
        if ($withdraw) {
            $this->success('获取成功', $withdraw);
        } else {
            $this->error('提现记录不存在');
        }
    }

    /**
     * 取消提现（仅待审核状态可取消）
     */
    public function cancel($id)
    {
        $withdraw = UserWithdrawModel::find($id);
        if (!$withdraw) {
            $this->error('提现记录不存在');
        }

        if ($withdraw->status != 0) {
            $this->error('当前状态不可取消');
        }

        Db::startTrans();
        try {
            // 更新提现状态
            $withdraw->save(['status' => 3, 'reject_reason' => '用户取消']);

            // 退回用户余额
            User::money($withdraw->money, $withdraw->user_id, '提现取消退回');

            Db::commit();
            $this->success('取消成功');
        } catch (\Exception $e) {
            Db::rollback();
            $this->error('取消失败：' . $e->getMessage());
        }
    }
}
