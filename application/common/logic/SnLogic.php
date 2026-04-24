<?php

namespace app\common\logic;

use fast\Random;
use think\Db;
use think\Cache;

/**
 * 编号生成逻辑类
 * @user: YΩ
 * @date: 2026/04/23
 */
class SnLogic extends BaseLogic
{
    /**
     * 生成合同编号
     *
     * 格式：HT + 年月日 + 6位随机数
     * 示例：HT2026042300A3B2
     *
     * @param string $prefix 编号前缀，默认 HT
     * @return string 合同编号
     */
    public static function generateContractNo(string $prefix = 'HT'): string
    {
        $date = date('Ymd');
        $random = Random::alnum(6);
        return $prefix . $date . $random;
    }

    /**
     * 生成合同编号（带唯一性校验）
     *
     * 格式：HT + 年月日 + 4位序号（每日重置）
     * 示例：HT202604230001
     *
     * @param string $prefix  编号前缀，默认 HT
     * @param string $table   需要校验的表名（不含前缀）
     * @param string $field   需要校验的字段名，默认 contract_no
     * @return string 合同编号
     */
    public static function generateUniqueContractNo(string $prefix = 'HT', string $table = '', string $field = 'contract_no'): string
    {
        $date = date('Ymd');
        $cacheKey = 'contract_no_' . $prefix . '_' . $date;

        // 获取今日序号
        $sequence = Cache::get($cacheKey);
        if ($sequence === false) {
            $sequence = self::getTodayMaxSequence($prefix, $date, $table, $field);
        }

        $sequence++;
        Cache::set($cacheKey, $sequence, 86400); // 缓存一天

        return $prefix . $date . str_pad($sequence, 4, '0', STR_PAD_LEFT);
    }

    /**
     * 获取当日数据库中最大序号
     *
     * @param string $prefix 前缀
     * @param string $date   日期 YYYYMMDD
     * @param string $table  表名
     * @param string $field  字段名
     * @return int 最大序号
     */
    protected static function getTodayMaxSequence(string $prefix, string $date, string $table, string $field): int
    {
        if (empty($table)) {
            return 0;
        }

        $pattern = $prefix . $date . '%';
        $row = Db::name($table)
            ->where($field, 'like', $pattern)
            ->order('id', 'DESC')
            ->field($field)
            ->find();

        if (!$row) {
            return 0;
        }

        // 从编号中提取序号部分
        $no = $row[$field];
        $sequenceStr = substr($no, strlen($prefix . $date));
        return (int)$sequenceStr;
    }
}
