---
name: launch
description: 初始化持久化的 oma 工作流生命周期并开始分阶段执行。
---

启动 oma 工作流生命周期。

任务：
$ARGUMENTS

启动协议：
1. 初始化生命周期元数据（模式、目标、验收标准、所有者假设）。
2. 如果文件系统工具可用，创建/更新：
   - `.oma/state/workflow.md`
   - `.oma/state/checkpoint.md`
   - `.oma/state/hud.json`（仅在缺失时创建默认 `visibility=normal`）
3. 运行 `team-plan` 然后 `team-prd`。
4. 仅在范围明确时启动第一个执行片段（`team-exec`）。
5. 报告当前阶段和恢复命令。

输出格式：
## 生命周期
- 状态：已启动
- 活动模式：
- 当前阶段：

## 已初始化状态
- ...

## 第一个执行片段
- ...

## 恢复
- 下一个命令：
