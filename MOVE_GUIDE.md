# 📋 项目移动和重命名指南

## 🎯 目标

将项目从：
```
/Users/chunlei/Claude/Projects/airfan-api/claude-dev-toolkit
```

移动并重命名为：
```
/Users/chunlei/Claude/Projects/dev-boost
```

---

## ⚠️ 为什么需要移动？

1. **独立项目** - dev-boost 是独立项目，不应该在 airfan-api 目录下
2. **正确命名** - claude-dev-toolkit 应改名为 dev-boost
3. **便于管理** - 与 airfan-api 平级，方便管理

---

## 🚀 移动方法（3 选 1）

### 方式 1：Finder 图形界面（最简单，推荐）✅

1. 打开 **Finder**
2. 按 `Cmd + Shift + G`，前往文件夹：
   ```
   /Users/chunlei/Claude/Projects/airfan-api
   ```
3. 找到 `claude-dev-toolkit` 文件夹
4. **拖动**它到上一级目录（`/Users/chunlei/Claude/Projects/`）
5. **右键点击** → **重命名** → 改为 `dev-boost`

✅ 完成！

---

### 方式 2：终端命令（需要密码）

打开你的**终端**（Terminal），执行：

```bash
cd /Users/chunlei/Claude/Projects
sudo mv airfan-api/claude-dev-toolkit dev-boost
```

输入你的 Mac 密码（输入时不显示）

✅ 完成！

---

### 方式 3：Git 克隆（最安全）

打开你的**终端**，执行：

```bash
cd /Users/chunlei/Claude/Projects
git clone airfan-api/claude-dev-toolkit dev-boost
```

✅ 完成！（原文件夹可以保留作为备份）

---

## ✅ 验证移动成功

移动后，在终端执行：

```bash
cd /Users/chunlei/Claude/Projects/dev-boost
pwd
git log --oneline -1
```

应该看到：
```
/Users/chunlei/Claude/Projects/dev-boost
62fc0ba fix: 更正作者名字为潘春磊
```

---

## 🚀 移动后发布到 GitHub

确认移动成功后，按以下步骤发布：

### 步骤 1：创建 GitHub 仓库
访问：https://github.com/new
- Repository name: `dev-boost`

### 步骤 2：推送代码
```bash
cd /Users/chunlei/Claude/Projects/dev-boost
git remote add origin https://github.com/panchunlei/dev-boost.git
git push -u origin main
```

### 步骤 3：完善仓库
- 添加 Topics
- 创建 Release v1.0.0

详细步骤查看：`LAUNCH_GUIDE.md`

---

## 📋 检查清单

移动前：
- [ ] 确认当前路径：`/Users/chunlei/Claude/Projects/airfan-api/claude-dev-toolkit`
- [ ] 确认项目完整（35 文件，236KB）
- [ ] 确认 Git 提交完整（147 次提交）

移动后：
- [ ] 新路径：`/Users/chunlei/Claude/Projects/dev-boost`
- [ ] 文件完整（35 个文件）
- [ ] Git 历史完整
- [ ] 可以正常访问

---

## 🆘 遇到问题？

### 问题 1：权限被拒绝
**解决**：使用方式 1（Finder）或方式 2（sudo）

### 问题 2：Git 历史丢失
**解决**：使用方式 3（git clone），保留完整历史

### 问题 3：文件夹还在原位置
**解决**：如果用的是方式 3，原文件夹可以保留或手动删除

---

## ✨ 完成后

项目将位于：
```
/Users/chunlei/Claude/Projects/dev-boost
```

可以独立管理，随时发布到 GitHub！

---

**推荐使用方式 1（Finder）** - 最简单直观！
