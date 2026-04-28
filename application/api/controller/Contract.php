<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\Contract as ContractModel;

/**
 * 合同（商家端）
 */
class Contract extends Api
{
    protected $noNeedRight = ['*'];

    /**
     * 查看我的合同
     * GET
     */
    public function myContract()
    {
        $contract = ContractModel::where('user_id', $this->auth->id)
            ->order('id', 'desc')
            ->find();

        if (empty($contract)) {
            $this->error('暂无合同记录');
        }

        $result         = $contract->toArray();
        $result['data'] = json_decode($contract['data'], true);

        $this->success('ok', $result);
    }
}
