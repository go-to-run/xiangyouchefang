<?php

namespace fast;

/**
 * 地理位置工具类
 */
class Geo
{
    const EARTH_RADIUS = 6371000; // 地球平均半径，单位：米

    /**
     * 计算两个经纬度坐标之间的距离（Haversine公式）
     *
     * @param string $startCoordinates  起点坐标，格式："经度,纬度"，如 "108.89,34.23"
     * @param string $endCoordinates    终点坐标，格式："经度,纬度"，如 "108.91,34.24"
     * @param int    $decimals          保留小数位数，默认2位
     * @param bool   $km                是否返回公里单位，默认false返回米
     * @return float                    两点之间的距离
     *
     * @example
     * $distance = Geo::getDistance("108.89,34.23", "108.91,34.24");
     * // 返回: 2267.85 (米)
     *
     * $distance = Geo::getDistance("108.89,34.23", "108.91,34.24", 2, true);
     * // 返回: 2.27 (公里)
     */
    public static function getDistance($startCoordinates, $endCoordinates, $decimals = 2, $km = false)
    {
        list($lng1, $lat1) = array_map('trim', explode(',', $startCoordinates));
        list($lng2, $lat2) = array_map('trim', explode(',', $endCoordinates));

        // 弧度转换
        $radLat1 = deg2rad((float)$lat1);
        $radLat2 = deg2rad((float)$lat2);
        $radLng1 = deg2rad((float)$lng1);
        $radLng2 = deg2rad((float)$lng2);

        // Haversine公式
        $deltaLat = $radLat2 - $radLat1;
        $deltaLng = $radLng2 - $radLng1;

        $a = sin($deltaLat / 2) ** 2 + cos($radLat1) * cos($radLat2) * sin($deltaLng / 2) ** 2;
        $c = 2 * asin(sqrt($a));

        $distance = self::EARTH_RADIUS * $c;

        if ($km) {
            $distance /= 1000;
        }

        return round($distance, $decimals);
    }

    /**
     * 计算两个经纬度坐标之间的距离（传入分离的经纬度参数）
     *
     * @param float $lng1    起点经度
     * @param float $lat1    起点纬度
     * @param float $lng2    终点经度
     * @param float $lat2    终点纬度
     * @param int   $decimals 保留小数位数，默认2位
     * @param bool  $km       是否返回公里单位，默认false返回米
     * @return float          两点之间的距离
     */
    public static function getDistanceByPoint($lng1, $lat1, $lng2, $lat2, $decimals = 2, $km = false)
    {
        $radLat1 = deg2rad((float)$lat1);
        $radLat2 = deg2rad((float)$lat2);
        $radLng1 = deg2rad((float)$lng1);
        $radLng2 = deg2rad((float)$lng2);

        $deltaLat = $radLat2 - $radLat1;
        $deltaLng = $radLng2 - $radLng1;

        $a = sin($deltaLat / 2) ** 2 + cos($radLat1) * cos($radLat2) * sin($deltaLng / 2) ** 2;
        $c = 2 * asin(sqrt($a));

        $distance = self::EARTH_RADIUS * $c;

        if ($km) {
            $distance /= 1000;
        }

        return round($distance, $decimals);
    }
}
