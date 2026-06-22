# 适配器索引

本工具包为不同的 AI 编程工具提供了专门的适配器。

## 🔧 支持的工具

| AI 工具 | 兼容性 | 适配器目录 | 安装方式 |
|---------|-------|-----------|---------|
| **Claude Code** | ⭐⭐⭐⭐⭐ | [claude-code/](claude-code/) | 原生支持，直接导入 Skills |
| **Cursor** | ⭐⭐⭐⭐⭐ | [cursor/](cursor/) | `.cursorrules` 文件 |
| **GitHub Copilot** | ⭐⭐⭐⭐ | [copilot/](copilot/) | `.github/copilot-instructions.md` |
| **OpenAI Codex/API** | ⭐⭐⭐⭐ | [codex/](codex/) | Python SDK |
| **Codeium** | ⭐⭐⭐⭐ | [codeium/](codeium/) | 提示词方式 |

---

## 🚀 快速选择

### 你使用的是？

**Claude Code** → 使用 [claude-code](claude-code/) 适配器
- 最佳体验，原生支持
- 可直接导入 Skills

**Cursor** → 使用 [cursor](cursor/) 适配器  
- 通过 `.cursorrules` 配置
- 完全兼容

**VS Code + GitHub Copilot** → 使用 [copilot](copilot/) 适配器
- 通过 `.github/copilot-instructions.md` 配置
- 使用 `@workspace` 指令

**直接调用 OpenAI API** → 使用 [codex](codex/) 适配器
- Python SDK 封装
- 适合自动化脚本

**Codeium** → 使用 [codeium](codeium/) 适配器
- 提示词模板
- 手动引用原则

---

## 📦 核心原则（所有工具共享）

所有适配器都基于这 4 个核心原则：

1. **延迟按需加载** - 只读必要文件，节省 90%+ Token
2. **极简输出约束** - 3-5 条关键建议，提升 50%+ 效率
3. **智能路径过滤** - 自动忽略 node_modules、vendor 等
4. **智能模型路由** - 简单任务快速，复杂任务深入

详见：[shared/CORE_PRINCIPLES.md](shared/CORE_PRINCIPLES.md)

---

## 🎨 5 个核心 Skills

所有适配器都实现了这 5 个 Skills：

| Skill | 用途 | Token 消耗 |
|-------|------|-----------|
| **Quick Scan** | 快速扫描项目结构 | ~300 |
| **Focused Review** | 聚焦代码审查 | ~1,500 |
| **Minimal Test** | 最小化测试 | ~2,000 |
| **Smart Debug** | 智能调试 | ~3,000 |
| **Deploy Checklist** | 部署检查 | ~1,500 |

---

## 📊 效果对比

### 不同工具的 Token 节省

| 工具 | 不用工具包 | 用工具包 | 节省比例 |
|------|-----------|---------|---------|
| Claude Code | 15K | 2K | **87%** |
| Cursor | 12K | 1.8K | **85%** |
| Copilot | 10K | 2K | **80%** |
| Codex API | 20K | 3.5K | **82%** |

---

## 🎯 选择建议

### 个人开发者
- **首选**: Claude Code（体验最好）
- **备选**: Cursor（配置简单）

### 团队协作
- **首选**: Cursor（`.cursorrules` 可提交到 Git）
- **备选**: Copilot（VS Code 生态）

### 自动化脚本
- **首选**: OpenAI Codex API（Python SDK）
- **备选**: 任何支持 API 的工具

### 预算有限
- **首选**: Cursor 或 Copilot（按月付费）
- **备选**: Claude Code（按 Token 付费但省钱）

---

## 📖 详细文档

每个适配器都有完整的文档：

- **安装指南** - 如何安装和配置
- **使用示例** - 5 个 Skills 的使用方法
- **最佳实践** - 省 Token 的技巧
- **故障排查** - 常见问题解决

---

## 🔄 快速迁移

### 从 Claude Code 到 Cursor
```bash
cd your-project
bash adapters/cursor/install.sh
```

### 从 Cursor 到 Copilot
```bash
cd your-project
bash adapters/copilot/install.sh
```

### 从任何工具到 API
```bash
cd your-project
pip install openai
cp -r adapters/codex ./token-saver
```

---

## 💡 混合使用

你可以同时使用多个适配器：

```bash
# 开发时用 Claude Code（体验好）
/quick-scan controller/

# CI/CD 用 Codex API（自动化）
python scripts/auto_review.py

# 团队规范用 Cursor（.cursorrules 提交到 Git）
git add .cursorrules
```

---

## 🆘 需要帮助？

1. 查看对应适配器的 README
2. 查看 [核心原则](shared/CORE_PRINCIPLES.md)
3. 查看 [完整使用指南](../docs/zh/README.md)
4. 在 GitHub 提 Issue

---

## 🎉 开始使用

选择你使用的工具，进入对应的适配器目录，按照 README 安装即可！

**祝你编程愉快，Token 省到飞起！** 🚀
