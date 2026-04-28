<?php

namespace app\api\controller;

use app\common\model\UserMoneyLog as UserMoneyLogModel;
use app\common\controller\Api;
use think\Db;

class UserMoneyLog extends Api
{
    // 无需鉴权的方法
    protected $noNeedRight = ['*'];

    /**
     * 统计接口
     * 统计可提现金额，待结算金额，当日累计收入，当月累计收入，当月订单数
     */
    public function statistics()
    {
        $user_id = $this->auth->id;
        // 可提现金额（已结算且为收入）
        $withdrawable = UserMoneyLogModel::where('user_id', $user_id)
            ->where('status', 1)
            ->where('change_type', 0)
            ->sum('money');

        // 待结算金额（待结算且为收入）
        $pending = UserMoneyLogModel::where('user_id', $user_id)
            ->where('status', 0)
            ->where('change_type', 0)
            ->sum('money');

        // 当日累计收入
        $today_start = strtotime(date('Y-m-d'));
        $today_income = UserMoneyLogModel::where('user_id', $user_id)
            ->where('change_type', 0)
            ->where('createtime', '>=', $today_start)
            ->sum('money');

        // 当月累计收入
        $month_start = strtotime(date('Y-m-01'));
        $month_income = UserMoneyLogModel::where('user_id', $user_id)
            ->where('change_type', 0)
            ->where('createtime', '>=', $month_start)
            ->sum('money');

        // 当月订单数
        $month_order_count = UserMoneyLogModel::where('user_id', $user_id)
            ->where('createtime', '>=', $month_start)
            ->count();

        $this->success('获取成功', [
            'withdrawable' => $withdrawable,
            'pending' => $pending,
            'today_income' => $today_income,
            'month_income' => $month_income,
            'month_order_count' => $month_order_count
        ]);
    }

    /**
     * 收入列表接口
     */
    public function incomeList()
    {
        $user_id = $this->auth->id;
        $limit = $this->request->get('limit', 10);
        $status = $this->request->get('status', '');
        $type = $this->request->get('type', '');
        $change_type = $this->request->get('change_type', '');
        // 时间范围查询
        $start_time = $this->request->get('start_time', '');
        $end_time = $this->request->get('end_time', '');
        if ($start_time !== '' && $end_time !== '') {
            $where['createtime'] = ['>=', $start_time];
            $where['createtime'] = ['<=', $start_time];
        }

        $where = ['user_id' => $user_id];
        if ($status !== '') {
            $where['status'] = $status;
        }
        if ($type !== '') {
            $where['type'] = $type;
        }
        if ($change_type !== '') {
            $where['change_type'] = $change_type;
        }

        $list = UserMoneyLogModel::where($where)
            ->order('createtime', 'desc')
            ->paginate($limit);

        $this->success('获取成功', $list);
    }
}
