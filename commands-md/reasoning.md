---
name: reasoning
description: 检查或设置 oma 推理努力配置文件（low、medium、high、xhigh）以进行深度/成本控制。
---

运行 oma 推理努力管理器。

输入：
$ARGUMENTS

协议：
1. 解析请求的努力值。
2. 支持的值：
   - `low`
   - `medium`
   - `high`
   - `xhigh`
3. 如果未提供值，从 `.oma/state/reasoning.json` 显示当前配置文件（如果可用）。
4. 将努力映射到 oma 姿态：
   - 规划深度
   - 验证严格性
   - 预期延迟/令牌成本
5. 如果文件系统工具可用，写入/更新 `.oma/state/reasoning.json`。
6. 澄清边界：此配置文件控制 oma 编排行为和建议，而不是直接控制 iFLOW CLI 运行时标志。

建议的 `reasoning.json` 格式：
{
  "effort": "low|medium|high|xhigh",
  "planning_depth": "minimal|balanced|deep|maximum",
  "verification_strictness": "light|normal|high|very-high",
  "updated_at": "<ISO-8601>",
  "source": "oma:reasoning"
}

输出格式：
## 推理状态
- 当前：
- 请求：
- 已应用：
- 已持久化：

## 努力矩阵
| 努力 | 规划深度 | 验证 | 成本/延迟 |
| --- | --- | --- | --- |

## 推荐路由
1. ...
2. ...
