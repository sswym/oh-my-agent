---
name: memory
description: 使用 MEMORY.md 索引 + 模块化规则包管理项目内存。
---

运行 oma 内存管理工作流。

用户上下文：
$ARGUMENTS

目标：
1. 将 `MEMORY.md` 保持在短索引（仅高信号）。
2. 将详细笔记移至 `.oma/memory/` 下的主题文件。
3. 在 `.oma/rules/` 下维护带有 frontmatter 的模块化规则包：
   - `description`
   - `globs`（可选）
   - `alwaysApply`（可选）
4. 根据任务和接触的路径解析活动规则。
5. 返回内存更新操作和后续操作检查。

输出格式：
## 内存审计
- 索引健康状况：
- 主题覆盖：
- 过时项目：

## 活动规则
1. ...
2. ...

## 更新计划
1. ...
2. ...
3. ...
