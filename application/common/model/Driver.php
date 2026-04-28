<?php

namespace app\common\model;

use think\Model;
use traits\model\SoftDelete;

class Driver extends Model
{
    use SoftDelete;

    protected $name = 'driver';

    protected $autoWriteTimestamp = true;
    protected $createTime = 'create_time';
    protected $updateTime = 'update_time';
    protected $deleteTime = 'delete_time';
}