# 🚀 Dev Boost

<div align="center">

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![License](https://img.shields.io/badge/license-MIT-green.svg)
![AI Tools](https://img.shields.io/badge/AI%20Tools-Claude%20%7C%20Cursor%20%7C%20Copilot%20%7C%20Codex-orange.svg)
![Efficiency](https://img.shields.io/badge/Efficiency-50--100%25%20faster-brightgreen.svg)

**为 AI 编程工具打造的智能开发加速器**

[English](#english) | [简体中文](#简体中文)

</div>

---

## 简体中文

### 📖 简介

Dev Boost 是一套专为 AI 编程工具设计的智能开发加速器。通过精心设计的 Skills 和工作流，帮助开发者**提升 50-100% 的开发效率**，**提升代码质量和标准化**，同时**节省 60-90% 的 Token 消耗**。

**核心理念适用于所有 AI 编程工具**：Claude Code、Cursor、GitHub Copilot、OpenAI Codex 等。

### ✨ 核心特性

- 🚀 **提升开发效率** - 50-100% 更快的开发速度
- 💎 **提升代码质量** - 标准化审查、测试、调试流程
- 🧠 **智能化工作流** - 5 个精心设计的 Skills（快速扫描、聚焦审查、最小化测试、智能调试、部署检查）
- 💰 **节省 Token 消耗** - 附带节省 60-90% Token

### 🎯 四大核心原则

- 🎯 **延迟按需加载** - 只读取必要的文件，避免全项目扫描
- 📝 **极简输出约束** - 固定输出格式，3-5 条关键建议
- 🚫 **智能路径过滤** - 自动忽略 node_modules、vendor 等无关目录
- 🧠 **智能模型路由** - 简单任务快速执行，复杂任务深度分析

### 🎁 包含内容

- **5 个智能 Skills**：快速扫描、聚焦审查、最小化测试、智能调试、部署检查
- **6 个工具适配器**：Claude Code、Cursor、GitHub Copilot、OpenAI Codex 等
- **项目配置模板**：优化 AI 理解项目上下文
- **完整使用文档**：快速上手 + 进阶技巧 + 最佳实践

### 📊 效果对比

| 任务类型 | 传统方式耗时 | Dev Boost 耗时 | 效率提升 | Token 节省 |
|---------|-------------|---------------|---------|----------|
| 了解项目结构 | 30 分钟 | 5 分钟 | **83%** | **95%** |
| 代码审查 | 45 分钟 | 15 分钟 | **67%** | **87%** |
| Bug 调试 | 60 分钟 | 20 分钟 | **67%** | **85%** |
| 编写测试 | 30 分钟 | 10 分钟 | **67%** | **80%** |

### 🚀 快速开始

#### 第一步：克隆仓库

```bash
git clone https://github.com/你的用户名/dev-boost.git
cd dev-boost
```

#### 第二步：选择适配器

根据你使用的 AI 工具选择对应的适配器：

| 你使用的工具 | 安装命令 | 说明 |
|-------------|---------|------|
| **Claude Code** | `cp -r toolkit your-project/dev-toolkit && bash your-project/dev-toolkit/install.sh` | 原生支持，最佳体验 |
| **Cursor** | `bash adapters/cursor/install.sh` | 自动配置 .cursorrules |
| **GitHub Copilot** | `bash adapters/copilot/install.sh` | 自动配置 copilot-instructions |
| **其他工具** | 查看 [adapters/README.md](adapters/README.md) | 提示词方式 |

#### 第三步：开始使用

**Claude Code**:
```bash
/quick-scan controller/
```

**Cursor / Copilot**:
```
按照 Quick Scan 原则快速扫描 controller/：
只列出结构，不读文件，识别核心文件
```

**详细文档**: [完整使用指南](docs/zh/README.md)

### 🔧 支持的 AI 工具

本工具包的**核心理念**（延迟加载、极简输出、路径过滤、智能路由）适用于所有 AI 编程助手：

| AI 工具 | 兼容性 | 使用方式 |
|---------|-------|---------|
| **Claude Code** | ⭐⭐⭐⭐⭐ | 原生支持，可直接导入 Skills |
| **Cursor** | ⭐⭐⭐⭐⭐ | 完全兼容，通过提示词或 `.cursorrules` |
| **Windsurf** | ⭐⭐⭐⭐⭐ | 完全兼容，通过提示词方式 |
| **GitHub Copilot Chat** | ⭐⭐⭐⭐ | 通过 `@workspace` + 提示词模板 |
| **OpenAI Codex / API** | ⭐⭐⭐⭐ | 将 Skills 作为 System Prompt 使用 |
| **Codeium** | ⭐⭐⭐⭐ | 通过提示词方式 |

<details>
<summary>💡 不同工具的使用示例</summary>

#### Claude Code
```bash
# 直接使用 Skills
/quick-scan controller/
```

#### Cursor / Windsurf
```
# 在对话中引用
按照以下原则快速扫描 controller/ 目录：
- 只列出文件结构，不读取内容
- 使用 ls/find 等轻量命令
- 识别核心文件并总结

[或者将 toolkit/skills/*.md 内容添加到 .cursorrules]
```

#### GitHub Copilot Chat
```
@workspace 请按照 token-saver 工具包的 quick-scan 原则扫描 controller/：
只列出结构，不读文件，识别核心文件
```

#### OpenAI Codex (API)
```python
import openai

# 将 Skill 作为 system prompt
with open('toolkit/skills/quick-scan.md', 'r') as f:
    skill = f.read()

response = openai.ChatCompletion.create(
    model="gpt-4",
    messages=[
        {"role": "system", "content": skill},
        {"role": "user", "content": "快速扫描 controller/ 目录"}
    ]
)
```

</details>

### 🎨 5 个核心 Skills

| Skill | 用途 | Token 消耗 |
|-------|------|-----------|
| **quick-scan** | 快速扫描项目结构 | ~300 |
| **focused-review** | 聚焦代码审查 | ~1,500 |
| **minimal-test** | 最小化测试 | ~2,000 |
| **smart-debug** | 智能调试 | ~3,000 |
| **deploy-checklist** | 部署检查 | ~1,500 |

### 📚 文档

- [完整使用指南](docs/zh/README.md)
- [快速参考卡片](docs/zh/QUICK_REFERENCE.md)
- [Skills 详解](docs/zh/SKILLS_GUIDE.md)
- [最佳实践](docs/zh/BEST_PRACTICES.md)

### 💡 使用示例

#### 场景 1：了解新项目

```bash
/quick-scan .
/quick-scan controller/
/focused-review controller/main.go:1-100
```

#### 场景 2：Bug 修复

```bash
/smart-debug "支付回调验签失败，错误：signature mismatch"
# AI 会渐进式排查，不会一次读所有代码
```

#### 场景 3：代码审查

```bash
/quick-scan middleware/
/focused-review middleware/auth.go:50-150
```

### 🤝 贡献

欢迎提交 Issue 和 Pull Request！

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交改动 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

### 📄 许可证

本项目采用 MIT 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情

### 🙏 致谢

- 感谢 [Anthropic](https://www.anthropic.com/) 提供 Claude AI
- 感谢所有贡献者和使用者的反馈

### 👨‍💻 作者

**潘春磊 (panchunlei)**  
[智扇AI](https://api.smartfankj.com/) - 专注于 AI 开发工具和解决方案

---

## English

### 📖 Introduction

Dev Boost is an intelligent development accelerator designed for AI coding tools. Through carefully designed Skills and workflows, it helps developers **boost development efficiency by 50-100%**, **improve code quality and standardization**, while **saving 60-90% token consumption**.

**Core principles work with all AI coding tools**: Claude Code, Cursor, GitHub Copilot, OpenAI Codex, and more.

### ✨ Core Features

- 🚀 **Boost Development Efficiency** - 50-100% faster coding speed
- 💎 **Improve Code Quality** - Standardized review, testing, and debugging processes
- 🧠 **Intelligent Workflows** - 5 carefully designed Skills (quick scan, focused review, minimal test, smart debug, deploy checklist)
- 💰 **Save Token Consumption** - Bonus: save 60-90% tokens

### 🎯 Four Core Principles

- 🎯 **Lazy Loading** - Read only necessary files, avoid full-project scanning
- 📝 **Minimal Output** - Fixed output format, 3-5 key suggestions
- 🚫 **Smart Path Filtering** - Automatically ignore node_modules, vendor, etc.
- 🧠 **Intelligent Model Routing** - Fast execution for simple tasks, deep analysis for complex ones

### 🎁 What's Included

- **5 Intelligent Skills**: Quick scan, focused review, minimal test, smart debug, deploy checklist
- **6 Tool Adapters**: Claude Code, Cursor, GitHub Copilot, OpenAI Codex, and more
- **Project Configuration Templates**: Optimize AI understanding of project context
- **Complete Documentation**: Quick start + advanced tips + best practices

### 📊 Performance Comparison

| Task Type | Traditional Time | Dev Boost Time | Efficiency Gain | Token Savings |
|-----------|-----------------|----------------|-----------------|---------------|
| Understand Structure | 30 min | 5 min | **83%** | **95%** |
| Code Review | 45 min | 15 min | **67%** | **87%** |
| Bug Debugging | 60 min | 20 min | **67%** | **85%** |
| Write Tests | 30 min | 10 min | **67%** | **80%** |

### 🚀 Quick Start

#### Step 1: Clone Repository

```bash
git clone https://github.com/your-username/dev-boost.git
cd dev-boost
```

#### Step 2: Choose Adapter

Select the adapter based on your AI tool:

| Your Tool | Installation Command | Description |
|-----------|---------------------|-------------|
| **Claude Code** | `cp -r toolkit your-project/dev-toolkit && bash your-project/dev-toolkit/install.sh` | Native support, best experience |
| **Cursor** | `bash adapters/cursor/install.sh` | Auto-configure .cursorrules |
| **GitHub Copilot** | `bash adapters/copilot/install.sh` | Auto-configure copilot-instructions |
| **Other Tools** | See [adapters/README.md](adapters/README.md) | Prompt-based approach |

#### Step 3: Start Using

**Claude Code**:
```bash
/quick-scan controller/
```

**Cursor / Copilot**:
```
Follow Quick Scan principles to scan controller/:
List structure only, don't read files, identify core files
```

**Full Guide**: [Complete Documentation](docs/zh/README.md)

### 🔧 Supported AI Tools

The **core principles** (lazy loading, minimal output, path filtering, intelligent routing) work with all AI coding assistants:

| AI Tool | Compatibility | Usage |
|---------|--------------|-------|
| **Claude Code** | ⭐⭐⭐⭐⭐ | Native support, import Skills directly |
| **Cursor** | ⭐⭐⭐⭐⭐ | Fully compatible, via prompts or `.cursorrules` |
| **Windsurf** | ⭐⭐⭐⭐⭐ | Fully compatible, via prompts |
| **GitHub Copilot Chat** | ⭐⭐⭐⭐ | Via `@workspace` + prompt templates |
| **OpenAI Codex / API** | ⭐⭐⭐⭐ | Use Skills as System Prompts |
| **Codeium** | ⭐⭐⭐⭐ | Via prompt approach |

<details>
<summary>💡 Usage examples for different tools</summary>

#### Claude Code
```bash
# Use Skills directly
/quick-scan controller/
```

#### Cursor / Windsurf
```
# Reference in chat
Follow these principles to quickly scan controller/:
- List file structure only, don't read content
- Use lightweight commands like ls/find
- Identify core files and summarize

[Or add toolkit/skills/*.md content to .cursorrules]
```

#### GitHub Copilot Chat
```
@workspace Follow the token-saver toolkit's quick-scan principles to scan controller/:
List structure only, don't read files, identify core files
```

#### OpenAI Codex (API)
```python
import openai

# Use Skill as system prompt
with open('toolkit/skills/quick-scan.md', 'r') as f:
    skill = f.read()

response = openai.ChatCompletion.create(
    model="gpt-4",
    messages=[
        {"role": "system", "content": skill},
        {"role": "user", "content": "Quickly scan controller/ directory"}
    ]
)
```

</details>

### 🎨 5 Core Skills

| Skill | Purpose | Token Cost |
|-------|---------|-----------|
| **quick-scan** | Quick project structure scan | ~300 |
| **focused-review** | Focused code review | ~1,500 |
| **minimal-test** | Minimal testing | ~2,000 |
| **smart-debug** | Smart debugging | ~3,000 |
| **deploy-checklist** | Deployment checklist | ~1,500 |

### 📚 Documentation

- [Complete Guide](docs/en/README.md)
- [Quick Reference](docs/en/QUICK_REFERENCE.md)
- [Skills Guide](docs/en/SKILLS_GUIDE.md)
- [Best Practices](docs/en/BEST_PRACTICES.md)

### 💡 Usage Examples

#### Scenario 1: Understanding New Project

```bash
/quick-scan .
/quick-scan controller/
/focused-review controller/main.go:1-100
```

#### Scenario 2: Bug Fixing

```bash
/smart-debug "Payment callback signature verification failed, error: signature mismatch"
# AI will troubleshoot progressively, not reading all code at once
```

#### Scenario 3: Code Review

```bash
/quick-scan middleware/
/focused-review middleware/auth.go:50-150
```

### 🤝 Contributing

Issues and Pull Requests are welcome!

1. Fork the repository
2. Create feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open Pull Request

### 📄 License

This project is licensed under the MIT License - see [LICENSE](LICENSE) file for details

### 🙏 Acknowledgments

- Thanks to [Anthropic](https://www.anthropic.com/) for providing Claude AI
- Thanks to all contributors and users for feedback

### 👨‍💻 Author

**Pan Chunlei (panchunlei)**  
[智扇AI (SmartFan AI)](https://api.smartfankj.com/) - Focused on AI development tools and solutions

---

<div align="center">

**⭐ 如果这个项目对你有帮助，请给个 Star！**

**⭐ If this project helps you, please give it a Star!**

</div>
