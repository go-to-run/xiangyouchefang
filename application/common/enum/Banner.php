<?php

namespace app\common\enum;

class Banner
{
    const CAR_OWNER_HOME = 0;   // 车主端首页

    public static function getData($value = null)
    {
        $data = [
            self::CAR_OWNER_HOME => '车主端首页',
        ];
        return $data[$value] ?? $data;
    }
}