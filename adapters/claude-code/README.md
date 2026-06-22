# Claude Code 适配器

Claude Code 是本工具包的**原生支持平台**，可以直接导入 Skills。

## 🎯 安装方式

### 方式 1：自动安装（推荐）

```bash
cd your-project
cp -r path/to/claude-dev-toolkit/toolkit ./dev-toolkit
bash dev-toolkit/install.sh
```

安装脚本会：
- 复制 `CLAUDE.md` 到 `.claude/`
- 复制 `settings.json` 到 `.claude/`
- 提示手动导入 Skills

### 方式 2：手动安装

1. **复制项目上下文**
   ```bash
   cp toolkit/CLAUDE.md .claude/
   ```

2. **复制配置文件**
   ```bash
   cp toolkit/settings.json .claude/
   ```

3. **导入 Skills**
   - 打开 Claude Code 设置
   - 找到 Skills 管理
   - 导入 `toolkit/skills/*.md` 文件

---

## 🎨 使用 Skills

导入后可以直接使用：

```bash
# 快速扫描
/quick-scan controller/

# 聚焦审查
/focused-review controller/channel.go:100-200

# 最小化测试
/minimal-test "修改了登录验证逻辑"

# 智能调试
/smart-debug "支付回调返回 403，错误：signature mismatch"

# 部署检查
/deploy-checklist
```

---

## 📁 目录结构

```
your-project/
├── .claude/
│   ├── CLAUDE.md           # 项目上下文
│   ├── settings.json       # Token 优化配置
│   └── skills/             # Skills（手动导入）
│       ├── quick-scan.md
│       ├── focused-review.md
│       ├── minimal-test.md
│       ├── smart-debug.md
│       └── deploy-checklist.md
└── dev-toolkit/            # 工具包副本（备份）
```

---

## 💡 最佳实践

### 1. 项目上下文优化

编辑 `.claude/CLAUDE.md`，添加项目特定信息：

```markdown
# 你的项目名称

## 技术栈
- 后端: Go 1.21, Gin
- 数据库: PostgreSQL
- 缓存: Redis

## 核心模块
- controller/ - API 控制器
- model/ - 数据模型
- service/ - 业务逻辑

## 避免扫描
- vendor/, node_modules/, dist/
```

### 2. 配置排除规则

编辑 `.claude/settings.json`：

```json
{
  "exclude_patterns": [
    "**/node_modules/**",
    "**/vendor/**",
    "**/.git/**"
  ]
}
```

### 3. 使用工作流

```bash
# 新功能开发
/quick-scan controller/          # 1. 了解结构
# 开发...                         # 2. 写代码
/focused-review new-file.go      # 3. 审查
/minimal-test "新功能"           # 4. 测试
/deploy-checklist                # 5. 部署

# Bug 修复
/smart-debug "详细错误信息"      # 1. 定位
# 修复...                         # 2. 修复
/minimal-test "修复了 X bug"    # 3. 验证
```

---

## 🔧 高级功能

### 使用 Agent 模式

对于复杂任务，结合 Agent 工具：

```bash
# 先快速扫描
/quick-scan middleware/

# 然后用 Agent 深度分析
"使用 Agent(Explore) 分析 middleware/ 的认证流程"
```

### 使用 Workflow

大规模重构或迁移：

```bash
# 创建 workflow 脚本
"创建一个 workflow，并行审查所有 controller/*.go 文件"
```

---

## 📊 效果对比

| 任务 | 不用工具包 | 用工具包 | 节省 |
|------|-----------|---------|------|
| 了解新项目 | 10K Token | 500 | 95% |
| 代码审查 | 15K | 2K | 87% |
| Bug 调试 | 20K | 3K | 85% |

---

## ⚠️ 注意事项

1. **Skills 目录权限**
   - `.claude/skills/` 由系统管理
   - 必须通过 UI 导入，不能直接复制

2. **配置更新**
   - 修改配置后需重启 Claude Code

3. **上下文管理**
   - 同一对话中连续提问可复用上下文
   - 新对话会重新加载

---

## 🆘 故障排查

### Skills 不生效

1. 检查文件是否在 `.claude/skills/`
2. 确认文件格式正确（需要 frontmatter）
3. 重启 Claude Code

### Token 还是很高

1. 确认是否使用 Skills
2. 检查是否指定了具体范围
3. 避免 "分析整个项目" 这种提问

---

## 📖 相关文档

- [完整使用指南](../../docs/zh/README.md)
- [Skills 详细指南](../../docs/zh/SKILLS_GUIDE.md)
- [最佳实践](../../docs/zh/BEST_PRACTICES.md)
- [核心原则](../shared/CORE_PRINCIPLES.md)
