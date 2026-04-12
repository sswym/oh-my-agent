---
name: hooks-init
description: 初始化 oma 钩子脚手架和默认事件策略文件。
---

初始化 oma 钩子。

任务上下文：
$ARGUMENTS

引导协议：
1. 创建带有确定性事件通道的默认钩子配置文件（`balanced`）。
2. 如果文件系统工具可用，创建/更新：
   - `.oma/state/hooks.json`
   - `.oma/hooks/README.md`
   - `.oma/hooks/plugins/safety.md`
   - `.oma/hooks/plugins/quality.md`
   - `.oma/hooks/plugins/optimization.md`
3. 为运行时适配器记录插件契约：
   - `onHookEvent(event, sdk)`
   - `event` 信封：`event`、`source`、`session_id`、`task_id`、`metadata`
   - `sdk` 能力：`log`、`state.get`、`state.set`、可选的运行时桥接方法
4. 添加默认护栏：
   - 工作会话的副作用钩子关闭
   - 非关键通道的失败开放（`P2-optimization`）
   - 明确安全违规的失败关闭（`P0-safety`）
5. 建议使用 `/oma:hooks-validate` 进行立即验证。

输出格式：
## 钩子引导
- 状态：
- 配置文件：
- 已初始化文件：

## 默认事件矩阵
| 事件 | 通道 | 已启用 | 副作用 |
| --- | --- | --- | --- |

## 契约说明
- ...

## 下一个命令
- /oma:hooks-validate
