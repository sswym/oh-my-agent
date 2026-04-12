---
name: team-fix
description: 阶段 5/5：仅修复已验证的问题，然后准备下一次验证过程。
---

运行 oma `team-fix`。

任务：
$ARGUMENTS

协议：
1. 消费来自 `team-verify` 的修复待办列表。
2. 将根因分析委派给 `oma-debugger`。
3. 将补丁委派给 `oma-executor`，使用最小差异。
4. 确认哪些问题已解决，哪些仍然开放。
5. 为下一次 `team-verify` 返回明确的交接。

输出格式：
## 阶段
- team-fix

## 已处理问题
| 问题 | 根因 | 修复 | 状态 |
| --- | --- | --- | --- |

## 剩余问题
- ...

## 下次验证范围
- ...
