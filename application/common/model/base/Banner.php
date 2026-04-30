<?php

namespace app\common\model\base;

use app\common\enum\Banner as BannerEnum;
use think\Cache;
use think\Model;


class Banner extends Model
{
    // 表名
    protected $name = 'basecontent_banner';
    
    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'integer';

    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = 'updatetime';
    protected $deleteTime = false;

    protected $resultSetType = 'collection';

    // 追加属性
    protected $append = [

    ];


    public static $cache_key = 'cache_banner';

    public static function init()
    {
        self::beforeInsert(function (){
            foreach (BannerEnum::getData() as $k => $v) {
                Cache::rm(self::$cache_key . '_' . $k);
            }
        });

        self::beforeUpdate(function (){
            foreach (BannerEnum::getData() as $k => $v) {
                Cache::rm(self::$cache_key . '_' . $k);
            }
        });

        self::beforeDelete(function (){
            foreach (BannerEnum::getData() as $k => $v) {
                Cache::rm(self::$cache_key . '_' . $k);
            }
        });
    }


    public function getImageAttr($value)
    {
        return $value ? cdnurl($value, true) : '';
    }

}
