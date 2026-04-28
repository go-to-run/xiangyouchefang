<?php
namespace app\common\library;

class FissionLog
{
    protected static $defaultChannel = 'withdraw'; // 默认目录名（可改）
    protected static $ext = 'log';

    /** 记录 info 级别日志 */
    public static function info($message, array $data = [], ?string $channel = null, ?string $fileBase = null)
    {
        self::writeLog('INFO', $message, $data, $channel, $fileBase);
    }

    /** 记录 error 级别日志 */
    public static function error($message, array $data = [], ?string $channel = null, ?string $fileBase = null)
    {
        self::writeLog('ERROR', $message, $data, $channel, $fileBase);
    }

    /** 记录纯文本日志（不带 data） */
    public static function message($level, $message, ?string $channel = null, ?string $fileBase = null)
    {
        self::writeLog($level, $message, [], $channel, $fileBase);
    }

    /** 修改默认目录（频道） */
    public static function setDefaultChannel(string $channel): void
    {
        self::$defaultChannel = $channel;
    }

    /** 核心写入 */
    protected static function writeLog(string $level, string $message, array $data = [], ?string $channel = null, ?string $fileBase = null): void
    {
        $time    = date('Y-m-d H:i:s');
        $month   = date('Y-m');                 // 按月分目录
        $channel = self::sanitize($channel ?: self::$defaultChannel);
        $fileBase = self::sanitize($fileBase ?: date('Y-m-d'));  // 默认按天命名

        $base = self::runtimePath() . 'log' . DIRECTORY_SEPARATOR . $channel . DIRECTORY_SEPARATOR . $month . DIRECTORY_SEPARATOR;
        if (!is_dir($base)) {
            @mkdir($base, 0755, true);
        }

        $logFile = $base . $fileBase . '.' . self::$ext;

        $line = sprintf("[%s] [%s] %s", $time, $level, (string)$message);
        if (!empty($data)) {
            $line .= ' ' . json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
        }
        $line .= PHP_EOL;

        @error_log($line, 3, $logFile);
    }

    /** 兼容获取 runtime 路径（TP5/TP6均可） */
    protected static function runtimePath(): string
    {
        if (function_exists('runtime_path')) {
            return rtrim(runtime_path(), DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
        }
        if (function_exists('app') && method_exists(app(), 'getRuntimePath')) {
            return rtrim(app()->getRuntimePath(), DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
        }
        // 兜底：项目根下 runtime/
        return rtrim(__DIR__ . '/../../../runtime/', DIRECTORY_SEPARATOR) . DIRECTORY_SEPARATOR;
    }

    /** 简单清理，防止奇怪字符进入路径 */
    protected static function sanitize(string $name): string
    {
        return preg_replace('/[^a-zA-Z0-9_\-\.]/', '_', $name);
    }
}
