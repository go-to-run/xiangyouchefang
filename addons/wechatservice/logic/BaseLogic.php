<?php

namespace addons\wechatservice\logic;

class BaseLogic
{
    public static string $error = '';
    public static int $code = 0;

    public static function getError()
    {
        return self::$error;
    }

    public static function setError($error)
    {
        self::$error = $error;
    }

    public static function getCode()
    {
        return self::$code;
    }

    public static function setCode($code)
    {
        self::$code = $code;
    }
}