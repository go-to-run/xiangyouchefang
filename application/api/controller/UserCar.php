<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\model\UserCar as UserCarModel;

/**
 * 用户车表API
 */
class UserCar extends Api
{
    // 无需鉴权的方法
    protected $noNeedRight = ['*'];

    /**
     * 获取用户车辆列表
     */
    public function index()
    {
        $user_id = $this->auth->id;
        $list = UserCarModel::where('user_id', $user_id)->select();
        $this->success('获取成功', $list);
    }

    /**
     * 获取单个车辆信息
     */
    public function read($id)
    {
        $car = UserCarModel::find($id)->hidden(['delete_time']);
        if ($car) {
            $this->success('获取成功', $car);
        } else {
            $this->error('车辆不存在');
        }
    }

    /**
     * 更新车辆信息
     */
    public function update($id)
    {
        $data = $this->request->only([
            'id', 'image', 'name', 'car_num', 'type', 'seating_capacity', 'car_type', 'vl_validity_period', 'insurance_validity_period',
            'vl_image', 'insurance_policy_images', 'relationship', 'relationship_supporting_documents'
        ]);
        $validate = $this->validate($data, [
            'id' => 'require|integer|>:0',
            'image' => 'require',
            'name' => 'require',
            'car_num' => 'require',
            'type' => 'require',
            'seating_capacity' => 'require|integer',
            'car_type' => 'require|in:0,1,2',
            'vl_validity_period' => 'require|date',
            'insurance_validity_period' => 'require|date',
            'vl_image' => 'require',
            'insurance_policy_images' => 'require',
            'relationship' => 'require|in:0,1',
            'relationship_supporting_documents' => 'requireIf:relationship,1'
        ], [
            'id' => '数据id不能为空',
            'image.require' => '请上传车辆图片',
            'name.require' => '请输入车辆品牌名称',
            'car_num.require' => '请输入车牌号',
            'type.require' => '请选择车辆类型',
            'seating_capacity.require' => '请输入座位数',
            'seating_capacity.integer' => '座位数必须为整数',
            'car_type.require' => '请选择车辆类型',
            'car_type.in' => '车辆类型错误',
            'vl_validity_period.require' => '请选择行驶证有效期',
            'vl_validity_period.date' => '行驶证有效期格式错误',
            'insurance_validity_period.require' => '请选择保险单有效期',
            'insurance_validity_period.date' => '保险单有效期格式错误',
            'vl_image.require' => '请上传行驶证照片',
            'insurance_policy_images.require' => '请上传保险单照片',
            'relationship.require' => '请选择关系',
            'relationship.in' => '关系错误',
            'relationship_supporting_documents.requireIf' => '请上传关系证明',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }
        $car = UserCarModel::find($id);
        if ($car) {
            $car->save($data);
            $this->success('更新成功');
        } else {
            $this->error('车辆不存在');
        }
    }

    /**
     * 添加车辆
     */
    public function save()
    {
        $data = $this->request->only([
            'image', 'name', 'car_num', 'type', 'seating_capacity', 'car_type', 'vl_validity_period', 'insurance_validity_period',
            'vl_image', 'insurance_policy_images', 'relationship', 'relationship_supporting_documents'
        ]);
        $validate = $this->validate($data, [
            'image' => 'require',
            'name' => 'require',
            'car_num' => 'require',
            'type' => 'require',
            'seating_capacity' => 'require|integer',
            'car_type' => 'require|in:0,1,2',
            'vl_validity_period' => 'require|date',
            'insurance_validity_period' => 'require|date',
            'vl_image' => 'require',
            'insurance_policy_images' => 'require',
            'relationship' => 'require|in:0,1',
            'relationship_supporting_documents' => 'requireIf:relationship,1'
        ], [
            'image.require' => '请上传车辆图片',
            'name.require' => '请输入车辆品牌名称',
            'car_num.require' => '请输入车牌号',
            'type.require' => '请选择车辆类型',
            'seating_capacity.require' => '请输入座位数',
            'seating_capacity.integer' => '座位数必须为整数',
            'car_type.require' => '请选择车辆类型',
            'car_type.in' => '车辆类型错误',
            'vl_validity_period.require' => '请选择行驶证有效期',
            'vl_validity_period.date' => '行驶证有效期格式错误',
            'insurance_validity_period.require' => '请选择保险单有效期',
            'insurance_validity_period.date' => '保险单有效期格式错误',
            'vl_image.require' => '请上传行驶证照片',
            'insurance_policy_images.require' => '请上传保险单照片',
            'relationship.require' => '请选择关系',
            'relationship.in' => '关系错误',
            'relationship_supporting_documents.requireIf' => '请上传关系证明',
        ]);
        if ($validate !== true) {
            $this->error($validate);
        }
        $data['user_id'] = $this->auth->id;
        $data['create_time'] = time();
        $data['update_time'] = time();
        $car = UserCarModel::create($data);
        if ($car) {
            $this->success('添加成功');
        }
        $this->error('添加失败');
    }

    /**
     * 删除车辆
     */
    public function delete()
    {
        $id = $this->request->post('id');
        if (!$id) {
            $this->error('数据id不能为空');
        }
        $car = UserCarModel::find($id);
        if ($car) {
            $car->delete();
            $this->success('删除成功');
        } else {
            $this->error('车辆不存在');
        }
    }
}