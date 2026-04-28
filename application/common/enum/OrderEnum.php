<?php

namespace app\common\enum;

class OrderEnum
{
    const TYPE_SERVER = 1;
    const TYPE_DESIGNATED_DRIVER = 2;

    public static function getTypeText($value = null)
    {
        $data = [
            self::TYPE_SERVER => '服务预约',
            self::TYPE_DESIGNATED_DRIVER => '代驾服务'
        ];

        return $data[$value] ?? $data;
    }
}