---
name: approval
description: 检查或设置 oma 批准姿态（suggest、auto、full-auto）用于自主工作流控制。
---

运行 oma 批准姿态管理器。

输入：
$ARGUMENTS

协议：
1. 解析请求的批准姿态。
2. 支持的值：
   - `suggest`（默认）：建议操作并要求对副作用进行明确批准
   - `auto`：自动批准低风险的常规操作，将高风险操作升级以供批准
   - `full-auto`：在无需常规确认的情况下继续，但仍会升级破坏性/高风险操作
3. 如果未提供值，从 `.oma/state/approval.json` 显示当前姿态（如果可用）。
4. 按姿态应用护栏：
   - 破坏性操作检查
   - 秘密/凭据处理检查
   - 生产影响确认检查
5. 如果文件系统工具可用，写入/更新 `.oma/state/approval.json`。
6. 澄清边界：这设置了 oma 策略姿态，不会直接重新配置 iFLOW CLI 运行时批准标志。

建议的 `approval.json` 格式：
{
  "mode": "suggest|auto|full-auto",
  "side_effect_policy": "confirm|risk-based|autonomous-with-guardrails",
  "high_risk_requires_confirmation": true,
  "updated_at": "<ISO-8601>",
  "source": "oma:approval"
}

输出格式：
## 批准状态
- 当前：
- 请求：
- 已应用：
- 已持久化：

## 护栏策略
| 操作类别 | suggest | auto | full-auto |
| --- | --- | --- | --- |

## 下一个命令
- ...
