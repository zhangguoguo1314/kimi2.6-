---
title: Kimi2API
emoji: 🤖
colorFrom: blue
colorTo: green
sdk: docker
app_port: 7860
---

# Kimi2API - Hugging Face Spaces 一键部署版

基于 [chopper1026/kimi2api](https://github.com/chopper1026/kimi2api) 修改的 Hugging Face Spaces 一键部署版本。

将 Kimi 网页版会话能力封装为 OpenAI 兼容 `/v1` 接口的 API 服务。

## 特性

- OpenAI 兼容 API 格式，可直接对接各类客户端
- Docker 一键部署，开箱即用
- Web 管理后台，可视化管理账号
- 多账号支持，可共享给朋友、同事

## 快速部署

1. 点击上方 **Duplicate this Space** 按钮复制此项目
2. 在 Space 设置中的 **Variables and Secrets** 添加以下环境变量：
   - `ADMIN_PASSWORD`：管理面板密码（必填）
   - `KIMI_TOKEN`：Kimi 的 refresh token 或 access token（可选，也可在管理面板添加）
   - `OPENAI_API_KEY`：对外 API Key（可选，也可在管理面板创建）
3. 等待构建完成后即可访问

## 获取 Kimi Token

1. 登录 [Kimi 官网](https://kimi.moonshot.cn/)
2. 按 `F12` 打开开发者工具
3. 进入 **应用** → **Cookie** → 找到 `kimi-auth`
4. 复制该 Cookie 的值

## 接口信息

部署完成后的接口信息：

| 项目 | 值 |
|---|---|
| 接口地址 | `https://你的用户名-仓库名.hf.space/v1` |
| 模型 | `kimi-k2.6` |

## 管理面板

访问 `/admin` 路径，使用 `ADMIN_PASSWORD` 登录。

## 使用示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="your_api_key_here",
    base_url="https://你的用户名-仓库名.hf.space/v1",
)

resp = client.chat.completions.create(
    model="kimi-k2.6",
    messages=[
        {"role": "user", "content": "你好"},
    ],
)

print(resp.choices[0].message.content)
```

## 注意事项

- Hugging Face Spaces 免费版 48 小时无活动后会休眠，首次访问可能需要等待唤醒
- 生产环境请设置强密码和稳定的 SESSION_SECRET
- 不要把真实 Kimi token 提交到仓库
