# sysevt

监听 macOS 应用退出，命中指定 bundle ID 时执行命令。

## 用法

```
sysevt --bundle <bundleID>... -- <命令> [参数...]
```

示例：TextEdit 退出时输出 hit。

```
sysevt --bundle com.apple.TextEdit -- /bin/echo hit
```

## 构建与测试

```
swift test --enable-code-coverage
swift build -c release
```

产物：`.build/release/sysevt`。

## 运行要求

- 须运行在用户图形会话中，否则收不到通知
- 不能运行在屏蔽系统通知的沙箱中
- 无需额外系统授权或 root

## 日志

stdout 输出 JSON 行，字段：`timeUnixNano`、`time`（RFC 9557）、`body`、`attributes`。

| body | 含义 |
|---|---|
| `watcher.started` | 启动，`attributes.bundles` 为监听列表 |
| `app.terminated` | 命中应用退出 |
| `command.exited` | 命令结束，`attributes.status` 为退出码 |
| `command.failed` | 命令无法启动 |

## 结构

| 路径 | 职责 |
|---|---|
| `Sources/SysEvtCore/Options.swift` | 参数解析 |
| `Sources/SysEvtCore/Dispatcher.swift` | 按 bundle ID 过滤并触发命令 |
| `Sources/SysEvtCore/Log.swift` | 日志记录格式 |
| `Sources/sysevt/main.swift` | NSWorkspace 监听与进程启动 |
| `Tests/SysEvtCoreTests/` | 单元测试 |
