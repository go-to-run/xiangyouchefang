<?php

namespace app\admin\controller;

use app\common\controller\Backend;
use app\common\model\UserCar as UserCarModel;
use think\Db;
use think\exception\PDOException;
use think\exception\ValidateException;

/**
 * 租车管理管理
 *
 * @icon fa fa-circle-o
 */
class RentCar extends Backend
{

    /**
     * RentCar模型对象
     * @var \app\common\model\RentCar
     */
    protected $model = null;

    public function _initialize()
    {
        parent::_initialize();
        $this->model = new \app\common\model\RentCar;
    }

    /**
     * 查看
     */
    public function index()
    {
        $this->relationSearch = true;
        $this->request->filter(['strip_tags', 'trim']);
        if ($this->request->isAjax()) {
            $adminData = $this->auth->getUserInfo();
            if ($this->request->request('keyField')) {
                if (!empty($adminData['service_provider_id'])) {
                    $this->model = $this->model->where('service_provider_id', $adminData['service_provider_id']);
                }
                return $this->selectpage();
            }
            list($where, $sort, $order, $offset, $limit) = $this->buildparams();

            $query = $this->model->with(['car', 'user', 'serviceProvider'])->where($where);
            if (!empty($adminData['service_provider_id'])) {
                $query = $query->where('service_provider_id', $adminData['service_provider_id']);
            }
            $list = $query->order($sort, $order)->paginate($limit);

            foreach ($list as $row) {
                $row->visible(['id', 'type', 'rent', 'deposit', 'start_time', 'end_time', 'delivery_method', 'status', 'create_time']);
                $row->visible(['car']);
                $row->getRelation('car')->visible(['image', 'name', 'car_num']);
                $row->visible(['user']);
                $row->getRelation('user')->visible(['nickname', 'mobile', 'avatar']);
                $row->visible(['service_provider']);
                if ($row->getRelation('service_provider')) {
                    $row->getRelation('service_provider')->visible(['name']);
                }
            }

            $result = array("total" => $list->total(), "rows" => $list->items());

            return json($result);
        }
        return $this->view->fetch();
    }

    /**
     * 添加
     */
    public function add()
    {
        $adminData = $this->auth->getUserInfo();

        if (false === $this->request->isPost()) {
            return $this->view->fetch();
        }

        $params = $this->request->post('row/a');
        if (empty($params)) {
            $this->error(__('Parameter %s can not be empty', ''));
        }
        $params = $this->preExcludeFields($params);

        if (empty($adminData['user_id']) || empty($adminData['service_provider_id'])) {
            $this->error('您不是服务商，无法发布租赁车辆');
        }

        $car = $this->getServiceProviderCar($params['car_id'] ?? 0, $adminData['service_provider_id']);
        $params['user_id'] = $car['user_id'];
        $params['service_provider_id'] = $adminData['service_provider_id'];

        $result = false;
        Db::startTrans();
        try {
            if ($this->modelValidate) {
                $name = str_replace("\\model\\", "\\validate\\", get_class($this->model));
                $validate = is_bool($this->modelValidate) ? ($this->modelSceneValidate ? $name . '.add' : $name) : $this->modelValidate;
                $this->model->validateFailException()->validate($validate);
            }
            $result = $this->model->allowField(true)->save($params);
            Db::commit();
        } catch (ValidateException | PDOException | \Exception $e) {
            Db::rollback();
            $this->error($e->getMessage());
        }
        if ($result === false) {
            $this->error(__('No rows were inserted'));
        }
        $this->success();
    }

    /**
     * 编辑
     */
    public function edit($ids = null)
    {
        $adminData = $this->auth->getUserInfo();
        $row = $this->model->get($ids);
        if (!$row) {
            $this->error(__('No Results were found'));
        }

        if (!empty($adminData['service_provider_id']) && $row['service_provider_id'] != $adminData['service_provider_id']) {
            $this->error('无权操作');
        }

        if (false === $this->request->isPost()) {
            $this->view->assign('row', $row);
            return $this->view->fetch();
        }

        $params = $this->request->post('row/a');
        if (empty($params)) {
            $this->error(__('Parameter %s can not be empty', ''));
        }
        $params = $this->preExcludeFields($params);

        if (empty($adminData['user_id']) || empty($adminData['service_provider_id'])) {
            $this->error('您不是服务商，无法编辑租赁车辆');
        }

        $car = $this->getServiceProviderCar($params['car_id'] ?? 0, $adminData['service_provider_id']);
        $params['user_id'] = $car['user_id'];
        $params['service_provider_id'] = $adminData['service_provider_id'];

        $result = false;
        Db::startTrans();
        try {
            if ($this->modelValidate) {
                $name = str_replace("\\model\\", "\\validate\\", get_class($this->model));
                $validate = is_bool($this->modelValidate) ? ($this->modelSceneValidate ? $name . '.edit' : $name) : $this->modelValidate;
                $row->validateFailException()->validate($validate);
            }
            $result = $row->allowField(true)->save($params);
            Db::commit();
        } catch (ValidateException | PDOException | \Exception $e) {
            Db::rollback();
            $this->error($e->getMessage());
        }
        if ($result === false) {
            $this->error(__('No rows were updated'));
        }
        $this->success();
    }

    /**
     * 获取当前服务商名下车辆，避免发布/编辑租车时跨服务商或选到车主车辆。
     */
    protected function getServiceProviderCar($carId, $serviceProviderId)
    {
        $car = UserCarModel::where('id', intval($carId))
            ->where('service_provider_id', intval($serviceProviderId))
            ->find();
        if (!$car) {
            $this->error('请选择当前服务商名下的车辆');
        }
        return $car;
    }
}
