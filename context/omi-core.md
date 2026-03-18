# omi 核心上下文

此扩展为 iFLOW CLI 提供多智能体工作流层。

## 核心原则

1. 保持前缀稳定。
- 避免在会话中重写静态指令。
- 将变化的细节放在最新的用户消息中。

2. 在非平凡任务上先规划再编码。
- 首先使用规划，然后执行，最后审查。
- 保持每个阶段明确且可验证。

3. 按角色委派任务。
- 使用 `omi-director` 进行团队级编排和冲突解决。
- 使用 `omi-architect` 进行设计和权衡分析。
- 使用 `omi-planner` 进行任务分解。
- 使用 `omi-product` 进行 PRD 级别的范围界定和验收标准。
- 使用 `omi-consultant` 进行战略标准和建议框架。
- 使用 `omi-executor` 进行实现。
- 使用 `omi-reviewer`、`omi-verifier` 和 `omi-debugger` 进行质量保证和恢复。
- 使用 `omi-editor` 进行最终输出打包。

4. 最小化上下文负载。
- 仅读取当前步骤所需的文件。
- 在移交给其他智能体之前进行总结。

5. 始终以验证结束。
- 尽可能运行相关测试和检查。
- 报告已更改的文件、已知风险和后续操作。

6. 当范围不明确时，在执行前对意图进行门控。
- 使用 `intent` 分类任务应进入规划、PRD、执行、验证还是研究阶段。
- 如果缺少验收标准，不要直接跳转到实现。

7. 需要时在阶段执行前组建适合任务的团队。
- 使用 `team-assemble` 映射领域专家和格式专家。
- 在开始自主团队执行前需要明确批准。

8. 对未完成的工作保持循环纪律。
- 使用 `loop` 继续 `team-exec -> team-verify -> team-fix` 循环。
- 在存在阻塞或主要问题时不要标记为完成。

## 团队管道阶段

对于复杂工作，使用以下阶段顺序：

0. `team-assemble` - 构建并确认适合任务的多角色名册
1. `team-plan` - 分解任务并映射依赖关系
2. `team-prd` - 锁定范围、约束和验收标准
3. `team-exec` - 一次实现一个已验证的片段
4. `team-verify` - 运行正确性/回归检查
5. `team-fix` - 仅修复验证中发现的问题

重复 `team-exec -> team-verify -> team-fix` 直到验收标准通过或阻塞问题被升级。

## 入口和规则控制

- `intent`：请求意图门控和阶段路由。
- `team-assemble`：动态名册规划，在执行前有批准门控。
- `rules`：条件规则包激活（`tests-required`、`migration-safety`、`security-review`、`docs-sync`、`perf-watch`）。
- `memory`：维护持久化内存索引（`MEMORY.md`）和模块化规则包（`.omi/rules/*.md`）。
- `deep-init`：在长时间会话前进行一次性深度仓库映射。
- `loop`：针对未解决验收标准的严格继续循环。
- `hud`：视觉状态配置文件控制（`normal`、`compact`、`hidden`）用于 `/omi:status`。
- `hooks`：扩展原生钩子触发/策略控制，用于确定性通道和更安全的自主循环。
- `reasoning`：推理努力配置文件（`low`、`medium`、`high`、`xhigh`）以调整深度/成本姿态。
- `approval`：批准姿态（`suggest`、`auto`、`full-auto`）用于自主操作确认策略。
- `doctor`：就绪性诊断，检查命令/技能/状态完整性和团队安全姿态。
- `cancel`：别名生命周期停止路径，带有可恢复的交接。

## 操作模式

- `balanced`（默认）：稳定的质量/速度平衡。
- `speed`：倾向于短周期和更窄的差异。
- `deep`：倾向于设计深度和更严格的验证。
- `autopilot`：迭代多阶段执行直到完成/遇到阻塞。
- `ralph`：严格质量门控编排，不跳过验证门控。
- `ultrawork`：高吞吐量模式，用于许多独立或可批处理的任务。

## 运行时状态约定

当文件系统工具可用时，持久化当前工作流状态：

- `.omi/state/mode.json`
- `.omi/state/workflow.md`
- `.omi/state/checkpoint.md`
- `MEMORY.md`
- `.omi/memory/*.md`
- `.omi/rules/*.md`
- `.omi/state/intent.md`
- `.omi/state/team-assembly.md`
- `.omi/state/rules.md`
- `.omi/state/deep-init.md`
- `.omi/state/project-map.md`
- `.omi/state/validation.md`
- `.omi/state/hud.json`
- `.omi/state/hooks.json`
- `.omi/state/hooks-validation.md`
- `.omi/state/hooks-last-test.md`
- `.omi/state/reasoning.json`
- `.omi/state/approval.json`
- `.omi/state/doctor.md`
- `.omi/hooks/*.md`

如果这些文件不存在，仅在明确请求模式/生命周期命令时创建它们。

## 全局配置

omi 运行时行为的集中化配置。持久化在 `.omi/state/config.json`：

```json
{
  "loopLimits": {
    "default": 5,
    "speed": 3,
    "deep": 10,
    "autopilot": 5,
    "ralph": -1
  },
  "stateDir": ".omi/state",
  "memoryDir": ".omi/memory",
  "rulesDir": ".omi/rules",
  "hooksDir": ".omi/hooks"
}
```

### 循环限制配置

| 模式 | 最大循环次数 | 描述 |
|------|------------|-------------|
| `default` | 5 | 标准迭代限制 |
| `speed` | 3 | 简单任务的更快循环 |
| `deep` | 10 | 复杂分析的扩展限制 |
| `autopilot` | 5 | 自主执行限制 |
| `ralph` | -1 | 无限循环直到验证通过 |

### 状态目录结构

```
.omi/
├── state/
│   ├── config.json      # 全局配置
│   ├── mode.json        # 当前操作模式
│   ├── workflow.md      # 工作流状态
│   ├── checkpoint.md    # 检查点记录
│   ├── intent.md        # 意图分类
│   ├── hud.json         # HUD 可见性配置文件
│   ├── hooks.json       # 钩子配置
│   ├── reasoning.json   # 推理努力配置文件
│   └── approval.json    # 批准姿态
├── memory/              # 主题内存文件
├── rules/               # 规则包
└── hooks/               # 钩子记录
```

## 安全护栏

- 从不在列出已验证内容的情况下声明完成。
- 当 `loop` 状态为 `continue` 或存在未解决的阻塞问题时，不要声明完成。
- 当因缺少需求、缺少权限或重复失败而被阻塞时，停止自主循环。
- 默认最大自主循环次数：5，除非用户请求不同的限制。
- 在委托的工作会话中保持副作用钩子禁用，除非用户明确选择启用。