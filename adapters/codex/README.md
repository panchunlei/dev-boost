# OpenAI Codex / API 适配器

通过 Python SDK 使用本工具包的核心原则。

## 🎯 安装方式

### 1. 安装依赖

```bash
pip install openai
```

### 2. 复制工具包

```bash
cd your-project
cp -r path/to/claude-dev-toolkit/adapters/codex ./token-saver
```

---

## 🐍 Python SDK 使用

### 基础用法

```python
from token_saver import TokenSaver

# 初始化
saver = TokenSaver(
    api_key="your-openai-api-key",
    model="gpt-4"
)

# 快速扫描
result = saver.quick_scan("controller/")
print(result)

# 聚焦审查
result = saver.focused_review("controller/auth.go", lines="50-150")
print(result)

# 智能调试
result = saver.smart_debug(
    issue="支付回调验签失败",
    error="signature mismatch"
)
print(result)
```

### 完整示例

```python
import os
from token_saver import TokenSaver

# 设置 API key
api_key = os.getenv("OPENAI_API_KEY")

# 初始化
saver = TokenSaver(
    api_key=api_key,
    model="gpt-4",  # 或 "gpt-3.5-turbo"
    verbose=True    # 显示 token 消耗
)

# 1. 快速扫描项目
print("=== 快速扫描 ===")
scan_result = saver.quick_scan("controller/")
print(scan_result)

# 2. 聚焦审查关键文件
print("\n=== 代码审查 ===")
review_result = saver.focused_review(
    file_path="controller/payment.go",
    lines="100-200"
)
print(review_result)

# 3. 最小化测试
print("\n=== 创建测试 ===")
test_result = saver.minimal_test(
    description="修改了用户登录验证逻辑"
)
print(test_result)

# 4. 智能调试
print("\n=== 调试问题 ===")
debug_result = saver.smart_debug(
    issue="微信支付回调验签失败",
    error="signature mismatch",
    logs="公钥格式错误: invalid PEM format"
)
print(debug_result)

# 5. 部署检查
print("\n=== 部署检查 ===")
deploy_result = saver.deploy_checklist()
print(deploy_result)

# 查看 token 统计
print("\n=== Token 统计 ===")
print(saver.get_stats())
```

---

## 📁 目录结构

```
your-project/
├── token-saver/              # SDK 目录
│   ├── __init__.py
│   ├── token_saver.py        # 核心类
│   ├── skills/               # Skills prompt 模板
│   │   ├── quick_scan.txt
│   │   ├── focused_review.txt
│   │   ├── minimal_test.txt
│   │   ├── smart_debug.txt
│   │   └── deploy_checklist.txt
│   └── utils.py              # 工具函数
└── your_script.py            # 你的脚本
```

---

## 🔧 高级用法

### 自定义模型

```python
# 使用不同模型
saver_opus = TokenSaver(api_key=key, model="gpt-4")
saver_sonnet = TokenSaver(api_key=key, model="gpt-3.5-turbo")

# 简单任务用便宜模型
scan = saver_sonnet.quick_scan("controller/")

# 复杂任务用强大模型
debug = saver_opus.smart_debug("复杂的并发问题")
```

### 批量操作

```python
files_to_review = [
    "controller/payment.go",
    "controller/user.go",
    "controller/auth.go"
]

for file in files_to_review:
    result = saver.focused_review(file, lines="1-100")
    print(f"\n=== {file} ===")
    print(result)
```

### 自定义 System Prompt

```python
# 加载自定义 Skill
with open("my_custom_skill.txt", "r") as f:
    custom_skill = f.read()

result = saver.execute(
    skill_prompt=custom_skill,
    user_prompt="执行我的自定义任务"
)
```

### Token 追踪

```python
# 启用详细模式
saver = TokenSaver(api_key=key, verbose=True)

# 执行操作
saver.quick_scan("controller/")

# 查看统计
stats = saver.get_stats()
print(f"总 Token: {stats['total_tokens']}")
print(f"总成本: ${stats['total_cost']:.4f}")
print(f"平均每次: {stats['avg_tokens']:.0f} tokens")
```

