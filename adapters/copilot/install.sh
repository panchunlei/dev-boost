#!/bin/bash

# GitHub Copilot 适配器安装脚本

set -e

echo "🎯 开始安装 Token Saver for GitHub Copilot..."
echo ""

# 检查是否在项目目录
if [ ! -d ".git" ]; then
    echo "⚠️  警告: 当前目录不是 Git 仓库根目录"
    read -p "是否继续安装？(y/n) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# 创建 .github 目录
echo "📁 创建 .github 目录..."
mkdir -p .github

# 复制 copilot-instructions.md
echo "📄 安装 copilot-instructions.md..."
if [ -f ".github/copilot-instructions.md" ]; then
    echo "   copilot-instructions.md 已存在，备份为 copilot-instructions.md.backup"
    cp .github/copilot-instructions.md .github/copilot-instructions.md.backup
fi

cp "$SCRIPT_DIR/.github/copilot-instructions.md" .github/copilot-instructions.md

echo "✅ copilot-instructions.md 已安装"
echo ""

# 询问是否配置 VS Code
read -p "是否配置 VS Code 设置？(y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    mkdir -p .vscode

    if [ -f ".vscode/settings.json" ]; then
        echo "   .vscode/settings.json 已存在，请手动添加以下配置："
        echo ""
        echo '   "github.copilot.chat.codeGeneration.instructions": ['
        echo '     {'
        echo '       "text": "Follow token optimization principles from .github/copilot-instructions.md"'
        echo '     }'
        echo '   ]'
        echo ""
    else
        cat > .vscode/settings.json << 'EOF'
{
  "github.copilot.chat.codeGeneration.instructions": [
    {
      "text": "Follow token optimization principles from .github/copilot-instructions.md"
    }
  ]
}
EOF
        echo "✅ .vscode/settings.json 已创建"
    fi
fi

echo ""
echo "✅ 安装完成！"
echo ""
echo "📚 使用方法："
echo ""
echo "在 VS Code 的 Copilot Chat 中："
echo ""
echo "  快速扫描："
echo "  @workspace Quick scan controller/: list files, identify core, brief summary"
echo ""
echo "  代码审查："
echo "  @workspace Review auth.go:50-150: security, performance, errors. Top 3 only."
echo ""
echo "  调试问题："
echo "  @workspace Debug payment issue: progressive approach, read 1-2 files at a time"
echo ""
echo "  最小测试："
echo "  @workspace Minimal tests for UpdateUser: 2-3 cases, normal + error"
echo ""
echo "  部署检查："
echo "  @workspace Pre-deploy check: no debug, build OK, tests pass, config correct"
echo ""
echo "📖 完整文档: adapters/copilot/README.md"
echo ""
