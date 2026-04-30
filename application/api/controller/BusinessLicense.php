<?php

namespace app\api\controller;

use app\common\controller\Api;
use app\common\library\FissionLog;
use app\common\model\BusinessLicenseOcr;

/**
 * 营业执照OCR识别
 * 第三方接口：阿里云市场 cmapi013592
 * 接口地址：https://tysbgys.market.alicloudapi.com/rest/160601/ocr/ocr_business_license.json
 */
class BusinessLicense extends Api
{
    protected $noNeedRight = ['*'];

    // 阿里云市场 AppCode，在后台「网站设置」中配置 ocr_appcode
    private function getAppCode(): string
    {
        $code = config('site.ocr_appcode');
        if (empty($code)) {
            $this->error('OCR服务未配置，请联系管理员');
        }
        return $code;
    }

    /**
     * 营业执照识别
     * POST /api/BusinessLicense/recognize
     *
     * 参数（二选一）：
     *   image_url  string  营业执照图片的可访问URL
     *   image      string  营业执照图片的Base64编码（不含 data:image/xxx;base64, 前缀）
     *
     * 返回字段：
     *   id               int     记录ID
     *   title            string  证件标题（如：营业执照）
     *   type             string  公司类型
     *   business_name    string  企业名称
     *   register_num     string  统一社会信用代码/注册号
     *   legal_person     string  法定代表人
     *   business_address string  经营场所/住所
     *   capital          string  注册资本
     *   set_date         string  成立日期
     *   valid_period     string  营业期限
     *   business_scope   string  经营范围
     */
    public function recognize()
    {
        $imageUrl = $this->request->post('image_url', '');
        $imageB64 = $this->request->post('image', '');

        // 支持文件上传方式（multipart/form-data 中的 image 字段）
        if (empty($imageUrl) && empty($imageB64)) {
            $file = $this->request->file('image');
            if ($file && $file->isValid()) {
                $imageB64 = base64_encode(file_get_contents($file->getRealPath()));
            }
        }

        if (empty($imageUrl) && empty($imageB64)) {
            $this->error('请传入 image_url 或 image 参数');
        }

        $appCode = $this->getAppCode();

        // 接口只接受 image(base64)，若传的是 URL 则先下载转换
        if (!empty($imageUrl)) {
            $imageB64 = $this->fetchImageAsBase64($imageUrl);
            if (!$imageB64) {
                $this->error('图片下载失败，请检查图片地址是否可访问');
            }
        }

        // 去除可能携带的 data URI 前缀
        $imageB64 = preg_replace('/^data:image\/\w+;base64,/', '', $imageB64);

        $postFields = ['image' => $imageB64];

        $result = $this->callOcrApi($appCode, $postFields);

        if ($result === false) {
            $this->error('调用识别接口失败，请稍后重试');
        }

        $decoded = json_decode($result, true);
        if (json_last_error() !== JSON_ERROR_NONE) {
            $this->error('识别接口响应异常');
        }

        if (empty($decoded['success'])) {
            $msg = $decoded['message'] ?? ($decoded['msg'] ?? '识别失败');
            $this->error('识别失败：' . $msg);
        }

        $record = [
            'user_id'          => $this->auth->id ?? 0,
            'image_url'        => $imageUrl ?: '',
            'title'            => $decoded['title_content']  ?? '',
            'type'             => $decoded['type']            ?? '',
            'business_name'    => $decoded['name']            ?? '',
            'register_num'     => $decoded['reg_num']         ?? '',
            'legal_person'     => $decoded['person']          ?? '',
            'business_address' => $decoded['address']         ?? '',
            'capital'          => $decoded['capital']         ?? '',
            'set_date'         => $decoded['establish_date']  ?? '',
            'valid_period'     => $decoded['valid_period']    ?? '',
            'business_scope'   => $decoded['business']        ?? '',
            'raw_result'       => $result,
        ];

        $model = BusinessLicenseOcr::create($record);

        $this->success('识别成功', array_merge(['id' => $model->id], array_diff_key($record, ['raw_result' => '', 'user_id' => ''])));
    }

    /**
     * 查询识别记录
     * GET /api/BusinessLicense/detail?id=xxx
     */
    public function detail()
    {
        $id = $this->request->get('id', 0);
        if (!$id) {
            $this->error('参数错误');
        }

        $record = BusinessLicenseOcr::where('id', $id)
            ->where('user_id', $this->auth->id)
            ->field('id,image_url,title,type,business_name,register_num,legal_person,business_address,capital,set_date,valid_period,business_scope,create_time')
            ->find();

        if (empty($record)) {
            $this->error('记录不存在');
        }

        $this->success('ok', $record);
    }

    private function fetchImageAsBase64(string $url)
    {
        $ch = curl_init();
        curl_setopt_array($ch, [
            CURLOPT_URL            => $url,
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT        => 15,
            CURLOPT_CONNECTTIMEOUT => 10,
            CURLOPT_SSL_VERIFYPEER => false,
            CURLOPT_SSL_VERIFYHOST => false,
            CURLOPT_FOLLOWLOCATION => true,
        ]);
        $body  = curl_exec($ch);
        $errno = curl_errno($ch);
        curl_close($ch);

        if ($errno || empty($body)) {
            return false;
        }
        return base64_encode($body);
    }

    private function callOcrApi(string $appCode, array $postFields)
    {
        $url = 'https://bizlicense.market.alicloudapi.com/rest/160601/ocr/ocr_business_license.json';

        $ch = curl_init();
        curl_setopt_array($ch, [
            CURLOPT_URL            => $url,
            CURLOPT_POST           => true,
            CURLOPT_POSTFIELDS     => json_encode($postFields),
            CURLOPT_RETURNTRANSFER => true,
            CURLOPT_TIMEOUT        => 15,
            CURLOPT_CONNECTTIMEOUT => 10,
            CURLOPT_SSL_VERIFYPEER => false,
            CURLOPT_SSL_VERIFYHOST => false,
            CURLOPT_VERBOSE        => false,
            CURLOPT_HTTPHEADER     => [
                'Authorization: APPCODE ' . $appCode,
                'Content-Type: application/json; charset=UTF-8',
            ],
        ]);

        $response = curl_exec($ch);
        $errno    = curl_errno($ch);
        curl_close($ch);

        if ($errno || $response === false) {
            return false;
        }

        return $response;
    }
}