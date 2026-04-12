#!/bin/bash

# oh-my-agent (oma) 安装脚本
# 支持: --claude (Claude Code 插件), --global (~/.iflow), --local (./.iflow)

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ============================================================================
# 工具函数
# ============================================================================

info()  { echo -e "${BLUE}$*${NC}"; }
ok()    { echo -e "${GREEN}✓ $*${NC}"; }
warn()  { echo -e "${YELLOW}$*${NC}"; }
err()   { echo -e "${RED}✗ $*${NC}"; }

# ============================================================================
# 依赖检查与安装
# ============================================================================

check_and_install_bun() {
  info "检查 bun..."
  if command -v bun &>/dev/null; then
    ok "bun 已安装: $(bun --version)"
    return 0
  fi

  warn "bun 未安装，正在使用 npm 全局安装..."
  if ! command -v npm &>/dev/null; then
    err "npm 未安装，无法安装 bun"
    return 1
  fi

  npm install -g bun
  if command -v bun &>/dev/null; then
    ok "bun 安装成功: $(bun --version)"
  else
    err "bun 安装失败"
    return 1
  fi
}

install_formatter() {
  local tool=$1
  local language=$2

  info "安装 $tool ($language)..."
  case "$tool" in
    black)
      if command -v pip3 &>/dev/null; then pip3 install black
      elif command -v pip &>/dev/null; then pip install black
      else err "未找到 pip/pip3，无法安装 black"; return 1; fi
      ;;
    shfmt)
      if command -v go &>/dev/null; then go install mvdan.cc/sh/v3/cmd/shfmt@latest
      else err "未找到 go，无法安装 shfmt"; return 1; fi
      ;;
    gofmt)
      if command -v go &>/dev/null; then warn "gofmt 随 Go 安装，已在系统中"; return 0
      else warn "未检测到 Go，请安装: https://golang.org/dl/"; return 1; fi
      ;;
    rustfmt)
      if command -v rustup &>/dev/null; then rustup component add rustfmt
      else warn "未检测到 Rust 开发环境，跳过 rustfmt"; return 1; fi
      ;;
  esac

  if command -v "$tool" &>/dev/null; then ok "$tool 安装成功"
  else err "$tool 安装失败"; return 1; fi
}

