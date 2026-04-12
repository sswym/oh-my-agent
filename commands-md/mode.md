---
name: mode
description: 检查或设置 oma 操作模式/配置文件（balanced、speed、deep、autopilot、ralph、ultrawork）。
---

运行 oma 模式管理器。

输入：
$ARGUMENTS

模式行为：
1. 如果未提供模式，显示当前模式和配置文件表。
2. 如果提供了模式，验证以下选项：
   - `balanced`
   - `speed`
   - `deep`
   - `autopilot`
   - `ralph`
   - `ultrawork`
3. 生成规划深度、执行速度和验证严格性的配置文件设置。
4. 如果文件系统工具可用，写入/更新 `.oma/state/mode.json`。

建议的 `mode.json` 格式：
{
  "mode": "<selected>",
  "planning_model": "glm-5",
  "execution_model": "glm-4.7",
  "verification_strictness": "normal|high",
  "max_autonomous_cycles": 5
}

输出格式：
## 模式状态
- 当前：
- 请求：
- 已应用：

## 配置文件设置
| 设置 | 值 |
| --- | --- |

## 建议的下一个命令
- ...
