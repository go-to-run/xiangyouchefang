<?php

namespace app\common\exception;

use think\Exception;

class BaseException extends Exception
{
    public $message = '服务器内部错误';
    public $code = 500;
    public $data = [];

    public function __construct($message = "", $code = 0, $data = [])
    {
        $this->message = $message;
        $this->code = $code;
        $this->data = $data;
    }
}