# sysevt

Watches macOS application terminations and runs a command when a listed bundle ID quits.

## Usage

```
sysevt --bundle <bundleID>... -- <command> [args...]
```

Example: print `hit` when TextEdit quits.

```
sysevt --bundle com.apple.TextEdit -- /bin/echo hit
```

## Build and Test

```
swift test --enable-code-coverage
swift build -c release
```

Output: `.build/release/sysevt`.

## Requirements

- Must run inside the user's GUI login session, otherwise no notifications arrive
- Must not run inside a sandbox that blocks system notifications
- No extra system permissions or root required

## Logs

JSON lines on stdout with fields `timeUnixNano`, `time` (RFC 9557), `body`, `attributes`.

| body | Meaning |
|---|---|
| `watcher.started` | Started; `attributes.bundles` lists watched bundles |
| `app.terminated` | A watched application quit |
| `command.exited` | Command finished; `attributes.status` is the exit code |
| `command.failed` | Command could not be launched |

## Layout

| Path | Responsibility |
|---|---|
| `Sources/SysEvtCore/Options.swift` | Argument parsing |
| `Sources/SysEvtCore/Dispatcher.swift` | Bundle ID filtering and command triggering |
| `Sources/SysEvtCore/Log.swift` | Log record format |
| `Sources/sysevt/main.swift` | NSWorkspace observer and process launch |
| `Tests/SysEvtCoreTests/` | Unit tests |
