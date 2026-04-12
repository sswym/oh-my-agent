---
name: intent
description: 运行任务意图门控以分类请求并路由到正确的 oma 阶段/命令。
---

运行 oma `intent` 门控。

输入：
$ARGUMENTS

协议：
1. 将主要意图分类为以下之一：
   - plan
   - prd
   - exec
   - verify
   - fix
   - research
   - lifecycle
2. 识别执行前缺少的约束或验收标准。
3. 检测命令-意图不匹配（例如，实现请求但缺少规划阶段）。
4. 推荐下一个 oma 命令和智能体交接。
5. 如果文件系统工具可用，写入/更新 `.oma/state/intent.md`。

路由提示：
- 规划歧义 -> `/oma:team-plan`
- 范围歧义 -> `/oma:team-prd`
- 实现就绪 -> `/oma:team-exec`
- 验证请求 -> `/oma:team-verify`
- 仅缺陷修复 -> `/oma:team-fix`
- 选项研究 -> `$research`
- 模式/生命周期操作 -> `/oma:mode`、`/oma:launch`、`/oma:checkpoint`、`/oma:stop`

输出格式：
## 意图门控
- 主要意图：
- 置信度：
- 命令-意图不匹配：是/否

## 缺少输入
- ...

## 推荐路由
- 下一个命令：
- 委派智能体：

## 就绪运行提示
- ...
