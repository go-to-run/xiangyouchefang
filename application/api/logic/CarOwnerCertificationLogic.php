<?php

namespace app\api\logic;

use app\common\logic\BaseLogic;
use app\common\model\CarOwnerCertification;

class CarOwnerCertificationLogic extends BaseLogic
{
    /**
     * 车主认证申请
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $params
     * @return CarOwnerCertification|false
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function application($params)
    {
        $data = CarOwnerCertification::where('user_id', $params['user_id'])->find();
        if (!empty($data) && $data->status != 2) {
            self::setError('您已提交过申请，请勿重复提交');
            return false;
        }

        return CarOwnerCertification::create($params);
    }

    /**
     * 获取车主认证详情
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $userId
     * @return array|bool|\PDOStatement|string|\think\Model|null
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function getDetail($userId)
    {
         return CarOwnerCertification::where('user_id', $userId)->find();
    }

    /**
     * 车主认证重提
     *
     * @user: YΩ
     * @date: 2026/4/25
     * @param $params
     * @return false|int
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function resubmit($params)
    {
        $data = CarOwnerCertification::where('user_id', $params['user_id'])->find($params['id']);
        if (empty($data)) {
            self::setError('认证信息不存在');
            return false;
        }
        $params['status'] = 0;
        $params['reason_rejection'] = '';
        return $data->save($params);
    }
}