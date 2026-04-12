---
name: hud
description: 检查或切换 oma HUD 可见性配置文件（normal、compact、hidden）以进行可视化状态渲染。
---

运行 oma HUD 配置文件管理器。

输入：
$ARGUMENTS

协议：
1. 解析请求的 HUD 配置文件。
2. 支持的值：
   - `on` 或 `normal`
   - `compact`
   - `off` 或 `hidden`
3. 如果未提供值，显示当前 HUD 配置文件和针对此任务的推荐配置文件。
4. 如果文件系统工具可用，写入/更新 `.oma/state/hud.json`。
5. 澄清能力边界：iFLOW 扩展无法直接修补终端状态栏钩子，因此此配置文件控制 `/oma:status` 如何渲染可视化摘要。

建议的 `hud.json` 格式：
{
  "visibility": "normal|compact|hidden",
  "updated_at": "<ISO-8601>",
  "source": "oma:hud"
}

输出格式：
## HUD 配置文件
- 请求：
- 已应用：
- 已持久化：

## HUD 预览
```text
[oma][MODE balanced][STAGE team-exec][TASKS 3/8][RISKS 1][NEXT /oma:team-verify]
```

## 说明
- ...

## 下一个命令
- ...
