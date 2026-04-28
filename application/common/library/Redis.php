<?php

namespace app\common\library;

use think\Env;

/**
 * Redis操作类
 * 使用PHP的Redis扩展进行Redis操作
 */
class Redis
{
    /**
     * Redis实例
     * @var \Redis
     */
    protected static $instance = null;

    /**
     * Redis连接配置
     * @var array
     */
    protected static $options = null;

    /**
     * 获取Redis配置
     * @return array
     */
    protected static function getOptions()
    {
        if (self::$options === null) {
            self::$options = [
                'host'       => Env::get('redis.host', '127.0.0.1'),
                'port'       => Env::get('redis.port', 6379),
                'password'   => Env::get('redis.password', ''),
                'select'     => Env::get('redis.select', 0),
                'timeout'    => Env::get('redis.timeout', 0),
                'persistent' => Env::get('redis.persistent', false),
            ];
        }
        return self::$options;
    }

    /**
     * 获取Redis实例（单例模式）
     * @param array $options 连接配置，为空则从.env读取
     * @return \Redis
     * @throws \BadFunctionCallException
     */
    public static function getInstance($options = [])
    {
        if (self::$instance === null) {
            if (!extension_loaded('redis')) {
                throw new \BadFunctionCallException('not support: redis');
            }

            // 获取默认配置
            $defaultOptions = self::getOptions();

            // 如果传入了自定义配置，则合并配置
            if (!empty($options)) {
                $options = array_merge($defaultOptions, $options);
            } else {
                $options = $defaultOptions;
            }

            self::$instance = new \Redis();

            // 建立连接
            if ($options['persistent']) {
                self::$instance->pconnect(
                    $options['host'],
                    $options['port'],
                    $options['timeout'],
                    'persistent_id_' . $options['select']
                );
            } else {
                self::$instance->connect(
                    $options['host'],
                    $options['port'],
                    $options['timeout']
                );
            }

            // 密码认证
            if (!empty($options['password'])) {
                self::$instance->auth($options['password']);
            }

            // 选择数据库
            if ($options['select'] != 0) {
                self::$instance->select($options['select']);
            }
        }

        return self::$instance;
    }

    /**
     * 设置键值对
     * @param string $key 键名
     * @param mixed $value 值
     * @param int $expire 过期时间（秒），0表示不过期
     * @return bool
     */
    public static function set($key, $value, $expire = 0)
    {
        $redis = self::getInstance();
        if (is_array($value) || is_object($value)) {
            $value = json_encode($value, JSON_UNESCAPED_UNICODE);
        }
        if ($expire > 0) {
            return $redis->setex($key, $expire, $value);
        } else {
            return $redis->set($key, $value);
        }
    }

    /**
     * 获取键值
     * @param string $key 键名
     * @return mixed
     */
    public static function get($key)
    {
        $redis = self::getInstance();
        $value = $redis->get($key);
        if ($value === false) {
            return null;
        }
        // 尝试解析JSON
        $json = json_decode($value, true);
        return json_last_error() === JSON_ERROR_NONE ? $json : $value;
    }

    /**
     * 删除键
     * @param string|array $key 键名或键名数组
     * @return int 删除的键数量
     */
    public static function delete($key)
    {
        $redis = self::getInstance();
        if (is_array($key)) {
            return $redis->del($key);
        } else {
            return $redis->del($key);
        }
    }

    /**
     * 判断键是否存在
     * @param string $key 键名
     * @return bool
     */
    public static function exists($key)
    {
        $redis = self::getInstance();
        return $redis->exists($key);
    }

    /**
     * 设置键的过期时间
     * @param string $key 键名
     * @param int $expire 过期时间（秒）
     * @return bool
     */
    public static function expire($key, $expire)
    {
        $redis = self::getInstance();
        return $redis->expire($key, $expire);
    }

    /**
     * 获取键的剩余过期时间
     * @param string $key 键名
     * @return int 剩余秒数，-1表示永不过期，-2表示键不存在
     */
    public static function ttl($key)
    {
        $redis = self::getInstance();
        return $redis->ttl($key);
    }

