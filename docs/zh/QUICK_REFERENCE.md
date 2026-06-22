# 🎯 快速参考卡片

> 打印或保存为书签，随时查看

---

## 🚀 5 个核心 Skills

```bash
/quick-scan {dir}           # 快速了解项目结构（~300 Token）
/focused-review {file}      # 聚焦审查代码（~1500 Token）
/minimal-test {description} # 最小化测试（~2000 Token）
/smart-debug {bug}          # 智能调试（~3000 Token）
/deploy-checklist           # 部署检查（~1500 Token）
```

---

## 💡 省 Token 的 3 个原则

1. **明确范围** - 指定文件和行号
2. **渐进式** - 先概览，后深入
3. **复用上下文** - 同一对话连续提问

---

## 🎨 常见场景速查

| 场景 | 命令 |
|------|------|
| 了解新模块 | `/quick-scan {dir}` |
| 审查代码 | `/focused-review {file}:{lines}` |
| 修复 Bug | `/smart-debug + 错误信息` |
| 测试变更 | `/minimal-test "修改了X"` |
| 准备部署 | `/deploy-checklist` |

---

## ⚡ 高效提问模板

### ❌ 低效
```
"帮我优化这个项目"
"检查所有代码"
"写完整的测试"
```

### ✅ 高效
```
"/quick-scan controller/"
"/focused-review file.go:100-200"
"/minimal-test '修改了登录验证'"
```

---

## 📊 Token 节省对比

| 任务 | 传统方式 | 工具包方式 | 节省 |
|------|----------|-----------|------|
| 了解项目 | 10K | 500 | 95% |
| 代码审查 | 15K | 2K | 87% |
| Bug 调试 | 20K | 3K | 85% |
| 测试 | 10K | 2K | 80% |

---

## 🔧 常用命令

```bash
# 快速定位
grep -rn 'keyword' --include='*.go' | head -20

# 文件结构
tree -L 2 -I 'node_modules|vendor'

# 只读关键部分
Read file.go:100-200
```

---

## 📱 记住这个公式

```
明确范围 + 渐进深入 + 复用上下文 = 节省 60-90% Token
```

---

**安装**: `bash dev-toolkit/install.sh`  
**文档**: `dev-toolkit/README.md`  
**版本**: v1.0
