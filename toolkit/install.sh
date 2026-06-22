#!/bin/bash

# 开发者效率工具包 - 快速安装脚本
# 使用方法: bash install.sh

set -e

echo "🚀 开始安装开发者效率工具包..."
echo ""

# 检查 .claude 目录是否存在
if [ ! -d ".claude" ]; then
    echo "⚠️  .claude 目录不存在，正在创建..."
    mkdir -p .claude 2>/dev/null || echo "   无法创建 .claude 目录，请手动创建"
fi

# 复制项目上下文
echo "📄 安装项目上下文..."
if [ -d ".claude" ]; then
    cp dev-toolkit/CLAUDE.md .claude/CLAUDE.md 2>/dev/null && echo "   ✅ CLAUDE.md 已安装" || echo "   ⚠️  请手动复制 dev-toolkit/CLAUDE.md 到 .claude/"
else
    echo "   ⚠️  请手动复制 dev-toolkit/CLAUDE.md 到 .claude/"
fi

# 复制配置文件
echo "⚙️  安装配置文件..."
if [ -d ".claude" ]; then
    if [ -f ".claude/settings.json" ]; then
        echo "   settings.json 已存在，备份为 settings.json.backup"
        cp .claude/settings.json .claude/settings.json.backup 2>/dev/null || true
    fi
    cp dev-toolkit/settings.json .claude/settings.json 2>/dev/null && echo "   ✅ settings.json 已安装" || echo "   ⚠️  请手动复制"
fi

echo ""
echo "⚠️  注意: Skills 需要手动安装"
echo ""
echo "📋 手动安装 Skills 的步骤："
echo "   1. 在 Claude Code 中打开设置"
echo "   2. 找到 Skills 管理"
echo "   3. 点击 '导入 Skill'"
echo "   4. 选择 dev-toolkit/skills/ 下的 .md 文件"
echo ""
echo "   或者直接复制 skills/*.md 到 .claude/skills/ 目录（如果可访问）"
echo ""
echo "✅ 基础配置完成！"
echo ""
echo "📚 将要安装的 Skills："
echo "   • quick-scan.md        - 快速扫描项目结构"
echo "   • focused-review.md    - 聚焦代码审查"
echo "   • minimal-test.md      - 最小化测试"
echo "   • smart-debug.md       - 智能调试"
echo "   • deploy-checklist.md  - 部署检查清单"
echo ""
echo "💡 快速开始："
echo "   方式1: 手动导入 Skills 后，输入 /quick-scan controller/"
echo "   方式2: 直接按照 dev-toolkit/README.md 的工作流程使用"
echo ""
echo "📖 完整文档: dev-toolkit/README.md"
echo "🎯 快速参考: dev-toolkit/QUICK_REFERENCE.md"
echo ""
