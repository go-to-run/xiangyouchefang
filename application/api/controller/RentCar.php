<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\RentCar as RentCarModel;

/**
 * 租车管理API
 */
class RentCar extends Api
{
    // 无需鉴权的方法
    protected $noNeedRight = ['*'];

    /**
     * 获取租车列表
     */
    public function index()
    {
        $limit = $this->request->get('limit', 10);
        $userId = $this->auth->id;
        $list = RentCarModel::with([
            'car' => function ($query) {
                $query->field('id,name,car_num,image,type,seating_capacity,car_type,type');
            }
        ])->where('user_id', $userId)
            ->field('id,car_id,status,create_time')
            ->order('id', 'desc')
            ->paginate($limit);
        $this->success('获取成功', $list);
    }

    /**
     * 获取单个租车信息
     */
    public function read($id)
    {
        $uerId = $this->auth->id;
        $rentCar = RentCarModel::where('user_id', $uerId)->with([
            'car' => function ($query) {
                $query->field('id,name,car_num,image,type,seating_capacity,car_type,type');
            }
        ])->find($id);
        if ($rentCar) {
            $this->success('获取成功', $rentCar);
        } else {
            $this->error('租车信息不存在');
        }
    }

    /**
     * 更新租车信息
     */
    public function update($id)
    {
        $data = $this->request->only(['id', 'car_id', 'type', 'rent', 'deposit', 'start_time', 'end_time', 'delivery_method']);
        $data['user_id'] = $this->auth->id;
        $validate = $this->validate($data, [
            'id' => 'require|number',
            'user_id' => 'require|integer|min:1',
            'car_id' => 'require|integer|min:1',
            'type' => 'require|in:0,1,2,3',
            'rent' => 'require|float|min:0.01',
            'deposit' => 'require|float|min:0.01',
            'start_time' => 'require|date',
            'end_time' => 'require|date',
            'delivery_method' => 'require|in:0,1',
        ], [
            'id' => '参数异常',
            'user_id.require' => '用户ID不能为空',
            'user_id.integer' => '用户ID必须是整数',
            'user_id.min' => '用户ID不能小于1',
            'car_id.require' => '车辆ID不能为空',
            'car_id.integer' => '车辆ID必须是整数',
            'car_id.min' => '车辆ID不能小于1',
            'type.require' => '类型不能为空',
            'type.in' => '计价方式错误',
            'rent.require' => '租金不能为空',
            'rent.float' => '租金必须是数字',
            'rent.min' => '租金不能小于0.01',
            'deposit.require' => '押金不能为空',
            'deposit.float' => '押金必须是数字',
            'deposit.min' => '押金不能小于0.01',
            'start_time.require' => '开始时间不能为空',
            'start_time.date' => '开始时间必须是日期格式',
            'end_time.require' => ''
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }

        $rentCar = RentCarModel::where('user_id', $data['user_id'])->find($id);
        if ($rentCar) {
            $rentCar->save($data);
            $this->success('更新成功');
        }
        $this->error('租车信息不存在');
    }

    /**
     * 发布租车
     */
    public function save()
    {
        $data = $this->request->only(['car_id', 'type', 'rent', 'deposit', 'start_time', 'end_time', 'delivery_method']);
        $data['user_id'] = $this->auth->id;
        $validate = $this->validate($data, [
            'user_id' => 'require|integer|min:1',
            'car_id' => 'require|integer|min:1',
            'type' => 'require|in:0,1,2,3',
            'rent' => 'require|float|min:0.01',
            'deposit' => 'require|float|min:0.01',
            'start_time' => 'require|date',
            'end_time' => 'require|date',
            'delivery_method' => 'require|in:0,1',
        ], [
            'user_id.require' => '用户ID不能为空',
            'user_id.integer' => '用户ID必须是整数',
            'user_id.min' => '用户ID不能小于1',
            'car_id.require' => '车辆ID不能为空',
            'car_id.integer' => '车辆ID必须是整数',
            'car_id.min' => '车辆ID不能小于1',
            'type.require' => '类型不能为空',
            'type.in' => '计价方式错误',
            'rent.require' => '租金不能为空',
            'rent.float' => '租金必须是数字',
            'rent.min' => '租金不能小于0.01',
            'deposit.require' => '押金不能为空',
            'deposit.float' => '押金必须是数字',
            'deposit.min' => '押金不能小于0.01',
            'start_time.require' => '开始时间不能为空',
            'start_time.date' => '开始时间必须是日期格式',
            'end_time.require' => ''
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }

        $rentCar = RentCarModel::create($data);
        if ($rentCar) {
            $this->success('发布成功');
        }
        $this->error('发布失败');
    }

    /**
     * 上下架
     *
     * @user: YΩ
     * @date: 2026/4/23
     * @param $id
     * @return void
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function upStatus($id)
    {
        $userId = $this->auth->id;
        $status = $this->request->post('status', 0);
        $rentCar = RentCarModel::where('user_id', $userId)->find($id);
        if ($rentCar) {
            $rentCar->save(['status' => $status]);
            $this->success('操作成功！');
        }
        $this->error('租车信息异常，请刷新后重试');
    }

    /**
     * 下架租车
     */
    public function offline($id)
    {
        $rentCar = RentCarModel::where('user_id', $this->auth->id)->find($id);
        if ($rentCar) {
            $rentCar->save(['status' => 0]);
            $this->success('下架成功');
        } else {
            $this->error('租车信息不存在');
        }
    }

    /**
     * 上架租车
     */
    public function online($id)
    {
        $rentCar = RentCarModel::where('user_id', $this->auth->id)->find($id);
        if ($rentCar) {
            $rentCar->save(['status' => 1]);
            $this->success('上架成功');
        } else {
            $this->error('租车信息不存在');
        }
    }

    /**
     * 删除租车
     */
    public function delete($id)
    {
        $userId = $this->auth->id;
        $rentCar = RentCarModel::where('user_id', $userId)->find($id);
        if ($rentCar) {
            $rentCar->delete();
            $this->success('删除成功');
        } else {
            $this->error('租车信息不存在');
        }
    }
}