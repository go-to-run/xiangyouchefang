<?php

namespace app\admin\controller;

use app\common\controller\Backend;
use think\Db;
use think\exception\PDOException;
use think\exception\ValidateException;

/**
 * 车辆管理
 *
 * @icon fa fa-circle-o
 */
class UserCar extends Backend
{

    /**
     * UserCar模型对象
     * @var \app\common\model\UserCar
     */
    protected $model = null;

    public function _initialize()
    {
        parent::_initialize();
        $this->model = new \app\common\model\UserCar;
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
                return $this->serviceProviderSelectpage($adminData);
            }
            list($where, $sort, $order, $offset, $limit) = $this->buildparams();
            $query = $this->model->with(['user'])->where($where);
            if (!empty($adminData['service_provider_id'])) {
                $query = $query->where('service_provider_id', $adminData['service_provider_id']);
            }
            $list = $query->order($sort, $order)->paginate($limit);

            foreach ($list as $row) {
                $row->visible(['id', 'image', 'name', 'car_num', 'type', 'seating_capacity', 'car_type', 'vl_validity_period', 'insurance_validity_period', 'vl_image', 'insurance_policy_images']);
                $row->visible(['user']);
                $row->getRelation('user')->visible(['nickname']);
            }

            $result = array("total" => $list->total(), "rows" => $list->items());

            return json($result);
        }
        return $this->view->fetch();
    }

    /**
     * 服务商车辆下拉列表。
     * 这里不能使用通用selectpage，必须固定限制service_provider_id，避免查到车主车辆。
     */
    protected function serviceProviderSelectpage($adminData)
    {
        $this->request->filter(['trim', 'strip_tags', 'htmlspecialchars']);

        $serviceProviderId = intval($adminData['service_provider_id'] ?? 0);
        if ($serviceProviderId <= 0) {
            return json(['list' => [], 'total' => 0]);
        }

        $word = array_filter(array_unique((array)$this->request->request('q_word/a')));
        $page = max(1, intval($this->request->request('pageNumber', 1)));
        $pagesize = max(1, intval($this->request->request('pageSize', 10)));
        $orderby = (array)$this->request->request('orderBy/a');
        $field = $this->request->request('showField') ?: 'name';
        $primarykey = $this->request->request('keyField') ?: 'id';
        $primaryvalue = $this->request->request('keyValue');
        $searchfield = (array)$this->request->request('searchField/a');
        $searchfield = $searchfield ?: [$field];

        $order = [];
        foreach ($orderby as $item) {
            if (isset($item[0], $item[1])) {
                $order[$item[0]] = $item[1];
            }
        }
        $order = $order ?: [$field => 'ASC'];

        $buildQuery = function () use ($serviceProviderId, $primarykey, $primaryvalue, $word, $searchfield) {
            $query = (new \app\common\model\UserCar)
                ->where('service_provider_id', $serviceProviderId);

            if ($primaryvalue !== null && $primaryvalue !== '') {
                $query->where($primarykey, 'in', $primaryvalue);
                return $query;
            }

            foreach ($word as $item) {
                $query->where(function ($query) use ($item, $searchfield) {
                    foreach ($searchfield as $index => $field) {
                        if ($index === 0) {
                            $query->where($field, 'like', "%{$item}%");
                        } else {
                            $query->whereOr($field, 'like', "%{$item}%");
                        }
                    }
                });
            }

            return $query;
        };

        $total = $buildQuery()->count();
        $datalist = $buildQuery()
            ->order($order)
            ->page($page, $pagesize)
            ->select();

        $list = [];
        foreach ($datalist as $item) {
            $list[] = [
                $primarykey => htmlentities($item[$primarykey] ?? ''),
                $field      => htmlentities($item[$field] ?? ''),
                'pid'       => 0,
            ];
        }

        return json(['list' => $list, 'total' => $total]);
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
            $this->error('您不是服务商，无法添加车辆');
        }

        $params['user_id'] = $adminData['user_id'];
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

        // 服务商只能编辑自己的车辆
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
        $params['user_id'] = $row['user_id'];
        $params['service_provider_id'] = $row['service_provider_id'];

        $result = false;
        Db::startTrans();
        try {
            if ($this->modelValidate) {
                $name = str_replace("\\model\\", "\\validate\\", get_class($this->model));
                $validate = is_bool($this->modelValidate) ? ($this->modelSceneValidate ? $name . '.edit' : $name) : $this->modelValidate;
                $this->model->validateFailException()->validate($validate);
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
}
