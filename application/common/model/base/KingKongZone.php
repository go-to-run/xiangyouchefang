<?php

namespace app\common\model\base;

use think\Cache;
use think\Model;


class KingKongZone extends Model
{

    

    

    // 表名
    protected $name = 'basecontent_king_kong_zone';
    
    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'integer';

    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = 'updatetime';
    protected $deleteTime = false;

    // 追加属性
    protected $append = [

    ];

    public static $cacheKey = 'king_kong_zone_list';

    public static function init()
    {
        self::beforeInsert(function () {
            Cache::rm(self::$cacheKey);
        });
        self::beforeUpdate(function () {
            Cache::rm(self::$cacheKey);
        });
        self::beforeDelete(function () {
            Cache::rm(self::$cacheKey);
        });
    }
    







}
