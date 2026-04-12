---
name: hooks
description: 检查或配置 oma 钩子管道配置文件、触发器和安全策略。
---

运行 oma 钩子管道管理器。

输入：
$ARGUMENTS

协议：
1. 解析请求的操作：
   - `status`
   - `on` / `off`
   - `profile <strict|balanced|fast>`
   - `events`
2. 管理原生事件触发器：
   - `session-start`
   - `stage-transition`
   - `pre-verify`
   - `post-verify`
   - `checkpoint-save`
   - `blocker-raised`
   - `session-stop`
3. 管理派生信号（可选、状态驱动）：
   - `context-drift`
   - `risk-spike`
   - `loop-stall`
   - `token-burst`
   - `blocker-repeat`
4. 构建确定性执行通道：
   - `P0-safety`（权限/风险护栏）
   - `P1-quality`（测试/文档/验收检查）
   - `P2-optimization`（上下文压缩/性能提示）
5. 强制执行效率控制：
   - 每个事件的幂等键
   - 重复触发器的去抖动窗口
   - 每个通道的超时预算
   - 重复失败后的冷却
6. 强制执行团队安全：在委托的子智能体轮次中必须禁用副作用钩子，除非用户明确允许。
7. 如果文件系统工具可用，写入/更新 `.oma/state/hooks.json`。

建议的 `hooks.json` 格式：
{
  "enabled": true,
  "profile": "balanced",
  "native_events": ["session-start", "stage-transition", "pre-verify", "post-verify", "checkpoint-save", "blocker-raised", "session-stop"],
  "derived_signals": {
    "context-drift": true,
    "risk-spike": true,
    "loop-stall": true,
    "token-burst": false,
    "blocker-repeat": true
  },
  "lanes": {
    "P0-safety": { "timeout_ms": 400, "debounce_ms": 0 },
    "P1-quality": { "timeout_ms": 800, "debounce_ms": 200 },
    "P2-optimization": { "timeout_ms": 600, "debounce_ms": 500 }
  },
  "team_safety": {
    "disable_side_effects_for_worker_sessions": true
  },
  "updated_at": "<ISO-8601>",
  "source": "oma:hooks"
}

输出格式：
## 钩子状态
- 请求：
- 已应用：
- 已启用：
- 配置文件：
- 已持久化：

## 活动通道
| 通道 | 目的 | 超时 | 去抖动 |
| --- | --- | --- | --- |

## 触发器矩阵
| 触发器 | 已启用 | 通道 | 说明 |
| --- | --- | --- | --- |

## 下一个命令
- ...
