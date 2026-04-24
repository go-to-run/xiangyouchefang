<?php

namespace app\common\enum;

class UserCarEnum
{
    const TYPE_ECONOMICAL = 0; // 0-经济型，1-舒适型，2-SUV，3-6至9座商务车，4-豪华型
    const TYPE_COMFORT = 1;
    const TYPE_SUV = 2;
    const TYPE_BUSINESS = 3;
    const TYPE_LUXURY = 4;

    const CAR_TYPE_OIL_TRUCK = 0; // 0-油车，1-纯电，2-混动
    const CAR_TYPE_TRAM = 1;
    const CAR_TYPE_HYBRID = 2;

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

    public static function getCarTypeText($type = null)
    {
         $data = [
            self::CAR_TYPE_OIL_TRUCK => '油车',
            self::CAR_TYPE_TRAM => '纯电',
            self::CAR_TYPE_HYBRID => '混动',
        ];
        return $data[$type] ?? $data;
    }
}