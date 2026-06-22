#!/bin/bash

# Cursor 适配器安装脚本

set -e

echo "🎯 开始安装 Token Saver for Cursor..."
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

# 复制 .cursorrules
echo "📄 安装 .cursorrules..."
if [ -f ".cursorrules" ]; then
    echo "   .cursorrules 已存在，备份为 .cursorrules.backup"
    cp .cursorrules .cursorrules.backup
fi

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
cp "$SCRIPT_DIR/.cursorrules" .cursorrules

echo "✅ .cursorrules 已安装"
echo ""

# 创建提示词目录（可选）
read -p "是否创建提示词模板目录？(y/n) " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    mkdir -p .cursor/prompts
    echo "📁 .cursor/prompts 目录已创建"
    echo "   你可以在这里添加自定义提示词模板"
fi

echo ""
echo "✅ 安装完成！"
echo ""
echo "📚 使用方法："
echo ""
echo "在 Cursor 对话中："
echo "  • \"Follow the Quick Scan skill to scan controller/\""
echo "  • \"按照 Focused Review 原则审查 auth.go:50-100\""
echo "  • \"Use Smart Debug approach to troubleshoot payment issue\""
echo ""
echo "或直接自然语言："
echo "  • \"快速扫描 controller/，只列结构不读文件\""
echo "  • \"审查 auth.go 的 50-100 行，只说 3 个关键问题\""
echo ""
echo "📖 完整文档: $(dirname "$SCRIPT_DIR")/adapters/cursor/README.md"
echo ""
