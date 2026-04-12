---
name: autopilot
description: 运行自主分阶段执行循环，直到验收通过或遇到阻塞。
---

运行 oma `autopilot` 模式。

目标：
$ARGUMENTS

自动执行协议：
1. 从 `team-plan` 和 `team-prd` 开始。
2. 执行 `team-exec -> team-verify -> team-fix` 的迭代循环。
3. 在每个循环后，评估完成标准和阻塞状态。
4. 当所有验收标准通过、被阻塞或达到最大循环次数时停止。
5. 最大循环次数：从 `.oma/state/config.json` 读取（`loopLimits.autopilot` 或 `loopLimits.default`），如果未配置则回退到 5。

状态处理：
- 如果文件系统工具可用，更新 `.oma/state/workflow.md` 和 `.oma/state/checkpoint.md`。
- 在状态摘要中包含模式和循环计数。

输出格式：
## 模式
- autopilot
- 最大循环次数：

## 循环板
| 循环 | 阶段结果 | 剩余待办 | 阻塞 |
| --- | --- | --- | --- |

## 完成状态
- 完成标准：
- 状态：

## 后续操作
- ...
