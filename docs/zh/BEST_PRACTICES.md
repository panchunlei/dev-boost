# 最佳实践

本文档包含使用 Claude Dev Toolkit 的最佳实践和进阶技巧。

---

## 📚 目录

1. [Token 优化策略](#token-优化策略)
2. [提问技巧](#提问技巧)
3. [工作流程](#工作流程)
4. [团队协作](#团队协作)
5. [常见陷阱](#常见陷阱)
6. [进阶技巧](#进阶技巧)

---

## Token 优化策略

### 核心原则

```
明确范围 + 渐进深入 + 复用上下文 = 节省 60-90% Token
```

### 1. 明确指定范围

#### ❌ 低效提问
```
"帮我优化这个项目"
"检查所有代码"
"写完整的测试"
"找出所有 bug"
```

**问题**：AI 会尝试读取整个项目，消耗大量 Token

#### ✅ 高效提问
```
/quick-scan controller/
/focused-review controller/channel.go:100-200
/minimal-test "修改了登录验证逻辑"
/smart-debug "支付回调返回 403"
```

**优势**：AI 只读取必要的文件和代码段

### 2. 渐进式深入

#### 三步策略

```bash
# 第一步：概览（300 Token）
/quick-scan middleware/

# 第二步：定位（500 Token）
grep -rn "AuthMiddleware" middleware/

# 第三步：深入（1500 Token）
/focused-review middleware/auth.go:50-150
```

**总消耗**: ~2,300 Token

**对比**：直接让 AI 分析整个 middleware/ 目录可能消耗 15,000+ Token

### 3. 复用对话上下文

#### 在同一对话中连续提问

```
你: /focused-review controller/user.go:1-100
AI: [审查结果，已加载 user.go 上下文]

你: 现在审查 150-250 行的注册函数
AI: [继续审查，不需要重新读取文件，节省 Token]

你: 这个函数有性能问题吗？
AI: [基于已加载的代码回答，几乎不消耗额外 Token]
```

**关键**：不要每个问题都开新对话

### 4. 使用行号和偏移量

```bash
# 只读取关键部分
Read controller/channel.go:100-200

# 使用 offset 和 limit
Read large_file.go offset=500 limit=100
```

### 5. 避免全项目扫描

#### ❌ 低效命令
```bash
grep -r "keyword" .
find . -name "*.go"
ls -R
```

**问题**：会扫描 node_modules、vendor、.git 等无关目录

#### ✅ 高效命令
```bash
grep -rn "keyword" --include="*.go" --exclude-dir={vendor,node_modules}
find . -name "*.go" -not -path "*/vendor/*"
ls controller/ middleware/ model/
```

---

## 提问技巧

### 1. 精确表达需求

#### ❌ 模糊提问
```
"这段代码有问题吗？"
"帮我优化一下"
"检查一下安全性"
```

#### ✅ 精确提问
```
"controller/wechat_pay.go:165 行的签名验证是否存在重放攻击风险？"
"middleware/auth.go 的 token 解析性能如何优化？当前每秒只能处理 500 请求"
"检查 model/user.go:50-80 的 SQL 查询是否存在注入风险"
```

### 2. 提供上下文

#### ❌ 缺少上下文
```
"这个 bug 怎么修？"
```

#### ✅ 完整上下文
```
"微信支付回调验签失败，错误信息：'signature mismatch'
日志显示：公钥格式错误
复现步骤：
1. 用户完成支付
2. 微信回调到 /api/wechat/callback
3. 验签失败，返回 400

相关代码在 controller/wechat_pay.go:150-200"
```

### 3. 分步骤提问

#### ❌ 一次问太多
```
"帮我实现用户注册、登录、忘记密码、邮箱验证、手机验证、OAuth 登录"
```

#### ✅ 分步骤
```
第一步: "先实现基础的用户注册功能，包括：用户名、密码、邮箱"
第二步: "现在添加登录功能，使用 JWT token"
第三步: "添加忘记密码功能"
```

### 4. 使用 Skills 作为模板

即使没有导入 Skills，也可以引用：

```
"按照 quick-scan skill 的方式，快速扫描 controller/ 目录"
"按照 focused-review skill 的方式，审查 auth.go:50-100"
"按照 smart-debug skill 的渐进式排查方式，定位支付问题"
```

---

## 工作流程

### 新功能开发流程

```bash
# 1. 了解现有结构（5 分钟）
/quick-scan controller/
/quick-scan model/

# 2. 查看相似功能（10 分钟）
/focused-review controller/similar_feature.go

# 3. 开发新功能（你的工作）
# ...

# 4. 代码审查（5 分钟）
/focused-review controller/new_feature.go

# 5. 编写测试（10 分钟）
/minimal-test "新增的 XXX 功能"

# 6. 部署检查（3 分钟）
/deploy-checklist
```

**总 Token 消耗**: ~5,000-8,000  
**对比传统方式**: 30,000-50,000

### Bug 修复流程

```bash
# 1. 定位问题（10 分钟）
/smart-debug "详细的错误描述 + 日志"

# 2. 修复代码（你的工作）
# ...

# 3. 验证修复（5 分钟）
/minimal-test "修复了 XXX bug"

# 4. 快速审查（3 分钟）
/focused-review 修复的代码段

# 5. 部署（如果是热修复）
/deploy-checklist
```

**总 Token 消耗**: ~6,000-10,000  
**对比传统方式**: 40,000-60,000

### 代码审查流程

```bash
# 1. 概览变更（3 分钟）
/quick-scan 变更的目录

# 2. 审查核心文件（10 分钟）
/focused-review file1.go:关键部分
/focused-review file2.go:关键部分

# 3. 检查测试覆盖（5 分钟）
"检查是否有测试覆盖这些变更"

# 4. 安全检查（3 分钟）
/focused-review "重点检查安全问题" 关键文件
```

**总 Token 消耗**: ~4,000-7,000  
**对比传统方式**: 25,000-40,000

---

## 团队协作

### 1. 统一工具包

在团队中推广工具包：

```bash
# 1. 添加到项目模板
git clone https://github.com/你的团队/project-template.git
cd project-template
cp -r claude-dev-toolkit/toolkit ./dev-toolkit

# 2. 写入团队文档
echo "使用 Claude Dev Toolkit 进行开发，参考 dev-toolkit/README.md" >> CONTRIBUTING.md

# 3. Code Review 要求
"PR 提交前必须运行 /deploy-checklist"
```

### 2. 共享最佳实践

创建团队 Wiki：

```markdown
# 团队 AI 使用规范

## Token 预算
- 每个功能开发：< 10,000 Token
- 每个 Bug 修复：< 5,000 Token
- 每次代码审查：< 5,000 Token

## 必须使用 Skills
- ✅ 新功能前先 /quick-scan
- ✅ PR 提交前 /deploy-checklist
- ✅ Bug 修复用 /smart-debug

## 禁止操作
- ❌ "帮我优化整个项目"
- ❌ "检查所有代码"
- ❌ 不指定范围的提问
```

### 3. 自定义团队 Skills

根据团队需求创建专属 Skills：

```bash
# 例如：团队特定的代码规范检查
/team-code-style controller/new_feature.go

# 例如：团队特定的安全检查清单
/team-security-check
```

---

## 常见陷阱

### 陷阱 1：过度依赖 AI

#### ❌ 错误做法
```
"帮我写完整个功能，包括所有边界情况和测试"
```

#### ✅ 正确做法
```
"我写了核心逻辑，帮我审查是否有遗漏的边界情况"
```

**原则**：AI 辅助，不是替代

### 陷阱 2：每次都开新对话

#### ❌ 低效方式
```
对话1: 审查 file1.go
对话2: 审查 file2.go（相关文件）
对话3: 审查 file3.go（相关文件）
```

**问题**：每次都重新加载上下文

#### ✅ 高效方式
```
同一对话:
1. 审查 file1.go
2. 审查 file2.go（AI 已理解 file1 的上下文）
3. 审查 file3.go（AI 已理解整体架构）
```

### 陷阱 3：不指定范围

#### ❌ 浪费 Token
```
"这个项目的性能怎么样？"
```

AI 会尝试分析整个项目

#### ✅ 节省 Token
```
"controller/channel.go 的 GetRandomChannel 函数性能如何？
当前平均耗时 50ms，是否有优化空间？"
```

### 陷阱 4：忽略 Skills 的建议

每个 Skill 的输出都会有"💡 建议"，不要忽略：

```
💡 建议: 需要深入了解渠道调度逻辑？Read controller/channel.go:100-200
```

这些建议是 AI 基于上下文给出的，通常很准确。

### 陷阱 5：追求完美

#### ❌ 过度优化
```
"把所有代码都审查一遍，找出所有可能的问题"
```

#### ✅ 聚焦关键
```
/focused-review "重点检查支付和认证相关的安全问题"
```

**原则**：二八定律，20% 的代码产生 80% 的问题

---

## 进阶技巧

### 1. 创建项目特定配置

在 `.claude/CLAUDE.md` 中添加项目特定信息：

```markdown
# 项目名称

## 关键信息
- 支付模块使用微信支付 Native API
- 认证使用 JWT，密钥在环境变量 JWT_SECRET
- 数据库使用 GORM，自动迁移

## 常见任务
- 添加渠道：model/channel.go → controller/channel.go
- 支付集成：controller/payment.go

## 避免扫描
- node_modules/, vendor/, .git/

## Token 优化
- 后端代码在 *.go
- 前端代码在 web/
```

### 2. 使用标签组织对话

在对话中使用标签：

```
[SCAN] /quick-scan controller/

[REVIEW-AUTH] /focused-review middleware/auth.go

[DEBUG-PAYMENT] /smart-debug "支付回调问题"

[TEST-LOGIN] /minimal-test "登录功能"
```

便于后续查找和复用对话。

### 3. 批量操作技巧

#### 批量审查多个文件
```
/focused-review file1.go:关键函数
继续审查 file2.go 的相同模式
继续审查 file3.go
```

AI 会理解"相同模式"并保持一致的审查标准。

### 4. 结合 Git 工作流

```bash
# 审查当前分支的变更
git diff main --name-only | xargs -I {} echo "/focused-review {}"

# 只审查今天修改的文件
git log --since="1 day ago" --name-only --pretty=format: | sort -u
```

### 5. 性能监控

跟踪你的 Token 使用情况：

```markdown
# Token 使用记录

## 2024-06-20
- 功能A开发: 8,500 Token
- Bug修复B: 4,200 Token
- 代码审查C: 3,800 Token

总计: 16,500 Token
平均每任务: 5,500 Token

节省比例: 75% (vs 传统方式 ~66,000 Token)
```

### 6. 创建快捷命令

在你的 shell 配置中添加：

```bash
# ~/.zshrc 或 ~/.bashrc

# 快速扫描
alias cs='echo "/quick-scan"'

# 快速审查
alias cr='echo "/focused-review"'

# 快速测试
alias ct='echo "/minimal-test"'
```

---

## 📊 效果评估

### 每周回顾

问自己这些问题：

1. **Token 消耗**
   - 本周总消耗多少 Token？
   - 比上周改善了多少？
   - 哪个任务消耗最多？

2. **效率提升**
   - 完成任务的速度如何？
   - 代码质量是否提升？
   - 发现 bug 的速度如何？

3. **工具使用**
   - 最常用哪个 Skill？
   - 哪个 Skill 效果最好？
   - 有没有可以改进的地方？

### 持续改进

```markdown
# 改进计划

## 已识别的问题
- 经常忘记指定行号范围
- 调试时容易让 AI 读太多代码

## 改进措施
- 提问前先想清楚范围
- 使用 /smart-debug 而不是直接问

## 下周目标
- Token 消耗减少到 < 50,000
- 平均每任务 < 5,000 Token
```

---

## 🎯 总结

### 黄金法则

1. **明确范围** - 永远告诉 AI 具体要看什么
2. **渐进深入** - 先概览，后深入，不要一步到位
3. **复用上下文** - 同一对话连续提问
4. **聚焦关键** - 优先处理高风险代码
5. **持续改进** - 跟踪使用情况，不断优化

### 记住这个公式

```
Token 节省 = 明确范围 × 渐进深入 × 复用上下文
效率提升 = 正确工具 × 正确方法 × 持续实践
```

### 下一步

- ✅ 开始使用工具包
- ✅ 跟踪你的 Token 消耗
- ✅ 分享给团队成员
- ✅ 持续改进工作流程

---

**需要帮助？** 查看 [Skills 详细指南](SKILLS_GUIDE.md) 或在 [GitHub Issues](https://github.com/你的用户名/claude-dev-toolkit/issues) 提问
