# Contributing to Claude Dev Toolkit

感谢您考虑为 Claude Dev Toolkit 做出贡献！

## 如何贡献

### 报告 Bug

如果您发现 bug，请创建一个 Issue，包含：

- 详细的 bug 描述
- 重现步骤
- 预期行为
- 实际行为
- 您的环境（操作系统、Claude Code 版本等）

### 建议新功能

如果您有新功能的想法：

1. 先在 Issue 中讨论您的想法
2. 等待维护者反馈
3. 获得批准后再开始开发

### 提交代码

1. **Fork 仓库**
   ```bash
   git clone https://github.com/你的用户名/claude-dev-toolkit.git
   cd claude-dev-toolkit
   ```

2. **创建特性分支**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **进行修改**
   - 保持代码风格一致
   - 添加必要的文档
   - 确保所有示例能正常工作

4. **提交改动**
   ```bash
   git add .
   git commit -m "feat: 简短描述你的改动"
   ```

   提交信息格式：
   - `feat:` 新功能
   - `fix:` Bug 修复
   - `docs:` 文档更新
   - `refactor:` 代码重构
   - `test:` 测试相关

5. **推送到 GitHub**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **创建 Pull Request**
   - 清晰描述您的改动
   - 关联相关的 Issue
   - 等待审核

### 改进文档

文档改进非常欢迎！

- 修正拼写错误
- 改进示例
- 添加更多使用场景
- 翻译文档

### 开发 Skills

如果您想贡献新的 Skill：

1. 在 `toolkit/skills/` 创建新的 `.md` 文件
2. 遵循现有 Skills 的格式
3. 确保 Skill 遵循"省 Token"的原则
4. 提供使用示例
5. 更新相关文档

### Skill 模板

```markdown
---
name: your-skill-name
description: 简短描述（一句话）
---

你是一个 XXX 助手，专注于 XXX。

## 任务
用户会 XXX，你需要：
1. XXX
2. XXX

## 原则
- ❌ 不要 XXX
- ✅ 要 XXX

## 示例
\```
用户: XXX

你的流程:
1. XXX
2. XXX
\```

## 输出格式
\```
XXX
\```

开始任务！
```

## 代码审查标准

我们期望：

- ✅ 清晰的代码和注释
- ✅ 遵循现有的文件结构
- ✅ Token 优化的设计
- ✅ 实用性优先
- ✅ 完整的文档

## 问题？

有任何问题，请在 Issue 中提问，或通过 Discussions 讨论。

感谢您的贡献！ 🎉