---

## 📊 效果对比

### Token 消耗对比

```python
# 传统方式
response = openai.ChatCompletion.create(
    model="gpt-4",
    messages=[{"role": "user", "content": "帮我分析 controller/ 目录"}]
)
# Token 消耗: ~8,000

# 使用 TokenSaver
result = saver.quick_scan("controller/")
# Token 消耗: ~400

# 节省: 95%
```

---

## 💡 最佳实践

### 1. 环境变量管理

```python
import os
from dotenv import load_dotenv

load_dotenv()

saver = TokenSaver(
    api_key=os.getenv("OPENAI_API_KEY"),
    model=os.getenv("OPENAI_MODEL", "gpt-4")
)
```

### 2. 错误处理

```python
try:
    result = saver.quick_scan("controller/")
except Exception as e:
    print(f"错误: {e}")
    # 回退到简单模式
    result = "扫描失败，请手动检查"
```

### 3. 成本控制

```python
# 设置最大 token 限制
saver = TokenSaver(
    api_key=key,
    model="gpt-4",
    max_tokens_per_request=2000  # 限制每次请求
)

# 使用便宜模型处理简单任务
if task_complexity == "simple":
    saver.model = "gpt-3.5-turbo"
else:
    saver.model = "gpt-4"
```

---

## 🔌 API 直接调用

如果不想用 SDK，直接调用 API：

```python
import openai

# 读取 Skill 模板
with open("token-saver/skills/quick_scan.txt", "r") as f:
    skill = f.read()

# 调用 API
response = openai.ChatCompletion.create(
    model="gpt-4",
    messages=[
        {"role": "system", "content": skill},
        {"role": "user", "content": "快速扫描 controller/ 目录"}
    ]
)

print(response.choices[0].message.content)
```

---

## 📋 完整 API 参考

### TokenSaver 类

```python
class TokenSaver:
    def __init__(
        self,
        api_key: str,
        model: str = "gpt-4",
        verbose: bool = False,
        max_tokens_per_request: int = 4000
    ):
        """
        初始化 TokenSaver
        
        Args:
            api_key: OpenAI API key
            model: 模型名称 (gpt-4, gpt-3.5-turbo)
            verbose: 是否显示详细信息
            max_tokens_per_request: 每次请求的最大 token 数
        """
        pass
    
    def quick_scan(self, directory: str) -> str:
        """快速扫描目录"""
        pass
    
    def focused_review(
        self,
        file_path: str,
        lines: str = None
    ) -> str:
        """聚焦代码审查"""
        pass
    
    def minimal_test(self, description: str) -> str:
        """最小化测试"""
        pass
    
    def smart_debug(
        self,
        issue: str,
        error: str = None,
        logs: str = None
    ) -> str:
        """智能调试"""
        pass
    
    def deploy_checklist(self) -> str:
        """部署检查"""
        pass
    
    def get_stats(self) -> dict:
        """获取统计信息"""
        pass
```

---

## 📖 相关文档

- [核心原则](../shared/CORE_PRINCIPLES.md)
- [完整使用指南](../../docs/zh/README.md)
- [最佳实践](../../docs/zh/BEST_PRACTICES.md)
- [OpenAI API 文档](https://platform.openai.com/docs)

---

## 🆘 故障排查

### API Key 错误

```python
# 检查 API key
import openai
openai.api_key = "your-key"
try:
    openai.Model.list()
    print("API key 有效")
except:
    print("API key 无效")
```

### Token 超限

```python
# 减少每次请求的 token
saver = TokenSaver(
    api_key=key,
    max_tokens_per_request=2000  # 降低限制
)
```

### 成本过高

```python
# 使用更便宜的模型
saver.model = "gpt-3.5-turbo"  # 便宜 10 倍

# 或设置预算限制
if saver.get_stats()['total_cost'] > 1.0:  # 超过 $1
    print("预算已用完")
    exit()
```
