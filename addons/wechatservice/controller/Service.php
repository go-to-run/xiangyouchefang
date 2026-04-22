<?php

namespace addons\wechatservice\controller;

use addons\wechatservice\logic\UserLogic;
use addons\wechatservice\logic\WechatLogic;
use app\common\controller\Api;
use fast\Random;

class Service extends Api
{
    protected $noNeedRight = ['*'];
    protected $noNeedLogin = ['wechatLogin', 'wechatMobileLogin'];

    /**
     * 获取分享二维码
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @return void
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidArgumentException
     * @throws \EasyWeChat\Kernel\Exceptions\RuntimeException
     * @throws \think\db\exception\DataNotFoundException
     * @throws \think\db\exception\ModelNotFoundException
     * @throws \think\exception\DbException
     */
    public function getShareQrCode()
    {
        $userId = $this->auth->id;
        $result = UserLogic::getShareQrCode($userId);
        $result ? $this->success('ok', $result) : $this->error('获取失败');
    }

    /**
     * 手机号登录
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @return void
     * @throws \EasyWeChat\Kernel\Exceptions\HttpException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidArgumentException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidConfigException
     * @throws \EasyWeChat\Kernel\Exceptions\RuntimeException
     * @throws \Psr\SimpleCache\InvalidArgumentException
     */
    public function wechatMobileLogin()
    {
        $code = $this->request->post('code');
        $fid = $this->request->post('fid');
        if (!$code) {
            $this->error(__('Invalid parameters'));
        }
        $mobile = WechatLogic::getMobile($code);
        if ($mobile === false) {
            $this->error(WechatLogic::getError());
        }

        $user = \app\common\model\User::getByMobile($mobile);
        if ($user) {
            if ($user->status != 'normal') {
                $this->error(__('Account is locked'));
            }
            //如果已经有账号则直接登录
            $ret = $this->auth->direct($user->id);
        } else {
            // 用户名、密码、邮箱、手机号
            $ret = $this->auth->register($mobile, $mobile, '', $mobile,  ['fid' => $fid]);
        }
        if ($ret) {
            $data = ['userinfo' => $this->auth->getUserinfo()];
            $this->success(__('Logged in successful'), $data);
        } else {
            $this->error($this->auth->getError());
        }
    }

    /**
     * 通过微信openid登录
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @return void
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidConfigException
     */
    public function wechatLogin()
    {
        $code = $this->request->post('code');
        $fid = $this->request->post('fid');
        if (!$code) {
            $this->error(__('Invalid parameters'));
        }
        $openId = WechatLogic::wechatLogin($code);
        if ($openId === false) {
            $this->error(WechatLogic::getError());
        }

        $user = \app\common\model\User::getByOpenId($openId);
        if ($user) {
            if ($user->status != 'normal') {
                $this->error(__('Account is locked'));
            }
            //如果已经有账号则直接登录
            $ret = $this->auth->direct($user->id);
        } else {
            // 用户名、密码、邮箱、手机号
            $nickname = Random::alnum(9);
            $password = Random::alnum(9);
            $ret = $this->auth->register($nickname, $password, '', '', ['open_id' => $openId, 'fid' => $fid]);
        }
        if ($ret) {
            $data = ['userinfo' => $this->auth->getUserinfo()];
            $this->success(__('Logged in successful'), $data);
        } else {
            $this->error($this->auth->getError());
        }
    }

    /**
     * 绑定手机号
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @return void
     * @throws \EasyWeChat\Kernel\Exceptions\HttpException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidArgumentException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidConfigException
     * @throws \EasyWeChat\Kernel\Exceptions\RuntimeException
     * @throws \Psr\SimpleCache\InvalidArgumentException
     */
    public function bindMobile()
    {
        $code = $this->request->get('code');
        if (!$code) {
            $this->error(__('Invalid parameters'));
        }
        $result = UserLogic::bindMobile($this->auth->getUser(), $code);
        if ($result) {
            $this->success('修改成功！');
        } else {
            $this->error($this->auth->getError());
        }
    }
}