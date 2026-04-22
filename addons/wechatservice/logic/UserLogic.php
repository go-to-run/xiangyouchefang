<?php

namespace addons\wechatservice\logic;


use app\common\model\User;

class UserLogic extends BaseLogic
{
    /**
     * 绑定用户手机号
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @param $user
     * @param $code
     * @return bool
     * @throws \EasyWeChat\Kernel\Exceptions\HttpException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidArgumentException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidConfigException
     * @throws \EasyWeChat\Kernel\Exceptions\RuntimeException
     * @throws \Psr\SimpleCache\InvalidArgumentException
     */
    public static function bindMobile($user, $code)
    {
        $mobile = WechatLogic::getMobile($code);
        if ($mobile === false) {
            self::$error = '手机号获取失败';
            return false;
        }
        if ($user->mobile == $mobile) {
            return true;
        }

        $user->save(['mobile' => $mobile]);
        return true;
    }

    /**
     * 分享二维码
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @param $userId
     * @return false|string
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidArgumentException
     * @throws \EasyWeChat\Kernel\Exceptions\RuntimeException
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public static function getShareQrCode($userId)
    {
        $user = User::find($userId);
        if ($user['share_qr_code']) {
            return cdnurl($user['share_qr_code'],  true);
        }

        $data = WechatLogic::getQrCode('user_id=' . $userId);
        if ($data) {
            $user->share_qrcode = $data;
            $user->save();
            return cdnurl($data,  true);
        }
        return false;
    }
}