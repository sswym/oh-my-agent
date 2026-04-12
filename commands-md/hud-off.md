---
name: hud-off
description: 快速切换：将 oma HUD 可见性配置文件设置为隐藏。
---

将 oma HUD 可见性配置文件设置为 `hidden`。

协议：
1. 应用 `visibility = hidden`。
2. 如果文件系统工具可用，使用来源 `oma:hud-off` 写入/更新 `.oma/state/hud.json`。
3. 确认未来的 `/oma:status` 调用应避免可视化 HUD 代码块。

输出格式：
## HUD
- 已应用：hidden
- 已持久化：

## 效果
- `/oma:status` 应该返回没有 HUD 代码块的纯文本部分。

## 下一个命令
- /oma:status
