<?php

namespace app\api\controller;

use app\api\validate\CarHosting as CarHostingValidate;
use app\common\controller\Api;
use app\common\model\CarHosting as CarHostingModel;
use app\common\model\RentCarOrder as RentCarOrderModel;
use app\common\model\ServiceProvider as ServiceProviderModel;

/**
 * 汽车托管
 */
class CarHosting extends Api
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

    // ========== 用户/车主端 ==========

    /**
     * 获取托管列表（用户端）
     * GET ?status=&limit=10
     */
    public function index()
    {
        $limit   = $this->request->get('limit', 10);
        $status  = $this->request->get('status', '');
        $user_id = $this->auth->id;

        $where = ['user_id' => $user_id];
        if ($status !== '') {
            $where['status'] = $status;
        }

        $list = CarHostingModel::where($where)
            ->with(['car'])
            ->field('id,car_id,status')
            ->order('create_time', 'desc')
            ->paginate($limit);

        $this->success('获取成功', $list);
    }

    /**
     * 添加托管（用户端）
     * POST
     */
    public function add()
    {
        $data            = $this->request->post();
        $data['user_id'] = $this->auth->id;

        $validate = new CarHostingValidate();
        if (!$validate->scene('add')->check($data)) {
            $this->error($validate->getError());
        }

        if (CarHostingModel::where(['car_id' => $data['car_id']])->count()) {
            $this->error('车辆已托管');
        }

        $data['status'] = 0;
        $hosting = CarHostingModel::create($data);
        if ($hosting) {
            $this->success('添加成功');
        } else {
            $this->error('添加失败');
        }
    }

    /**
     * 获取托管详情（用户端）
     * GET ?id=
     */
    public function read($id)
    {
        $hosting = CarHostingModel::with(['car'])->find($id);
        if ($hosting) {
            $this->success('获取成功', $hosting);
        }
        $this->error('托管信息不存在');
    }

    // ========== 商家端 ==========

    /**
     * 托管统计数据（商家端，我的-汽车托管顶部）
     * GET
     */
    public function stats()
    {
        $provider = $this->getProvider();

        $hostingCount = CarHostingModel::where('service_provider_id', $provider['id'])
            ->where('status', 1)
            ->count();

        $rentingCount = RentCarOrderModel::where('service_provider_id', $provider['id'])
            ->where('orderstate', 4)
            ->count();

        $this->success('ok', [
            'hosting_count' => $hostingCount,
            'renting_count' => $rentingCount,
        ]);
    }

    /**
     * 商家待接收托管列表（全部/待托管/验收中）
     * GET ?tab=all|pending|inspecting&limit=10
     */
    public function pendingList()
    {
        $provider = $this->getProvider();
        $tab      = $this->request->get('tab', 'all');
        $limit    = $this->request->get('limit', 10);

        $query = CarHostingModel::where('status', 0)
            ->with([
                'car'  => function ($q) { $q->field('id,name,car_num,image,type,seating_capacity,car_type'); },
                'user' => function ($q) { $q->field('id,nickname,mobile'); },
            ])
            ->order('id', 'desc');

        if ($tab === 'pending') {
            $query->whereNull('service_provider_id');
        } elseif ($tab === 'inspecting') {
            $query->where('service_provider_id', $provider['id'])->where('audit', 0);
        } else {
            $providerId = $provider['id'];
            $query->where(function ($q) use ($providerId) {
                $q->whereNull('service_provider_id')
                    ->whereOr(function ($q2) use ($providerId) {
                        $q2->where('service_provider_id', $providerId)->where('audit', 0);
                    });
            });
        }

        $this->success('ok', $query->paginate($limit));
    }

    /**
     * 托管详情（商家端，立即验车页面）
     * GET ?id=
     */
    public function detail()
    {
        $id = $this->request->get('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $hosting = CarHostingModel::where('id', $id)
            ->with([
                'car'  => function ($q) {
                    $q->field('id,name,car_num,image,type,seating_capacity,car_type,vl_validity_period,insurance_validity_period');
                },
                'user' => function ($q) { $q->field('id,nickname,mobile'); },
            ])
            ->find();

        if (empty($hosting)) {
            $this->error('托管记录不存在');
        }
        $this->success('ok', $hosting);
    }

    /**
     * 立即验车（商家接管，开始验车）
     * POST id=
     */
    public function startInspect()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $hosting = CarHostingModel::where('id', $id)
            ->whereNull('service_provider_id')
            ->where('status', 0)
            ->find();

        if (empty($hosting)) {
            $this->error('托管记录不存在或已被其他商家接管');
        }

        $now                               = time();
        $hosting->service_provider_id      = $provider['id'];
        $hosting->service_provider_user_id = $this->auth->id;
        $hosting->inspect_time             = $now;
        $hosting->update_time              = $now;
        $hosting->save();

        $this->success('已开始验车，请完成验车项目');
    }

    /**
     * 确认验车（提交验车项目 → 托管成功）
     * POST id= items=[...]
     */
    public function confirmInspect()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        $items    = $this->request->post('items');

        if (empty($id)) {
            $this->error('参数异常');
        }

        if (is_string($items)) {
            $items = json_decode($items, true);
        }
        if (empty($items) || !is_array($items)) {
            $this->error('验车项目不能为空');
        }

        $hosting = CarHostingModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('status', 0)
            ->where('audit', 0)
            ->find();

        if (empty($hosting)) {
            $this->error('托管记录不存在或状态异常');
        }

        $now                   = time();
        $hosting->inspection_items = $items;
        $hosting->audit        = 1;
        $hosting->status       = 1;
        $hosting->update_time  = $now;
        $hosting->save();

        $this->success('验车完成，车辆已托管');
    }

    /**
     * 已托管订单列表（商家端）
     * GET ?limit=10
     */
    public function hostingList()
    {
        $provider = $this->getProvider();
        $limit    = $this->request->get('limit', 10);

        $list = CarHostingModel::where('service_provider_id', $provider['id'])
            ->where('status', 1)
            ->with([
                'car'  => function ($q) { $q->field('id,name,car_num,image,type,seating_capacity,car_type'); },
                'user' => function ($q) { $q->field('id,nickname,mobile'); },
            ])
            ->order('id', 'desc')
            ->paginate($limit);

        $this->success('ok', $list);
    }

    /**
     * 解绑托管
     * POST id=
     */
    public function unbind()
    {
        $provider = $this->getProvider();
        $id       = $this->request->post('id');
        if (empty($id)) {
            $this->error('参数异常');
        }

        $hosting = CarHostingModel::where('id', $id)
            ->where('service_provider_id', $provider['id'])
            ->where('status', 1)
            ->find();

        if (empty($hosting)) {
            $this->error('托管记录不存在');
        }

        $activeOrder = RentCarOrderModel::where('car_id', $hosting['car_id'])
            ->where('orderstate', 'in', '0,3,4')
            ->find();
        if ($activeOrder) {
            $this->error('该车辆存在进行中的租赁订单，无法解绑');
        }

        $hosting->status      = 2;
        $hosting->update_time = time();
        $hosting->save();

        $this->success('解绑成功');
    }

    /**
     * 编辑托管信息
     * PUT id= name= mobile= address= custody_period=
     */
    public function edit()
    {
        $provider = $this->getProvider();
        $param    = $this->request->only(['id', 'name', 'mobile', 'address', 'custody_period']);

        if (empty($param['id'])) {
            $this->error('参数异常');
        }

        $hosting = CarHostingModel::where('id', $param['id'])
            ->where('service_provider_id', $provider['id'])
            ->find();

        if (empty($hosting)) {
            $this->error('托管记录不存在');
        }

        $data = ['update_time' => time()];
        foreach (['name', 'mobile', 'address', 'custody_period'] as $field) {
            if (isset($param[$field]) && $param[$field] !== '') {
                $data[$field] = $param[$field];
            }
        }

        $hosting->save($data);
        $this->success('修改成功');
    }

    /**
     * 托管车辆管理详情（商家端，车辆管理页面）
     * GET ?hosting_id=
     */
    public function vehicleManagement()
    {
        $provider  = $this->getProvider();
        $hostingId = $this->request->get('hosting_id');
        if (empty($hostingId)) {
            $this->error('参数异常');
        }

        $hosting = CarHostingModel::where('id', $hostingId)
            ->where('service_provider_id', $provider['id'])
            ->with([
                'car'  => function ($q) {
                    $q->field('id,name,car_num,image,type,seating_capacity,car_type,vl_validity_period,insurance_validity_period,vl_image,insurance_policy_images');
                },
                'user' => function ($q) { $q->field('id,nickname,mobile'); },
            ])
            ->find();

        if (empty($hosting)) {
            $this->error('托管记录不存在');
        }

        $activeOrder = null;
        if (!empty($hosting['car_id'])) {
            $activeOrder = RentCarOrderModel::where('car_id', $hosting['car_id'])
                ->where('orderstate', 4)
                ->with(['user' => function ($q) { $q->field('id,nickname,mobile'); }])
                ->field('id,sn,user_id,take_time,return_time,pickup_time,amount,take_time_text,return_time_text')
                ->find();
        }

        $this->success('ok', [
            'hosting'      => $hosting,
            'active_order' => $activeOrder,
        ]);
    }

    /**
     * 设置保养提醒
     * POST hosting_id= remind_type=0|1 remind_value= last_maintain_time= next_maintain_time=
     */
    public function setMaintainReminder()
    {
        $provider = $this->getProvider();
        $param    = $this->request->only(['hosting_id', 'remind_type', 'remind_value', 'last_maintain_time', 'next_maintain_time']);

        $validate = $this->validate($param, [
            'hosting_id'   => 'require|integer',
            'remind_type'  => 'require|in:0,1',
            'remind_value' => 'require',
        ], [
            'hosting_id.require'   => '参数异常',
            'remind_type.require'  => '提醒类型不能为空',
            'remind_type.in'       => '提醒类型值错误',
            'remind_value.require' => '提醒值不能为空',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }

        $hosting = CarHostingModel::where('id', $param['hosting_id'])
            ->where('service_provider_id', $provider['id'])
            ->find();

        if (empty($hosting)) {
            $this->error('托管记录不存在');
        }

        $data = [
            'maintain_remind_type'  => $param['remind_type'],
            'maintain_remind_value' => $param['remind_value'],
            'update_time'           => time(),
        ];
        if (!empty($param['last_maintain_time'])) {
            $data['last_maintain_time'] = is_numeric($param['last_maintain_time'])
                ? (int)$param['last_maintain_time']
                : strtotime($param['last_maintain_time']);
        }
        if (!empty($param['next_maintain_time'])) {
            $data['next_maintain_time'] = is_numeric($param['next_maintain_time'])
                ? (int)$param['next_maintain_time']
                : strtotime($param['next_maintain_time']);
        }

        $hosting->save($data);
        $this->success('保养提醒设置成功');
    }
}
