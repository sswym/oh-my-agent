---
name: status
description: 使用 HUD 风格的可视化状态、管道阶段、风险和后续操作总结仓库进度。
---

为当前项目创建带有可视化 HUD 快照的 oma 状态报告。

用户上下文：
$ARGUMENTS

检查清单：
1. 检查当前仓库状态和已更改的文件。
2. 从上下文或 `.oma/state/mode.json`（如果可用）中检测活动模式（`balanced/speed/deep/autopilot/ralph/ultrawork`）。
3. 从 `.oma/state/hud.json`（如果可用）中检测 HUD 可见性配置文件（`normal`、`compact`、`hidden`）。
4. 按管道阶段（`team-plan`、`team-prd`、`team-exec`、`team-verify`、`team-fix`）总结已完成工作与剩余工作。
5. 识别阻塞问题和风险区域。
6. 提出接下来的 1-3 个具体操作。

HUD 策略：
- `normal`：包括完整的 HUD 行加上完整的快照/风险/操作部分。
- `compact`：包括单行 HUD 加上简洁的项目符号。
- `hidden`：跳过可视化 HUD 代码块，仅提供纯文本部分。

如果未找到 HUD 配置文件，默认为 `normal`。

输出格式：
## HUD
- 可见性：
```text
[oma][MODE <mode>][STAGE <stage>][TASKS <done>/<total>][RISKS <count>][NEXT <next-command>]
```
（如果可见性为 `hidden`，打印 `- 已禁用（隐藏配置文件）` 并省略代码块。）

## 快照
- 活动模式：
- 管道阶段：
- 目标：
- 进度：
- 未完成工作：

## 风险
- ...

## 后续操作
1. ...
2. ...
3. ...
