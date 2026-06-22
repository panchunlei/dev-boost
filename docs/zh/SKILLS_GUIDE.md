# Skills 详细指南

本文档详细介绍 Claude Dev Toolkit 中的 5 个核心 Skills。

---

## 📋 目录

1. [quick-scan - 快速扫描](#1-quick-scan---快速扫描)
2. [focused-review - 聚焦审查](#2-focused-review---聚焦审查)
3. [minimal-test - 最小化测试](#3-minimal-test---最小化测试)
4. [smart-debug - 智能调试](#4-smart-debug---智能调试)
5. [deploy-checklist - 部署检查](#5-deploy-checklist---部署检查)

---

## 1. quick-scan - 快速扫描

### 用途
快速了解目录结构和文件组成，**不读取文件内容**。

### 适用场景
- 接手新项目，需要快速了解代码结构
- 探索某个模块的组成
- 寻找特定功能的代码位置

### 使用方法

```bash
# 扫描根目录
/quick-scan .

# 扫描特定目录
/quick-scan controller/
/quick-scan middleware/
/quick-scan src/components/
```

### 输出示例

```
📁 目录: controller/
📊 文件数: 15 个 Go 文件
🎯 核心文件:
  - channel.go (285 行) - 渠道管理 API
  - wechat_pay.go (420 行) - 微信支付集成
  - relay.go (180 行) - 请求中转逻辑
  - user.go (250 行) - 用户管理

💡 建议: 需要了解渠道调度逻辑？Read controller/channel.go:1-100
```

### Token 消耗
- **约 200-500 Token**
- 只执行 `ls`、`find` 等轻量命令
- 不读取文件内容

### 工作流程
1. 使用 `ls -lh` 列出文件
2. 用 `wc -l` 统计行数
3. 根据文件名推测用途
4. 建议下一步操作

### 最佳实践
- ✅ 新项目先用此 Skill 建立全局认知
- ✅ 配合 `grep` 快速定位关键词
- ❌ 不要一开始就深入读代码

---

## 2. focused-review - 聚焦审查

### 用途
只审查**指定的代码片段**，关注关键问题。

### 适用场景
- PR 代码审查
- 重构后的质量检查
- 特定功能的安全审查

### 使用方法

```bash
# 审查整个文件
/focused-review controller/wechat_pay.go

# 审查指定行范围
/focused-review controller/wechat_pay.go:100-200

# 审查特定函数
/focused-review "审查 VerifySignature 函数"
```

### 输出示例

```
🔍 审查范围: wechat_pay.go:150-250 (100 行)

⚠️ 高优先级问题:
1. [安全] 第 165 行：签名验证前未检查时间戳，存在重放攻击风险
   建议: 添加时间窗口检查 (±5分钟)
   
2. [性能] 第 180-185 行：每次请求都读取公钥文件
   建议: 使用 sync.Once 缓存公钥

3. [错误处理] 第 200 行：验签失败只记录日志，未返回明确错误
   建议: 返回具体的错误类型

✅ 做得好的地方:
- 参数验证完整
- 日志记录清晰
- 错误信息友好

💡 建议: 需要审查公钥加载部分吗？在 common/crypto.go:50-100
```

### Token 消耗
- **约 1,000-2,000 Token**（取决于代码长度）
- 只读取指定的代码片段
- 使用 `offset` 和 `limit` 参数

### 审查维度
1. **安全性** - SQL 注入、XSS、CSRF、验签问题
2. **性能** - 循环、数据库查询、内存泄漏
3. **错误处理** - 异常捕获、错误返回
4. **代码规范** - 命名、注释、结构

### 最佳实践
- ✅ 指定具体的行号范围
- ✅ 优先审查关键路径（支付、认证）
- ✅ 分批审查，不要一次审查整个文件
- ❌ 不要让 AI 审查所有文件

---

## 3. minimal-test - 最小化测试

### 用途
只测试**变更相关的功能**，不写完整的测试套件。

### 适用场景
- 修复 Bug 后验证
- 新增功能的快速测试
- 重构后的回归测试

### 使用方法

```bash
# 测试修改的函数
/minimal-test "修改了 UpdateChannel 函数的参数验证"

# 测试新功能
/minimal-test "新增了用户导出功能"

# 测试 Bug 修复
/minimal-test "修复了微信支付退款金额计算错误"
```

### 输出示例

```
🧪 测试范围: UpdateChannel 参数验证

📝 测试用例:
1. 空参数测试
   输入: {}
   预期: 返回 400 "参数不能为空"
   
2. 无效 ID 测试
   输入: {id: 99999}
   预期: 返回 404 "渠道不存在"
   
3. 正常更新测试
   输入: {id: 1, name: "新名称"}
   预期: 返回 200，数据库已更新

🚀 运行测试...

✅ 测试结果:
- 空参数测试: PASS
- 无效 ID 测试: PASS
- 正常更新测试: PASS

📊 覆盖率: 核心逻辑 100%

💡 建议: 需要测试权限检查吗？非管理员不能修改渠道
```

### Token 消耗
- **约 1,500-3,000 Token**
- 只测试变更的代码路径
- 不生成完整的测试套件

### 测试策略
1. **正常路径** - 功能正常工作
2. **边界条件** - 空值、最大值、最小值
3. **异常情况** - 错误输入、权限不足
4. **关键场景** - 支付、认证等高风险功能

### 最佳实践
- ✅ 明确告诉 AI 修改了什么
- ✅ 优先测试高风险场景
- ✅ 验证错误处理逻辑
- ❌ 不要追求 100% 覆盖率

---

## 4. smart-debug - 智能调试

### 用途
采用**渐进式排查策略**，不一次读所有相关文件。

### 适用场景
- 遇到 Bug 需要排查
- 功能异常需要定位
- 性能问题需要诊断

### 使用方法

```bash
# 描述问题 + 错误信息
/smart-debug "微信支付回调验签失败，错误信息：signature mismatch"

# 描述异常行为
/smart-debug "渠道调度总是选择同一个渠道，权重配置不生效"

# 性能问题
/smart-debug "API 响应时间从 200ms 突然变成 2s"
```

### 输出示例

```
🐛 问题: 微信支付回调验签失败

📋 需要了解:
1. 错误信息是什么？signature mismatch ✅
2. 有完整的日志吗？
   
🔍 排查步骤:

第 1 步: 检查日志
✅ 找到日志: "公钥格式错误: invalid PEM format"

第 2 步: 检查公钥配置
Read common/config.go:50-80
✅ 发现问题: 公钥读取时包含多余的空白字符

第 3 步: 验证假设
```go
// 问题代码
publicKey := os.ReadFile("wechat_public_key.pem")

// 修复方案
publicKey := strings.TrimSpace(string(os.ReadFile("wechat_public_key.pem")))
```

🎯 根本原因: 公钥文件包含换行符，导致 PEM 解析失败

🔧 修复方案:
1. 读取公钥后使用 strings.TrimSpace() 清理空白
2. 或者在配置时就保存清理后的公钥

✅ 验证测试:
修改后重新测试验签: PASS
```

### Token 消耗
- **约 2,000-4,000 Token**
- 渐进式排查，不是一次读完
- 每个假设只读 1-2 个文件

### 排查顺序
1. **日志和错误信息**（最有价值）
2. **最近修改的代码**（80% bug 来源）
3. **配置和环境**（常见问题）
4. **核心逻辑**（深层问题）
5. **依赖和第三方**（最后考虑）

### 最佳实践
- ✅ 提供完整的错误信息
- ✅ 说明何时开始出现问题
- ✅ 提供复现步骤
- ❌ 不要一开始就怀疑框架或第三方库

---

## 5. deploy-checklist - 部署检查

### 用途
部署前快速检查关键项，避免生产事故。

### 适用场景
- 准备发布新版本
- 热修复上线前
- 重大功能上线前

### 使用方法

```bash
# 直接调用
/deploy-checklist

# 指定检查范围
/deploy-checklist "只检查后端代码"
```

### 输出示例

```
🚀 部署检查报告

✅ 通过项 (6/8):
- 代码质量: 无 debug 代码、console.log
- 编译构建: Go build 成功
- Git 状态: 工作区干净，已提交所有改动
- 依赖检查: go.mod 和 package.json 无冲突
- API 兼容: 无 breaking changes
- 文档更新: CHANGELOG.md 已更新

⚠️ 需要注意 (2):
- 数据库迁移: 需要先在生产环境执行 migrations/20240620_add_column.sql
- 环境变量: 确认生产环境的 WECHAT_PAY_CERT 已更新为新证书

❌ 阻塞项 (0): 无

📋 部署步骤建议:
1. 先在生产数据库执行 SQL 迁移
2. 更新环境变量 WECHAT_PAY_CERT
3. 部署新版本代码
4. 验证微信支付功能

💡 预计停机时间: 约 2 分钟（数据库迁移）
```

### Token 消耗
- **约 1,000-2,000 Token**
- 只检查关键项，不深度审计
- 优先发现阻塞问题

### 检查清单

#### 代码质量
- [ ] 无 debug 代码（console.log, fmt.Println）
- [ ] 无硬编码的敏感信息
- [ ] 无 TODO/FIXME（重要的）

#### 编译构建
- [ ] 编译/构建成功
- [ ] 无编译警告
- [ ] 依赖版本锁定

#### 测试验证
- [ ] 核心功能测试通过
- [ ] 无已知的 critical bug
- [ ] 性能测试通过（如有）

#### 配置检查
- [ ] 环境变量配置正确
- [ ] 数据库迁移脚本准备
- [ ] API 密钥和证书有效

#### 文档更新
- [ ] CHANGELOG 记录改动
- [ ] API 文档更新（如有变更）
- [ ] 部署文档完整

### 最佳实践
- ✅ 在 CI/CD 流程中集成
- ✅ 重要发布人工复核
- ✅ 准备回滚方案
- ❌ 不要在生产环境直接测试

---

## 🔄 Skills 组合使用

### 完整开发流程

```bash
# 1. 了解现有代码
/quick-scan controller/

# 2. 开发新功能
# ... 你的开发工作 ...

# 3. 审查代码质量
/focused-review controller/new_feature.go

# 4. 编写测试
/minimal-test "新增的导出功能"

# 5. 调试问题（如果有）
/smart-debug "导出的 CSV 乱码"

# 6. 准备部署
/deploy-checklist
```

### Bug 修复流程

```bash
# 1. 定位问题
/smart-debug "支付回调失败"

# 2. 修复代码
# ... 修复 ...

# 3. 测试修复
/minimal-test "修复了支付回调验签"

# 4. 快速审查
/focused-review controller/payment.go:修复的行号

# 5. 部署
/deploy-checklist
```

---

## 💡 省 Token 技巧

### 1. 明确范围
```bash
# ❌ 浪费
"帮我审查代码"

# ✅ 高效
/focused-review controller/auth.go:50-100
```

### 2. 渐进深入
```bash
# 第一步：概览
/quick-scan middleware/

# 第二步：定位
grep -rn "distributor" middleware/

# 第三步：深入
/focused-review middleware/distributor.go:核心函数
```

### 3. 复用上下文
在同一对话中连续提问，AI 会复用已加载的代码：

```
你: /focused-review file.go:1-100
AI: [审查结果]

你: 现在审查 100-200 行
AI: [继续审查，不需要重新读取文件]
```

---

## 📊 效果对比

| Skill | 传统方式 Token | Skill Token | 节省 |
|-------|---------------|-------------|------|
| quick-scan | 10,000 | 300 | 97% |
| focused-review | 15,000 | 1,500 | 90% |
| minimal-test | 10,000 | 2,000 | 80% |
| smart-debug | 20,000 | 3,000 | 85% |
| deploy-checklist | 8,000 | 1,500 | 81% |

---

## ❓ 常见问题

**Q: Skills 不生效怎么办？**

A: 
1. 确认文件放在 `.claude/skills/` 目录
2. 检查文件格式是否正确（需要 frontmatter）
3. 重启 Claude Code
4. 或者直接提问："按照 quick-scan skill 的方式..."

**Q: 如何自定义 Skills？**

A: 修改 `toolkit/skills/*.md` 文件，调整：
- 任务描述
- 检查清单
- 输出格式

**Q: 多个 Skills 可以组合使用吗？**

A: 当然可以！参考上面的"Skills 组合使用"章节。

---

**下一步**: 查看 [最佳实践](BEST_PRACTICES.md) 了解更多技巧
