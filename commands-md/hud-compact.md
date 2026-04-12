---
name: hud-compact
description: 快速切换：将 oma HUD 可见性配置文件设置为紧凑模式。
---

将 oma HUD 可见性配置文件设置为 `compact`。

协议：
1. 应用 `visibility = compact`。
2. 如果文件系统工具可用，使用来源 `oma:hud-compact` 写入/更新 `.oma/state/hud.json`。
3. 提供单行紧凑 HUD 预览和建议的后续命令。

输出格式：
## HUD
- 已应用：compact
- 已持久化：

## 预览
```text
[oma][MODE balanced][STAGE team-exec][TASKS 3/8][NEXT /oma:team-verify]
```

## 下一个命令
- /oma:status
