# Cursor 适配器

Cursor 通过 `.cursorrules` 文件和提示词完全兼容本工具包。

## 🎯 安装方式

### 自动安装脚本

```bash
cd your-project
bash path/to/claude-dev-toolkit/adapters/cursor/install.sh
```

### 手动安装

1. **创建 .cursorrules 文件**
   ```bash
   cp path/to/claude-dev-toolkit/adapters/cursor/.cursorrules .
   ```

2. **（可选）复制提示词模板**
   ```bash
   mkdir -p .cursor/prompts
   cp adapters/cursor/prompts/* .cursor/prompts/
   ```

---

## 📋 .cursorrules 配置

工具包会自动创建 `.cursorrules` 文件，内容包含核心原则：

```markdown
# Token 优化规则

## 核心原则
1. 延迟按需加载 - 只读必要文件
2. 极简输出 - 3-5 条关键建议
3. 智能路径过滤 - 忽略 node_modules, vendor, .git
4. 智能路由 - 简单任务快速，复杂任务深入

## 排除目录
- node_modules/
- vendor/
- .git/
- dist/
- build/

## 工作流程

### Quick Scan（快速扫描）
只列出文件结构，不读取内容：
- 使用 ls -lh 列出文件
- 识别核心文件（按文件名和大小）
- 给出 1-2 句总结
- 建议下一步操作

### Focused Review（聚焦审查）
只审查指定范围：
- 明确要审查的文件和行号
- 关注：安全性、性能、错误处理
- 输出 3-5 条关键建议
- 不要列举所有细节

### Minimal Test（最小化测试）
只测试变更部分：
- 2-3 个核心测试用例
- 正常路径 + 异常情况
- 不追求 100% 覆盖率

### Smart Debug（智能调试）
渐进式排查：
1. 先检查日志和错误信息
2. 然后检查最近修改的代码
3. 再检查配置和环境
4. 每次只读 1-2 个文件

### Deploy Checklist（部署检查）
快速检查关键项：
- 代码质量（无 debug 代码）
- 编译构建（成功）
- 测试（核心功能通过）
- 配置（环境变量正确）
```

---

## 🎨 使用方式

### 方式 1：直接引用规则

在 Cursor 对话中：

```
按照 .cursorrules 的 Quick Scan 原则，快速扫描 controller/ 目录
```

### 方式 2：使用提示词模板

```
@quick-scan controller/

@focused-review controller/auth.go:50-150

@smart-debug "支付回调验签失败"
```

### 方式 3：自然语言（推荐）

```
快速扫描 controller/ 目录，只列出结构，不读文件

审查 auth.go 的 50-150 行，只告诉我 3 个最关键的问题

调试支付回调问题，先看日志，再逐步排查
```

---

## 📁 目录结构

```
your-project/
├── .cursorrules              # Cursor 规则文件（核心）
├── .cursor/                  # 可选
│   └── prompts/              # 提示词模板
│       ├── quick-scan.md
│       ├── focused-review.md
│       └── ...
└── dev-toolkit/              # 工具包副本（参考）
```

---

## 💡 最佳实践

### 1. 自定义 .cursorrules

根据项目调整规则：

```markdown
# 在 .cursorrules 中添加项目特定信息

## 项目上下文
- 技术栈: Go + React
- 核心模块: controller/, model/, service/

## 编码规范
- 错误处理: 必须检查 err
- 日志: 使用 log.Info/Error
- API: 统一返回 {success, message, data}

## 常见任务
- 添加 API: controller → router → 业务逻辑
- 渠道功能: model/channel.go
```

### 2. 结合 Cursor 特性

```bash
# 使用 @codebase 搜索
@codebase 找到所有处理支付的代码

# 使用 @file 指定文件
@file:controller/payment.go 按照 focused-review 原则审查这个文件

# 使用 @folder 指定目录
@folder:middleware 按照 quick-scan 原则扫描这个目录
```

### 3. 工作流示例

```bash
# 新功能开发
第一步: "@folder:controller 快速扫描，只列结构"
第二步: 开发功能...
第三步: "@file:new-feature.go 审查，只说 3 个关键问题"
第四步: "最小化测试，只测核心逻辑"
```

---

## 🔧 高级技巧

### 多文件审查

```
按照 focused-review 原则，依次审查这些文件：
1. controller/payment.go:100-200
2. model/transaction.go:50-150
3. service/wechat.go:80-180

每个文件只告诉我最关键的 3 个问题
```

### 增量审查

```
第一问: 审查 auth.go 的 1-100 行
第二问: 继续 100-200 行（Cursor 会复用上下文）
第三问: 继续 200-300 行
```

### 对比分析

```
对比 old-implementation.go 和 new-implementation.go，
只告诉我主要差异和潜在风险（3 条以内）
```

---

## 📊 效果对比

| 任务 | 不用 .cursorrules | 用 .cursorrules | 节省 |
|------|------------------|----------------|------|
| 扫描目录 | 8K Token | 400 | 95% |
| 审查代码 | 12K | 1.8K | 85% |
| 调试问题 | 18K | 3.5K | 81% |

---

## ⚠️ 注意事项

1. **.cursorrules 格式**
   - 使用 Markdown 格式
   - 规则要清晰简洁
   - 定期更新和优化

2. **上下文管理**
   - Cursor 会自动加载 .cursorrules
   - 每个对话都会应用规则
   - 可以在对话中覆盖规则

3. **提示词优先级**
   - 直接提示词 > .cursorrules
   - 可以临时偏离规则

---

## 🆘 故障排查

### 规则不生效

1. 检查 `.cursorrules` 文件是否在项目根目录
2. 重启 Cursor
3. 在对话中明确引用规则

### Token 消耗还是高

1. 确认是否明确引用了规则
2. 检查提问是否具体（指定文件和行号）
3. 避免 "@codebase" 全局搜索

### Cursor 理解错误

1. 提问时明确说明要遵循哪个原则
2. 使用更具体的指令
3. 参考提示词模板

---

## 📖 相关文档

- [核心原则](../shared/CORE_PRINCIPLES.md)
- [完整使用指南](../../docs/zh/README.md)
- [最佳实践](../../docs/zh/BEST_PRACTICES.md)
- [Cursor 官方文档](https://cursor.sh/docs)
