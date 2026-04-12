---
name : "team"
description : "在子智能体之间协调完整的 oma 阶段管道，用于复杂交付（plan -> prd -> exec -> verify -> fix）。"
---

## 目的

对于受益于基于角色委派的复杂工作，使用此技能。

## 触发条件

- 任务跨越架构、实现和验证
- 需要多个里程碑
- 用户请求协调的多智能体执行

## 工作流程

1. 与 `oma-planner` 和 `oma-architect` 一起运行 `team-plan`。
2. 与 `oma-product` 一起运行 `team-prd` 以锁定验收标准。
3. 与 `oma-executor` 一起运行 `team-exec`。
4. 与 `oma-reviewer` 和 `oma-verifier` 一起运行 `team-verify`。
5. 如果验证失败，与 `oma-debugger` 和 `oma-executor` 一起运行 `team-fix`。
6. 重复步骤 3-5 直到验收通过或阻塞问题明确。
7. 将所有阶段输出合并为一个状态报告。

## 输出模板

```markdown
## 团队计划
- ...

## 阶段日志
- team-plan: ...
- team-prd: ...
- team-exec: ...
- team-verify: ...
- team-fix: ...

## 最终结果
- ...

## 开放风险
- ...
```

## 注意事项

- 保持交接简短且结构化。
- 避免在不同智能体之间同时进行重复的文件编辑。
