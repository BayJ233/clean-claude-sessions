#!/bin/bash

set -e

REPO_URL="https://github.com/BayJ233/clean-claude-sessions.git"
INSTALL_DIR="$HOME/.claude/commands/clean-claude-sessions"

echo "🧹 Clean Claude Sessions - 安装脚本"
echo ""

# 检查是否已存在
if [ -d "$INSTALL_DIR" ]; then
    echo "⚠️ 检测到已安装，执行更新..."
    cd "$INSTALL_DIR"
    git pull origin main
    echo "✅ 更新完成！"
else
    echo "📥 正在安装..."
    git clone "$REPO_URL" "$INSTALL_DIR"
    echo "✅ 安装完成！"
fi

echo ""
echo "🎉 现在你可以使用以下命令："
echo "   /sessions                - 列出所有项目及其会话统计"
echo "   /clean-sessions-dry-run  - 预览要清理的空会话"
echo "   /clean-sessions          - 执行清理"
echo ""
echo "💡 提示：重启 Claude Code 或在当前会话运行 /reload 以加载新命令"
