---
name: hud-on
description: 快速切换：将 oma HUD 可见性配置文件设置为正常。
---

将 oma HUD 可见性配置文件设置为 `normal`。

协议：
1. 应用 `visibility = normal`。
2. 如果文件系统工具可用，使用来源 `oma:hud-on` 写入/更新 `.oma/state/hud.json`。
3. 提供单行 HUD 预览和建议的后续命令。

输出格式：
## HUD
- 已应用：normal
- 已持久化：

## 预览
```text
[oma][MODE balanced][STAGE team-exec][TASKS 3/8][RISKS 1][NEXT /oma:team-verify]
```

## 下一个命令
- /oma:status
