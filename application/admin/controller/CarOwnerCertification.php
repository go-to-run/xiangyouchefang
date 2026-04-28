<?php

namespace app\admin\controller;

use app\common\controller\Backend;

/**
 * 车主实名认证管理
 *
 * @icon fa fa-circle-o
 */
class CarOwnerCertification extends Backend
{

    /**
     * CarOwnerCertification模型对象
     * @var \app\common\model\CarOwnerCertification
     */
    protected $model = null;

    public function _initialize()
    {
        parent::_initialize();
        $this->model = new \app\common\model\CarOwnerCertification;

    }



    /**
     * 默认生成的控制器所继承的父类中有index/add/edit/del/multi五个基础方法、destroy/restore/recyclebin三个回收站方法
     * 因此在当前控制器中可不用编写增删改查的代码,除非需要自己控制这部分逻辑
     * 需要将application/admin/library/traits/Backend.php中对应的方法复制到当前控制器,然后进行修改
     */


    /**
     * 查看
     */
    public function index()
    {
        //当前是否为关联查询
        $this->relationSearch = false;
        //设置过滤方法
        $this->request->filter(['strip_tags', 'trim']);
        if ($this->request->isAjax()) {
            //如果发送的来源是Selectpage，则转发到Selectpage
            if ($this->request->request('keyField')) {
                return $this->selectpage();
            }
            list($where, $sort, $order, $offset, $limit) = $this->buildparams();
            $list = $this->model
                ->where($where)
                ->order($sort, $order)
                ->paginate($limit);

            foreach ($list as $row) {
                $row->visible(['id', 'name', 'gender', 'mobile', 'id_card_number', 'validity_period_time', 'id_card_positive', 'id_card_back_side', 'vehicle_license', 'status', 'status_text', 'reason_rejection', 'create_time']);

            }

            $result = array("total" => $list->total(), "rows" => $list->items());

            return json($result);
        }
        return $this->view->fetch();
    }

    /**
     * 审核
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $ids
     * @return string
     * @throws \think\Exception
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function audit($ids)
    {
        $detail = $this->model->find($ids);
        if ($this->request->isPost()) {
            $params = $this->request->param();
            if ($params['status'] == 1) {
                $detail->status = 1;
            } else {
                $detail->status = 2;
                $detail->reason_rejection = $params['reject_reason'];
            }
            $detail->save();
            $this->success('操作成功');
        }
        $this->view->assign("detail", $detail);
        return $this->view->fetch();
    }
}
