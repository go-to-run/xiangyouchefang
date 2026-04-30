<?php

namespace app\common\model;

use think\Model;

class BusinessLicenseOcr extends Model
{
    protected $name = 'business_license_ocr';

    protected $autoWriteTimestamp = 'int';
    protected $createTime = 'create_time';
    protected $updateTime = 'update_time';
    protected $deleteTime = false;
}