# Airfan-API 项目上下文

## 项目定位
基于 new-api 的 AI API 中转平台，支持多渠道智能调度、微信支付、管理员权限控制。

## 技术栈
- **后端**: Go 1.21+, Gin, GORM
- **前端**: React 18, TanStack Router, TailwindCSS
- **数据库**: SQLite (生产可用 MySQL/PostgreSQL)
- **部署**: Docker, 单体应用

## 核心模块
```
controller/   # API 控制器
├─ channel*.go      # 渠道管理
├─ wechat_pay.go    # 微信支付
└─ relay.go         # 请求中转

middleware/   # 中间件
├─ auth.go          # 认证
└─ distributor.go   # 渠道调度

model/        # 数据模型
service/      # 业务逻辑
relay/        # 中转适配器
```

## 编码规范
- 错误处理: 必须检查 `err`，使用 `common.SysError()` 记录
- 日志: 使用 `common.SysLog()`, 关键操作必须记录
- 权限: 使用 `constant.AdminOnly()` 标记管理员接口
- API: 统一返回 `gin.H{"success": bool, "message": string, "data": any}`

## 常见任务
- **添加 API**: controller → router → 权限检查 → 业务逻辑 → 返回
- **渠道功能**: model/channel.go → controller/channel.go
- **数据库**: model/ 定义结构 → GORM 自动迁移

## 避免扫描
- `node_modules/`, `vendor/`, `.git/`, `web/build/`
- 前端代码在 `web/` 下，后端专注 `*.go`

## Token 优化建议
1. 明确指定文件路径，不要让 AI 猜测
2. 复杂任务先用 `/quick-scan` 了解结构
3. 只读必要的代码段，使用 offset/limit
