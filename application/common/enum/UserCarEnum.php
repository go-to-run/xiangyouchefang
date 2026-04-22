<?php

namespace app\common\enum;

class UserCarEnum
{
    const TYPE_ECONOMICAL = 0; // 0-经济型，1-舒适型，2-SUV，3-6至9座商务车，4-豪华型
    const TYPE_COMFORT = 1;
    const TYPE_SUV = 2;
    const TYPE_BUSINESS = 3;
    const TYPE_LUXURY = 4;

    public static function getTypeText($type = null)
    {
        $data = [
            self::TYPE_ECONOMICAL => '经济型',
            self::TYPE_COMFORT => '舒适型',
            self::TYPE_SUV => 'SUV',
            self::TYPE_BUSINESS => '6至9座商务车',
            self::TYPE_LUXURY => '豪华型',
        ];
        return $data[$type] ?? $data;
    }
}