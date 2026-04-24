<?php

namespace app\api\controller;

use app\api\validate\ServiceProvider as ServiceProviderValidate;
use app\common\controller\Api;
use app\common\logic\SnLogic;
use app\common\model\Contract;
use app\common\model\ServiceProvider as ServiceProviderModel;
use think\Db;

/**
 * 车服务商API
 */
class ServiceProvider extends Api
{
    // 无需鉴权的方法
    protected $noNeedRight = ['*'];

    /**
     * 提交入驻申请
     */
    public function apply()
    {
        $data = $this->request->post();
        $data['user_id'] = $this->auth->id;
        // 参数校验
        $validate = new ServiceProviderValidate();
        if (!$validate->scene('apply')->check($data)) {
            $this->error($validate->getError());
        }

        // 检查用户是否已经提交过申请
        $existing = ServiceProviderModel::where('user_id', $data['user_id'])->find();
        if ($existing) {
            $this->error('您已经提交过入驻申请，请等待审核');
        }
        // 设置默认状态为待审核
        $data['status'] = 0;
        $provider = ServiceProviderModel::create($data);
        if ($provider) {
            $this->success('入驻申请提交成功，请等待审核');
        } else {
            $this->error('入驻申请提交失败');
        }
    }

    /**
     * 查看审核状态
     */
    public function status()
    {
        $user_id = $this->auth->id;
        $provider = ServiceProviderModel::where('user_id', $user_id)->find();
        if ($provider) {
            $this->success('获取审核状态成功', [
                'status' => $provider->status,
                'status_text' => $provider->status_text,
                'reason_rejection' => $provider->reason_rejection
            ]);
        } else {
            $this->error('您还未提交入驻申请');
        }
    }

    /**
     * 获取合同签约数据
     *
     * @user: YΩ
     * @date: 2026/4/23
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function getContractData()
    {
        $user_id = $this->auth->id;
        $provider = ServiceProviderModel::where('user_id', $user_id)->find();
        if (empty($provider) || $provider['status'] != 1) {
            $this->error('暂无需要签约的合同');
        }
        $cate = \app\common\model\ServerCate::find($provider['cate_id']);
        $sn = SnLogic::generateContractNo('QY');
        $settlementContractYear = config('site.settlement_contract_year');

        $this->success('ok', [
            'type' => 1,
            'contract_type_text' => '商家平台入驻合同',
            'contract_no' => $sn,
            'party' => '享悠车坊租车公司',
            'partyB' => $provider['name'],
            'mobile' => $provider['mobile'],
            'cate_id' => $provider['cate_id'],
            'cate_name' => $cate['name'],
            'address' => $provider['address'],
            'deadline_start' => date('Y-m-d'),
            'deadline_end' => date('Y-m-d', strtotime("+$settlementContractYear year")),
            'deadline' => $settlementContractYear
        ]);
    }

    /**
     * 合同签约
     *
     * @user: YΩ
     * @date: 2026/4/24
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function contractAgency()
    {
        $param = $this->request->only([
            'type', 'contract_type_text', 'contract_no', 'partyB', 'mobile', 'cate_id', 'cate_name', 'address', 'deadline_start',
            'deadline_end', 'deadline', 'signature_image'
        ]);
        $validate = $this->validate($param, [
            'type' => 'require|in:1',
            'contract_type_text' => 'require',
            'contract_no' => 'require',
            'partyB' => 'require',
            'mobile' => 'require',
            'cate_id' => 'require',
            'cate_name' => 'require',
            'address' => 'require',
            'deadline_start' => 'require',
            'deadline_end' => 'require',
            'deadline' => 'require',
            'signature_image' => 'require'
        ], [
            'type' => '合同类型错误',
            'contract_type_text' => '合同类型错误',
            'contract_no' => '合同编号错误',
            'partyB' => '服务商名称错误',
            'mobile' => '服务商手机号错误',
            'cate_id' => '服务商类别错误',
            'cate_name' => '服务商类别错误',
            'address' => '服务商地址错误',
            'deadline_start' => '合同起始日期错误',
            'deadline_end' => '合同截止日期错误',
            'deadline' => '合同期限错误',
            'signature_image' => '签名数据错误'
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }
        $user_id = $this->auth->id;
        $provider = ServiceProviderModel::where('user_id', $user_id)->find();
        if (empty($provider) || $provider['status'] !== 1) {
            $this->error('暂无需要签约的合同');
        }

        $data = [
            'user_id' => $user_id,
            'sn' => $param['contract_no'],
            'type' => $param['type'],
            'data' => json_encode([
                'contract_type_text' => $param['contract_type_text'],
                'partyB' => $param['partyB'],
                'mobile' => $param['mobile'],
                'cate_id' => $param['cate_id'],
                'cate_name' => $param['cate_name'],
                'address' => $param['address'],
                'deadline_start' => $param['deadline_start'],
                'deadline_end' => $param['deadline_end'],
                'deadline' => $param['deadline'],
            ]),
            'signature_image' => $param['signature_image'],
        ];

        Db::startTrans();
        try {
            Contract::create($data);

            $provider->status = 2;
            $provider->save();
            Db::commit();

        } catch (\Exception $e) {
            Db::rollback();
            $this->error('合同签约失败');
        }
        $this->success('合同签约成功');
    }

    /**
     * 获取服务提供商详情
     */
    public function read($id)
    {
        $provider = ServiceProviderModel::find($id);
        if ($provider) {
            $this->success('获取成功', $provider);
        } else {
            $this->error('服务提供商不存在');
        }
    }

    /**
     * 更新服务提供商信息
     */
    public function update($id)
    {
        $data = $this->request->put();
        $provider = ServiceProviderModel::find($id);
        if ($provider) {
            // 只有待审核状态可以修改
            if ($provider->status == 0) {
                $provider->save($data);
                $this->success('更新成功', $provider);
            } else {
                $this->error('当前状态不允许修改');
            }
        } else {
            $this->error('服务提供商不存在');
        }
    }
}