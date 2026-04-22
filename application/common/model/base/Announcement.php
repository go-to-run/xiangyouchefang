<?php

namespace app\common\model\base;

use think\Model;


class Announcement extends Model
{

    

    

    // 表名
    protected $name = 'basecontent_announcement';
    
    // 自动写入时间戳字段
    protected $autoWriteTimestamp = 'integer';

    // 定义时间戳字段名
    protected $createTime = 'createtime';
    protected $updateTime = 'updatetime';
    protected $deleteTime = false;

    // 追加属性
    protected $append = [

    ];
    

    protected static function init()
    {
        self::afterInsert(function ($row) {
            if (!$row['sort']) {
                $pk = $row->getPk();
                $row->getQuery()->where($pk, $row[$pk])->update(['sort' => $row[$pk]]);
            }
        });
    }

    







}
