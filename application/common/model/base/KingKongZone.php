<?php

namespace app\common\model\base;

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
    

    







}
