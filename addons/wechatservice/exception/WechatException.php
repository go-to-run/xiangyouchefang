<?php

namespace addons\wechatservice\exception;

use app\common\exception\BaseException;

class WechatException extends BaseException
{
    public function __construct($message = "", $code = 0, $data = [])
    {
        $this->message = $message;
        $this->code = $code;
        $this->data = $data;
    }
}