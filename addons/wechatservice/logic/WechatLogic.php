<?php

namespace addons\wechatservice\logic;

use addons\wechatservice\exception\WechatException;
use EasyWeChat\Factory;
use app\common\logic\BaseLogic;

class WechatLogic extends BaseLogic
{
    private static $config = [
        'app_id' => '',
        'secret' => '',
        // 下面为可选项
        // 指定 API 调用返回结果的类型：array(default)/collection/object/raw/自定义类名
        'response_type' => 'array',
        'log' => [
            'level' => 'debug',
            'file' => ROOT_PATH . 'runtime/log/wechat.log',
        ],
    ];

    /**
     * 获取openid
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @param $code
     * @return mixed
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidConfigException
     */
    public static function wechatLogin($code)
    {
        // 输入校验
        if (empty($code)) {
            self::$error = 'code不能为空';
            return false;
        }
        $config = get_addon_config('wechatservice');
        $config = array_merge(self::$config, $config);
        $app = Factory::miniProgram($config);
        $result = $app->auth->session($code);
        if (isset($result['errcode']) && $result['errcode'] != 0) {
            self::setError($result['errmsg']);
            throw new WechatException('获取openid失败', 500);
        }
        return $result['openid'];
    }

    /**
     * 获取手机号
     *
     * @user: YΩ
     * @date: 2026/1/30
     * @param $code
     * @return false|mixed
     * @throws \EasyWeChat\Kernel\Exceptions\HttpException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidArgumentException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidConfigException
     * @throws \EasyWeChat\Kernel\Exceptions\RuntimeException
     * @throws \Psr\SimpleCache\InvalidArgumentException
     */
    public static function getMobile($code)
    {
        $config = get_addon_config('wechatservice');
        $config = array_merge(self::$config, $config);
        $app = Factory::miniProgram($config);
        // 获取 access token 实例
        $accessToken = $app->access_token;
        $accessToken = $accessToken->getToken();
        $result = $app->httpPostJson('/wxa/business/getuserphonenumber?access_token=' . $accessToken['access_token'], [
            'code' => $code
        ]);
        if (isset($result['errcode']) && $result['errcode'] != 0) {
            self::setError('获取手机号失败');
            return false;
        }
        return $result['phone_info']['phoneNumber'];
    }

    /**
     * 检测内容
     *
     * @user: YΩ
     * @date: 2025/12/20
     * @param $content
     * @param $openId
     * @return false|mixed
     * @throws \EasyWeChat\Kernel\Exceptions\HttpException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidArgumentException
     * @throws \EasyWeChat\Kernel\Exceptions\InvalidConfigException
     * @throws \EasyWeChat\Kernel\Exceptions\RuntimeException
     * @throws \Psr\SimpleCache\InvalidArgumentException
     */
    public static function msgSecCheck($content, $openId)
    {
        $config = get_addon_config('wechatservice');
        $config = array_merge(self::$config, $config);
        $app = Factory::miniProgram($config);
        $accessToken = $app->access_token->getToken();
        $token = $accessToken['access_token'];
        $result = $app->httpPostJson('wxa/msg_sec_check?access_token=' . $token, [
            'openid' => $openId,
            'content' => $content,
            'version' => 2,
            'scene' => 3,
        ]);
        if ($result['errcode'] == 0 && $result['result']['label'] == 100) {
            return true;
        }
        self::setError($result['errmsg']);
        return false;
    }

    /**
     * 获取小程序码
     *
     * @user: YΩ
     * @date: 2026/1/31
     * @param string $scene
     * @param string $page
     * @return false|string
     */
    public static function getQrCode($scene, string $page = 'pages/login')
    {
        $config = get_addon_config('wechatservice');
        $config = array_merge(self::$config, $config);
        $app = Factory::miniProgram($config);
        $response = $app->app_code->getUnlimit('scene-value', [
            'page' => $page,
            'scene' => $scene,
            'width' => 600,
            'check_path' => false,
        ]);

        try {
            $qrCodeName = 'qrcode_' . md5($scene) . '.png';
            $dire = ROOT_PATH . DS . 'public/uploads/' . date('Ymd');
            if (!file_exists($dire)) {
                mkdir($dire, 0755, true);
            }

            // 保存小程序码到文件
            if ($response instanceof \EasyWeChat\Kernel\Http\StreamResponse) {
                $response->save($dire, $qrCodeName);
            }
            return '/uploads/' . date('Ymd') . '/' . $qrCodeName;
        } catch (\Exception $e) {
            self::setError($e->getMessage());
        }
        return false;
    }
}