check_and_install_formatters() {
  local tools=("black:Python" "shfmt:Shell" "gofmt:Go" "rustfmt:Rust")
  local missing=()

  info "检查格式化工具..."
  for tool_info in "${tools[@]}"; do
    IFS=':' read -r tool lang <<< "$tool_info"
    if command -v "$tool" &>/dev/null; then
      ok "$tool ($lang) 已安装"
    else
      warn "$tool ($lang) 未安装"
      missing+=("$tool:$lang")
    fi
  done

  [ ${#missing[@]} -eq 0 ] && { ok "所有格式化工具已安装"; return 0; }

  echo ""
  warn "以下格式化工具未安装:"
  for i in "${!missing[@]}"; do
    IFS=':' read -r tool lang <<< "${missing[$i]}"
    echo "  $((i + 1)). $tool ($lang)"
  done

  echo ""
  info "是否要安装? (编号用空格分隔, 'all' 全部安装, 'n' 跳过)"
  read -rp "选择: " choice

  [[ "$choice" =~ ^[Nn]$ ]] && { warn "跳过格式化工具安装"; return 0; }

  if [[ "$choice" == "all" ]]; then
    for tool_info in "${missing[@]}"; do
      IFS=':' read -r tool lang <<< "$tool_info"
      install_formatter "$tool" "$lang"
    done
  else
    for num in $choice; do
      if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le ${#missing[@]} ]; then
        IFS=':' read -r tool lang <<< "${missing[$((num - 1))]}"
        install_formatter "$tool" "$lang"
      else
        err "无效选择: $num"
      fi
    done
  fi
}

# ============================================================================
# 安装: Claude Code 插件 (--claude)
# ============================================================================

install_claude() {
  local dest="$HOME/.claude/plugins/oh-my-agent"

  info "安装为 Claude Code 插件..."

  mkdir -p "$dest"

  # 复制核心目录
  for dir in agents context script skills hooks .claude-plugin; do
    [ -d "$SCRIPT_DIR/$dir" ] && cp -r "$SCRIPT_DIR/$dir" "$dest/"
  done

  # commands-md → commands (Claude Code 使用 MD 格式命令)
  # 扁平化：将 commands-md/oma/*.md 直接拷贝到 commands/*.md
  # 避免嵌套导致命令名变成 oh-my-agent:oma:xxx 而非 oh-my-agent:xxx
  if [ -d "$SCRIPT_DIR/commands-md" ]; then
    rm -rf "$dest/commands"
    mkdir -p "$dest/commands"
    # 查找所有子目录中的 .md 文件并扁平化拷贝
    for cmdfile in "$SCRIPT_DIR/commands-md"/**/*.md "$SCRIPT_DIR/commands-md"/*.md; do
      [ -f "$cmdfile" ] && cp "$cmdfile" "$dest/commands/"
    done
  fi

  # 复制 CLAUDE.md
  [ -f "$SCRIPT_DIR/CLAUDE.md" ] && cp "$SCRIPT_DIR/CLAUDE.md" "$dest/"

  ok "Claude Code 插件安装成功"
  echo "  安装位置: $dest"
}

# ============================================================================
# 安装: iFlow (--global / --local)
# ============================================================================

install_iflow() {
  local install_type=$1
  local base_dir

  if [ "$install_type" = "global" ]; then
    base_dir="$HOME/.iflow"
  else
    base_dir="$SCRIPT_DIR/.iflow"
  fi

  info "开始 iFlow ${install_type} 安装到 $base_dir"

  # 1. 依赖
  check_and_install_bun || { err "bun 安装失败，终止"; exit 1; }
  check_and_install_formatters

  # 2. 复制核心目录
  for dir in agents context script skills; do
    if [ -d "$SCRIPT_DIR/$dir" ]; then
      mkdir -p "$base_dir/$dir"
      cp -r "$SCRIPT_DIR/$dir"/* "$base_dir/$dir/" 2>/dev/null || true
      ok "复制 $dir"
    fi
  done

  # 3. commands-toml → commands (iFlow 使用 TOML 格式命令)
  if [ -d "$SCRIPT_DIR/commands-toml" ]; then
    mkdir -p "$base_dir/commands"
    rm -rf "$base_dir/commands"/*
    cp -r "$SCRIPT_DIR/commands-toml"/* "$base_dir/commands/" 2>/dev/null || true
    ok "复制 commands (TOML)"
  fi

  # 4. 更新 settings.json (写入 hooks)
  local settings="$base_dir/settings.json"
  if [ ! -f "$settings" ]; then
    echo '{}' > "$settings"
  fi

  if grep -q '"hooks"' "$settings" 2>/dev/null; then
    warn "settings.json 已包含 hooks 配置，跳过"
  else
    local hooks_json='{"hooks":{"SessionStart":[{"matcher":"startup|resume","hooks":[{"type":"command","command":"bash script/state-utils.sh init"}]}],"PostToolUse":[{"matcher":"Edit|MultiEdit|Write","hooks":[{"type":"command","command":"bash script/auto-format.sh"}]}]}}'

    if command -v jq &>/dev/null; then
      local tmp=$(mktemp)
      jq --argjson h "$hooks_json" '. * $h' "$settings" > "$tmp" && mv "$tmp" "$settings"
      ok "已更新 settings.json (hooks)"
    else
      warn "未安装 jq，请手动将以下内容合并到 $settings:"
      echo "$hooks_json" | python3 -m json.tool 2>/dev/null || echo "$hooks_json"
    fi
  fi

  ok "iFlow ${install_type} 安装完成"
  echo "  安装位置: $base_dir"
}

# ============================================================================
# 卸载
# ============================================================================

uninstall() {
  local targets=()

  [ -d "$HOME/.claude/plugins/oh-my-agent" ] && targets+=("claude:$HOME/.claude/plugins/oh-my-agent")
  [ -d "$HOME/.iflow" ] && targets+=("global:$HOME/.iflow")
  [ -d "$SCRIPT_DIR/.iflow" ] && targets+=("local:$SCRIPT_DIR/.iflow")

  if [ ${#targets[@]} -eq 0 ]; then
    warn "未找到任何已安装的 oh-my-agent"
    return 0
  fi

  echo "已安装的目标:"
  echo ""
  for i in "${!targets[@]}"; do
    IFS=':' read -r name path <<< "${targets[$i]}"
    echo "  $((i + 1)). [$name] $path"
  done
  echo ""
  info "选择要卸载的目标 (编号用空格分隔, 'all' 全部卸载, 'n' 取消)"
  read -rp "选择: " choice

  [[ "$choice" =~ ^[Nn]$ ]] && { warn "已取消"; return 0; }

  local to_remove=()
  if [[ "$choice" == "all" ]]; then
    to_remove=("${targets[@]}")
  else
    for num in $choice; do
      if [[ "$num" =~ ^[0-9]+$ ]] && [ "$num" -ge 1 ] && [ "$num" -le ${#targets[@]} ]; then
        to_remove+=("${targets[$((num - 1))]}")
      else
        err "无效选择: $num"
      fi
    done
  fi

  for entry in "${to_remove[@]}"; do
    IFS=':' read -r name path <<< "$entry"
    rm -rf "$path"
    ok "已卸载 [$name]: $path"
  done
}

# ============================================================================
# 帮助与参数解析
# ============================================================================

show_help() {
  cat <<EOF
oh-my-agent (oma) 安装脚本

用法:
    bash install.sh [选项]

选项:
    -c, --claude      安装为 Claude Code 插件 (~/.claude/plugins/oh-my-agent)
                      使用 commands-md → commands
    -g, --global      全局安装到 ~/.iflow
                      使用 commands-toml → commands
    -l, --local       本地安装到 ./.iflow
                      使用 commands-toml → commands
    -u, --uninstall   卸载已安装的 oh-my-agent
    -h, --help        显示帮助

示例:
    bash install.sh --claude      # Claude Code 插件 (MD 命令)
    bash install.sh --global      # 全局 iFlow (TOML 命令)
    bash install.sh --local       # 本地 iFlow (TOML 命令)
    bash install.sh --uninstall   # 交互式选择要卸载的目标
EOF
}

# --- 入口 ---

if [ $# -eq 0 ]; then
  show_help
  exit 0
fi

case "$1" in
  -c|--claude)
    # 检查 Claude Code 必需目录
    for dir in commands-md agents skills script; do
      if [ ! -d "$SCRIPT_DIR/$dir" ]; then
        err "目录 $dir 不存在"
        exit 1
      fi
    done
    check_and_install_formatters
    install_claude
    ;;
  -g|--global)
    install_iflow "global"
    ;;
  -l|--local)
    install_iflow "local"
    ;;
  -u|--uninstall)
    uninstall
    ;;
  -h|--help)
    show_help
    ;;
  *)
    err "未知选项 '$1'"
    show_help
    exit 1
    ;;
esac