    /**
     * 自增
     * @param string $key 键名
     * @param int $step 步长，默认为1
     * @return int 自增后的值
     */
    public static function incr($key, $step = 1)
    {
        $redis = self::getInstance();
        if ($step == 1) {
            return $redis->incr($key);
        } else {
            return $redis->incrBy($key, $step);
        }
    }

    /**
     * 自减
     * @param string $key 键名
     * @param int $step 步长，默认为1
     * @return int 自减后的值
     */
    public static function decr($key, $step = 1)
    {
        $redis = self::getInstance();
        if ($step == 1) {
            return $redis->decr($key);
        } else {
            return $redis->decrBy($key, $step);
        }
    }

    /**
     * 哈希表设置字段值
     * @param string $key 键名
     * @param string $field 字段名
     * @param mixed $value 值
     * @return int 1表示新字段，0表示更新字段
     */
    public static function hSet($key, $field, $value)
    {
        $redis = self::getInstance();
        if (is_array($value) || is_object($value)) {
            $value = json_encode($value, JSON_UNESCAPED_UNICODE);
        }
        return $redis->hSet($key, $field, $value);
    }

    /**
     * 哈希表获取字段值
     * @param string $key 键名
     * @param string $field 字段名
     * @return mixed
     */
    public static function hGet($key, $field)
    {
        $redis = self::getInstance();
        $value = $redis->hGet($key, $field);
        if ($value === false) {
            return null;
        }
        $json = json_decode($value, true);
        return json_last_error() === JSON_ERROR_NONE ? $json : $value;
    }

    /**
     * 哈希表获取所有字段和值
     * @param string $key 键名
     * @return array
     */
    public static function hGetAll($key)
    {
        $redis = self::getInstance();
        return $redis->hGetAll($key);
    }

    /**
     * 哈希表删除字段
     * @param string $key 键名
     * @param string|array $field 字段名或字段名数组
     * @return int 删除的字段数量
     */
    public static function hDel($key, $field)
    {
        $redis = self::getInstance();
        if (is_array($field)) {
            return call_user_func_array([$redis, 'hDel'], array_merge([$key], $field));
        } else {
            return $redis->hDel($key, $field);
        }
    }

    /**
     * 列表左端推入元素
     * @param string $key 键名
     * @param mixed $value 值
     * @return int 列表长度
     */
    public static function lPush($key, $value)
    {
        $redis = self::getInstance();
        if (is_array($value) || is_object($value)) {
            $value = json_encode($value, JSON_UNESCAPED_UNICODE);
        }
        return $redis->lPush($key, $value);
    }

    /**
     * 列表右端推入元素
     * @param string $key 键名
     * @param mixed $value 值
     * @return int 列表长度
     */
    public static function rPush($key, $value)
    {
        $redis = self::getInstance();
        if (is_array($value) || is_object($value)) {
            $value = json_encode($value, JSON_UNESCAPED_UNICODE);
        }
        return $redis->rPush($key, $value);
    }

    /**
     * 列表左端弹出元素
     * @param string $key 键名
     * @return mixed
     */
    public static function lPop($key)
    {
        $redis = self::getInstance();
        return $redis->lPop($key);
    }

    /**
     * 列表右端弹出元素
     * @param string $key 键名
     * @return mixed
     */
    public static function rPop($key)
    {
        $redis = self::getInstance();
        return $redis->rPop($key);
    }

    /**
     * 获取列表长度
     * @param string $key 键名
     * @return int
     */
    public static function lLen($key)
    {
        $redis = self::getInstance();
        return $redis->lLen($key);
    }

    /**
     * 获取列表指定范围的元素
     * @param string $key 键名
     * @param int $start 起始位置
     * @param int $end 结束位置
     * @return array
     */
    public static function lRange($key, $start = 0, $end = -1)
    {
        $redis = self::getInstance();
        return $redis->lRange($key, $start, $end);
    }

    /**
     * 集合添加元素
     * @param string $key 键名
     * @param mixed $value 值
     * @return int 添加的元素数量
     */
    public static function sAdd($key, $value)
    {
        $redis = self::getInstance();
        if (is_array($value)) {
            return call_user_func_array([$redis, 'sAdd'], array_merge([$key], $value));
        } else {
            return $redis->sAdd($key, $value);
        }
    }

