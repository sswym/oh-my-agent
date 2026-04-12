---
name: ralph
description: 运行严格的质量门控编排（Ralph 模式）并带有强制验证门控。
---

运行 oma `ralph` 模式。

目标：
$ARGUMENTS

Ralph 协议：
1. 强制执行完整的分阶段管道：`team-plan -> team-prd -> team-exec -> team-verify -> team-fix`。
2. 从不跳过 `team-verify`。
3. 如果验证失败，运行 `team-fix` 然后返回到 `team-verify`。
4. 不要在没有所有验收标准的通过证据的情况下声明完成。
5. 明确升级未解决的阻塞。

模式姿态：
- 优先规划/审查深度。
- 倾向于保守、可逆的决策。
- 保持最终输出以发布为导向。

输出格式：
## 模式
- ralph

## 门控状态
| 门控 | 状态 | 证据 |
| --- | --- | --- |
| team-plan | ... | ... |
| team-prd | ... | ... |
| team-exec | ... | ... |
| team-verify | ... | ... |
| team-fix | ... | ... |

## 未解决风险
- ...

## 发布决策
- 就绪 / 未就绪
