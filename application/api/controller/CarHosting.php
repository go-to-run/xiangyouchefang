<?php

namespace app\api\controller;

use app\api\validate\CarHosting as CarHostingValidate;
use app\common\controller\Api;
use app\common\model\CarHosting as CarHostingModel;

/**
 * 车辆托管API
 */
class CarHosting extends Api
{
    // 无需鉴权的方法
    protected $noNeedRight = ['*'];

    /**
     * 获取托管列表
     */
    public function index()
    {
        $limit = $this->request->get('limit', 10);
        $status = $this->request->get('status', '');
        $user_id = $this->auth->id;

        $where = [];
        if ($status !== '') {
            $where['status'] = $status;
        }
        $where['user_id'] = $user_id;

        $list = CarHostingModel::where($where)
            ->with(['car'])
            ->field('id,car_id,status')
            ->order('create_time', 'desc')
            ->paginate($limit);

        $this->success('获取成功', $list);
    }

    /**
     * 添加托管
     */
    public function add()
    {
        $data = $this->request->post();

        // 参数校验
        $validate = new CarHostingValidate();
        $data['user_id'] = $this->auth->id;
        if (!$validate->scene('add')->check($data)) {
            $this->error($validate->getError());
        }

        // 设置默认状态为已发布
        $data['status'] = 0;
        if (CarHostingModel::where(['car_id' => $data['car_id']])->count()) {
            $this->error('车辆已托管');
        }

        $hosting = CarHostingModel::create($data);
        if ($hosting) {
            $this->success('添加成功');
        } else {
            $this->error('添加失败');
        }
    }

    /**
     * 获取托管详情
     */
    public function read($id)
    {
        $hosting = CarHostingModel::with(['car'])->find($id);
        if ($hosting) {
            $this->success('获取成功', $hosting);
        }
        $this->error('托管信息不存在');
    }
}