    /**
     * 集合移除元素
     * @param string $key 键名
     * @param mixed $value 值
     * @return int 移除的元素数量
     */
    public static function sRem($key, $value)
    {
        $redis = self::getInstance();
        if (is_array($value)) {
            return call_user_func_array([$redis, 'sRem'], array_merge([$key], $value));
        } else {
            return $redis->sRem($key, $value);
        }
    }

    /**
     * 获取集合所有成员
     * @param string $key 键名
     * @return array
     */
    public static function sMembers($key)
    {
        $redis = self::getInstance();
        return $redis->sMembers($key);
    }

    /**
     * 判断元素是否在集合中
     * @param string $key 键名
     * @param mixed $value 值
     * @return bool
     */
    public static function sIsMember($key, $value)
    {
        $redis = self::getInstance();
        return $redis->sIsMember($key, $value);
    }

    /**
     * 获取集合成员数量
     * @param string $key 键名
     * @return int
     */
    public static function sCard($key)
    {
        $redis = self::getInstance();
        return $redis->sCard($key);
    }

    /**
     * 有序集合添加成员
     * @param string $key 键名
     * @param float $score 分数
     * @param mixed $value 值
     * @return int 添加的成员数量
     */
    public static function zAdd($key, $score, $value)
    {
        $redis = self::getInstance();
        return $redis->zAdd($key, $score, $value);
    }

    /**
     * 有序集合移除成员
     * @param string $key 键名
     * @param mixed $value 值
     * @return int 移除的成员数量
     */
    public static function zRem($key, $value)
    {
        $redis = self::getInstance();
        if (is_array($value)) {
            return call_user_func_array([$redis, 'zRem'], array_merge([$key], $value));
        } else {
            return $redis->zRem($key, $value);
        }
    }

    /**
     * 获取有序集合指定范围的成员（按分数排序）
     * @param string $key 键名
     * @param int $start 起始位置
     * @param int $end 结束位置
     * @param bool $withScores 是否返回分数
     * @return array
     */
    public static function zRange($key, $start = 0, $end = -1, $withScores = false)
    {
        $redis = self::getInstance();
        return $redis->zRange($key, $start, $end, $withScores);
    }

    /**
     * 获取有序集合指定范围的成员（按分数倒序）
     * @param string $key 键名
     * @param int $start 起始位置
     * @param int $end 结束位置
     * @param bool $withScores 是否返回分数
     * @return array
     */
    public static function zRevRange($key, $start = 0, $end = -1, $withScores = false)
    {
        $redis = self::getInstance();
        return $redis->zRevRange($key, $start, $end, $withScores);
    }

    /**
     * 获取有序集合成员数量
     * @param string $key 键名
     * @return int
     */
    public static function zCard($key)
    {
        $redis = self::getInstance();
        return $redis->zCard($key);
    }

    /**
     * 获取有序集合成员的分数
     * @param string $key 键名
     * @param mixed $value 值
     * @return float|false
     */
    public static function zScore($key, $value)
    {
        $redis = self::getInstance();
        return $redis->zScore($key, $value);
    }

    /**
     * 搜索匹配的键
     * @param string $pattern 匹配模式，如 'user:*'
     * @return array
     */
    public static function keys($pattern)
    {
        $redis = self::getInstance();
        return $redis->keys($pattern);
    }

    /**
     * 清空当前数据库
     * @return bool
     */
    public static function flushDb()
    {
        $redis = self::getInstance();
        return $redis->flushDB();
    }

    /**
     * 清空所有数据库
     * @return bool
     */
    public static function flushAll()
    {
        $redis = self::getInstance();
        return $redis->flushAll();
    }

    /**
     * 获取Redis原生实例，用于调用其他未封装的方法
     * @return \Redis
     */
    public static function handler()
    {
        return self::getInstance();
    }

    /**
     * 关闭Redis连接
     */
    public static function close()
    {
        if (self::$instance !== null) {
            self::$instance->close();
            self::$instance = null;
        }
    }

    /**
     * 重置Redis实例和配置（用于重新加载配置）
     */
    public static function reset()
    {
        self::close();
        self::$options = null;
    }
}

