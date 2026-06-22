# GitHub Copilot Chat 适配器

GitHub Copilot Chat 通过 `@workspace` 指令和提示词模板兼容本工具包。

## 🎯 安装方式

### 自动安装

```bash
cd your-project
bash path/to/claude-dev-toolkit/adapters/copilot/install.sh
```

这会创建：
- `.github/copilot-instructions.md` - Copilot 指令文件
- `.vscode/settings.json` - VS Code 配置（可选）

---

## 📋 使用方式

### 方式 1：使用 @workspace

```
@workspace Follow the Quick Scan approach: 
scan controller/ directory, list structure only, don't read files
```

### 方式 2：引用指令文件

```
按照 .github/copilot-instructions.md 的 Quick Scan 原则，
快速扫描 controller/ 目录
```

### 方式 3：直接使用原则

```
快速扫描：
- 只用 ls 列出文件
- 不读取内容
- 识别核心文件
- 给出简短总结

扫描 controller/ 目录
```

---

## 🎨 Skills 使用示例

### Quick Scan（快速扫描）

```
@workspace Quick scan controller/:
- List files with ls -lh
- Don't read content
- Identify 3-5 core files
- Summarize in 1-2 sentences
```

### Focused Review（聚焦审查）

```
@workspace Review controller/auth.go lines 50-150:
- Focus on security, performance, error handling
- Give me top 3 critical issues only
- Brief suggestions for each
```

### Minimal Test（最小化测试）

```
@workspace Create minimal tests for UpdateUser function:
- 2-3 core test cases
- Normal + error scenarios
- Don't aim for 100% coverage
```

### Smart Debug（智能调试）

```
@workspace Debug payment callback issue:
Error: "signature mismatch"

Progressive approach:
1. Check logs first
2. Then check recent changes
3. Then check config
Read 1-2 files at a time
```

### Deploy Checklist（部署检查）

```
@workspace Quick pre-deployment check:
- No debug code (grep console.log, fmt.Println)
- Build succeeds
- Core tests pass
- Config correct

Fast pass/fail for each
```

---

## 📁 目录结构

```
your-project/
├── .github/
│   └── copilot-instructions.md   # Copilot 指令（核心）
├── .vscode/
│   └── settings.json              # VS Code 配置（可选）
└── dev-toolkit/                   # 工具包副本（参考）
```

---

## 💡 最佳实践

### 1. 自定义指令文件

编辑 `.github/copilot-instructions.md`：

```markdown
# Token Optimization Instructions

## Project Context
- Tech stack: Go + React
- Core modules: controller/, model/, service/

## Coding Standards
- Error handling: Always check err
- Logging: Use log.Info/Error
- API: Return {success, message, data}

## Skills (省 Token 的工作模式)

### Quick Scan
[原则说明]

### Focused Review
[原则说明]
```

### 2. 结合 VS Code 快捷方式

在 `.vscode/settings.json` 中：

```json
{
  "github.copilot.chat.codeGeneration.instructions": [
    {
      "text": "Follow token optimization principles from .github/copilot-instructions.md"
    }
  ]
}
```

### 3. 使用 Participants

```
@workspace /scan controller/

@workspace /review controller/auth.go:50-150

@workspace /debug "payment callback issue"
```

---

## 🔧 高级技巧

### 多步骤任务

```
@workspace Follow this workflow:
1. Quick scan middleware/ (list only)
2. Then review middleware/auth.go:50-150 (top 3 issues)
3. Then suggest minimal tests

Use token-efficient approach for each step
```

### 增量分析

```
第一步: @workspace Quick scan controller/
第二步: Based on scan, review controller/payment.go (critical issues only)
第三步: Suggest 2-3 minimal tests for payment logic
```

### 对比审查

```
@workspace Compare old-auth.go and new-auth.go:
- List only main differences
- Flag potential risks (max 3)
- Brief recommendation
```

---

## 📊 效果对比

| 任务 | 不用指令 | 用指令 | 节省 |
|------|---------|-------|------|
| 扫描目录 | 6K Token | 450 | 92% |
| 审查代码 | 10K | 2K | 80% |
| 调试问题 | 15K | 4K | 73% |

---

## ⚠️ 注意事项

1. **@workspace 范围**
   - 会扫描整个工作区
   - 明确指定要分析的文件/目录
   - 使用排除模式

2. **上下文限制**
   - Copilot Chat 上下文较小
   - 更需要精确指定范围
   - 分步骤执行复杂任务

3. **指令优先级**
   - 直接提示 > .github/copilot-instructions.md
   - 可以临时覆盖指令

---

## 🆘 故障排查

### 指令不生效

1. 检查 `.github/copilot-instructions.md` 文件位置
2. 在提示词中明确引用文件
3. 重启 VS Code

### Token 消耗还是高

1. 始终使用 `@workspace` 限定范围
2. 明确指定文件和行号
3. 要求 "brief" 或 "top 3 only"

### Copilot 理解错误

1. 使用更具体的英文指令
2. 分解为多个小步骤
3. 参考提示词模板

---

## 📖 相关文档

- [核心原则](../shared/CORE_PRINCIPLES.md)
- [完整使用指南](../../docs/zh/README.md)
- [最佳实践](../../docs/zh/BEST_PRACTICES.md)
- [GitHub Copilot 文档](https://docs.github.com/copilot)

---

## 💡 提示词模板

### 模板 1：快速扫描
```
@workspace Quick scan {directory}:
List files (ls -lh), identify core files, brief summary
```

### 模板 2：代码审查
```
@workspace Review {file}:{lines}:
Security, performance, errors. Top 3 issues only.
```

### 模板 3：最小测试
```
@workspace Minimal tests for {function}:
2-3 cases, normal + error, don't aim for 100%
```

### 模板 4：智能调试
```
@workspace Debug {issue}:
Progressive: logs → recent changes → config
Read 1-2 files at a time
```

### 模板 5：部署检查
```
@workspace Pre-deploy check:
No debug code, build OK, tests pass, config correct
Fast pass/fail
```
