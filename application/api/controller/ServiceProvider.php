<?php

namespace app\api\controller;

use app\api\validate\ServiceProvider as ServiceProviderValidate;
use app\common\controller\Api;
use app\common\logic\SnLogic;
use app\common\model\Admin as AdminModel;
use app\common\model\Contract;
use app\common\model\RentCarOrder;
use app\common\model\ServerCate;
use app\common\model\ServerOrder;
use app\common\model\ServiceProvider as ServiceProviderModel;
use app\common\model\User;
use fast\Random;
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
            $this->success('ok', [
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

        if (empty($provider) || $provider['status'] != 1) {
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

        $this->createProviderAdminAccount($provider, $user_id);

        $this->success('合同签约成功');
    }

    /**
     * 签约成功后自动为服务商创建后台管理员账号（镜像 auth/Admin::add() 中 group=6 的逻辑）
     */
    private function createProviderAdminAccount($provider, $userId)
    {
        // 幂等：已存在则跳过
        if (AdminModel::where('user_id', $userId)->count()) {
            return;
        }

        $user = User::find($userId);
        if (empty($user) || empty($user['mobile'])) {
            return;
        }

        $mobile   = $user['mobile'];
        $salt     = Random::alnum();
        $password = md5(md5($mobile) . $salt);
        $now      = time();

        Db::startTrans();
        try {
            $adminId = Db::name('admin')->insertGetId([
                'user_id'             => $userId,
                'service_provider_id' => $provider['id'],
                'username'            => $mobile,
                'nickname'            => $provider['name'],
                'password'            => $password,
                'salt'                => $salt,
                'avatar'              => '/assets/img/avatar.png',
                'mobile'              => $mobile,
                'status'              => 'normal',
                'createtime'          => $now,
                'updatetime'          => $now,
            ]);

            Db::name('auth_group_access')->insert([
                'uid'      => $adminId,
                'group_id' => 6,
            ]);

            Db::commit();
        } catch (\Exception $e) {
            Db::rollback();
        }
    }

    // ─────────────────────────────────────────────
    // 以下为商家端新增接口
    // ─────────────────────────────────────────────

    /**
     * 获取当前登录用户的服务商记录（已签约）
     */
    protected function getProvider()
    {
        $provider = ServiceProviderModel::where('user_id', $this->auth->id)->find();
        if (empty($provider)) {
            $this->error('您还未提交入驻申请');
        }
        switch ($provider['status']) {
            case 0:
                $this->error('入驻申请正在审核中，请耐心等待');
                break;
            case 1:
                $this->error('审核已通过，请完成合同签约后再使用');
                break;
            case 3:
                $this->error('入驻申请已被拒绝：' . ($provider['reason_rejection'] ?: '请联系客服'));
                break;
        }
        if ($provider['status'] != 2) {
            $this->error('商家账户异常，请联系客服');
        }
        return $provider;
    }

    /**
     * 商家首页聚合数据
     * GET /api/ServiceProvider/home
     */
    public function home()
    {
        $provider   = $this->getProvider();
        $providerId = $provider['id'];

        $todayStart = mktime(0, 0, 0, date('m'), date('d'), date('Y'));
        $todayEnd   = $todayStart + 86400;

        // 今日收入（服务 + 租赁）
        $serverIncome = ServerOrder::where('service_provider_id', $providerId)
            ->where('pay_status', 1)
            ->where('pay_time', '>=', $todayStart)
            ->where('pay_time', '<', $todayEnd)
            ->sum('payamount');

        $rentIncome = RentCarOrder::where('service_provider_id', $providerId)
            ->where('pay_status', 1)
            ->where('pay_time', '>=', $todayStart)
            ->where('pay_time', '<', $todayEnd)
            ->sum('payamount');

        // 今日订单量
        $serverCount = ServerOrder::where('service_provider_id', $providerId)
            ->where('create_time', '>=', $todayStart)->where('create_time', '<', $todayEnd)->count();
        $rentCount   = RentCarOrder::where('service_provider_id', $providerId)
            ->where('create_time', '>=', $todayStart)->where('create_time', '<', $todayEnd)->count();

        // 待处理数（已支付待接单）
        $pendingServer = ServerOrder::where('service_provider_id', $providerId)->where('orderstate', 3)->where('pay_status', 1)->count();
        $pendingRent   = RentCarOrder::where('service_provider_id', $providerId)->where('orderstate', 0)->where('pay_status', 1)->count();

        // 累计服务次数
        $totalServiceCount = ServerOrder::where('service_provider_id', $providerId)->count()
            + RentCarOrder::where('service_provider_id', $providerId)->count();

        // 实时待接单：服务订单
        $serverOrders = collection(ServerOrder::where('service_provider_id', $providerId)
            ->where('orderstate', 3)
            ->where('pay_status', 1)
            ->with(['server' => function ($q) { $q->field('id,name,image,price'); }])
            ->field('id,sn,server_id,application_time,amount,orderstate,create_time')
            ->order('id', 'desc')->limit(10)->select())->toArray();
        array_walk($serverOrders, function (&$item) { $item['order_type'] = 'service'; });

        // 实时待接单：租赁订单
        $rentOrders = collection(RentCarOrder::where('service_provider_id', $providerId)
            ->where('orderstate', 0)
            ->with(['car' => function ($q) { $q->field('id,name,car_num,image,type,car_type'); }])
            ->field('id,sn,car_id,take_time,amount,orderstate,type,create_time')
            ->order('id', 'desc')->limit(10)->select())->toArray();
        array_walk($rentOrders, function (&$item) { $item['order_type'] = 'rent'; });

        $this->success('ok', [
            'provider'      => [
                'id'                  => $provider['id'],
                'name'                => $provider['name'],
                'image'               => $provider['image'],
                'business_hours'      => $provider['business_hours'],
                'address'             => $provider['address'],
                'accept_order_switch' => $provider['accept_order_switch'] ?? 1,
                'total_service_count' => $totalServiceCount,
            ],
            'stats'         => [
                'today_income'  => round($serverIncome + $rentIncome, 2),
                'order_count'   => $serverCount + $rentCount,
                'pending_count' => $pendingServer + $pendingRent,
            ],
            'server_orders' => $serverOrders,
            'rent_orders'   => $rentOrders,
        ]);
    }

    /**
     * 切换接单开关（首页右上角）
     * POST /api/ServiceProvider/toggleAcceptOrder  switch=0|1
     */
    public function toggleAcceptOrder()
    {
        $provider = $this->getProvider();
        $switch   = $this->request->post('switch', 1) ? 1 : 0;

        $provider->accept_order_switch = $switch;
        $provider->update_time         = time();
        $provider->save();

        $this->success($switch ? '已开启接单' : '已关闭接单');
    }

    /**
     * 我的（商家端个人中心数据）
     * GET /api/ServiceProvider/myInfo
     */
    public function myInfo()
    {
        $provider   = $this->getProvider();
        $providerId = $provider['id'];

        $todayStart = mktime(0, 0, 0, date('m'), date('d'), date('Y'));
        $weekStart  = $todayStart - (date('N') - 1) * 86400;
        $monthStart = mktime(0, 0, 0, date('m'), 1, date('Y'));
        $now        = time();

        $income = function ($start, $end) use ($providerId) {
            $s = ServerOrder::where('service_provider_id', $providerId)
                ->where('pay_status', 1)->where('pay_time', '>=', $start)->where('pay_time', '<', $end)->sum('payamount');
            $r = RentCarOrder::where('service_provider_id', $providerId)
                ->where('pay_status', 1)->where('pay_time', '>=', $start)->where('pay_time', '<', $end)->sum('payamount');
            return round($s + $r, 2);
        };

        $cate     = ServerCate::find($provider['cate_id']);
        $user     = $this->auth->getUser();

        $this->success('ok', [
            'nickname'      => $user->nickname,
            'avatar'        => $user->avatar,
            'provider_id'   => str_pad($provider['id'], 8, '0', STR_PAD_LEFT),
            'provider_name' => $provider['name'],
            'cate_name'     => $cate ? $cate['name'] : '',
            'today_income'  => $income($todayStart, $todayStart + 86400),
            'week_income'   => $income($weekStart, $todayStart + 86400),
            'month_income'  => $income($monthStart, $now),
        ]);
    }

    /**
     * 认证信息详情
     * GET /api/ServiceProvider/myDetail
     */
    public function myDetail()
    {
        $provider = ServiceProviderModel::where('user_id', $this->auth->id)->find();
        if (empty($provider)) {
            $this->error('您还未入驻');
        }
        $this->success('ok', $provider);
    }

    /**
     * 获取接单设置
     * GET /api/ServiceProvider/getOrderSetting
     */
    public function getOrderSetting()
    {
        $provider = $this->getProvider();
        $this->success('ok', [
            'accept_order_switch' => $provider['accept_order_switch'] ?? 1,
            'accept_order_start'  => $provider['accept_order_start'] ?? '00:00',
            'accept_order_end'    => $provider['accept_order_end'] ?? '23:59',
        ]);
    }

    /**
     * 保存接单设置
     * POST /api/ServiceProvider/saveOrderSetting  switch=0|1 start_time= end_time=
     */
    public function saveOrderSetting()
    {
        $provider = $this->getProvider();
        $param    = $this->request->only(['switch', 'start_time', 'end_time']);

        $validate = $this->validate($param, [
            'switch' => 'require|in:0,1',
        ], [
            'switch.require' => '接单开关不能为空',
            'switch.in'      => '接单开关值错误',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }

        $data = [
            'accept_order_switch' => $param['switch'],
            'update_time'         => time(),
        ];
        if (isset($param['start_time']) && $param['start_time'] !== '') {
            $data['accept_order_start'] = $param['start_time'];
        }
        if (isset($param['end_time']) && $param['end_time'] !== '') {
            $data['accept_order_end'] = $param['end_time'];
        }

        $provider->save($data);
        $this->success('设置已保存');
    }

    /**
     * 修改商家资料（审核拒绝后重新提交）
     * PUT /api/ServiceProvider/editInfo
     */
    public function editInfo()
    {
        $userId   = $this->auth->id;
        $provider = ServiceProviderModel::where('user_id', $userId)->find();
        if (empty($provider)) {
            $this->error('您还未入驻');
        }
        // 仅待审核(0)或已拒绝(3)状态可修改
        if (!in_array($provider['status'], [0, 3])) {
            $this->error('当前状态不允许修改资料');
        }

        $data = $this->request->only([
            'image', 'name', 'cate_id', 'address', 'mobile', 'business_hours', 'desc',
            'unified_credit_code', 'legal_representative', 'document_type', 'id_number',
            'business_license_image', 'industry_license',
        ]);
        $data['status']           = 0;
        $data['reason_rejection'] = '';
        $data['update_time']      = time();

        $provider->save($data);
        $this->success('资料已提交，请等待审核');
    }

    // ─────────────────────────────────────────────
    // 以下为原有接口（保持不变）
    // ─────────────────────────────────────────────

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