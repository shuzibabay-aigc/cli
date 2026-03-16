---
title: CLIProxyAPI Free
emoji: 🔌
colorFrom: blue
colorTo: purple
sdk: docker
pinned: false
license: mit
short_description: CLIProxyAPI 免费部署模板
---

# CLIProxyAPI Free - 免费部署指南

在 Hugging Face Spaces 上免费部署 CLIProxyAPI，无需数据库，通过 Web 管理面板配置凭证。

## 架构

```
┌─────────────┐     ┌──────────────────────┐
│   浏览器    │────▶│  HuggingFace Space   │
│             │     │  CLIProxyAPI 容器    │
│             │     │  + Web 管理面板      │
└─────────────┘     └──────────────────────┘
       │
       └──── 部署后通过管理面板上传 OAuth 凭证
```

---

## 第一步：创建 GitHub 仓库

1. 在 GitHub 创建新仓库（如 `cliproxy-hf`）
2. 将本项目的所有文件推送到仓库

```bash
git init
git add .
git commit -m "Initial commit: CLIProxyAPI HF deployment"
git branch -M main
git remote add origin https://github.com/你的用户名/cliproxy-hf.git
git push -u origin main
```

---

## 第二步：创建 Hugging Face Space

### 2.1 新建 Space

1. 访问 https://huggingface.co/new-space
2. 填写：
   - **Space name**: `cliproxy`（或任意名称）
   - **License**: MIT
   - **SDK**: 选择 **Docker**
   - **Hardware**: 选择 **CPU basic - free**（免费）
3. 点击 **Create Space**

### 2.2 关联 GitHub 仓库

1. Space 创建后，进入 **Settings** 标签
2. 找到 **Files** 区域
3. 点击 **Link your GitHub repository**
4. 选择你的 `cliproxy-hf` 仓库
5. 保存后，HF 会自动拉取代码并构建

---

## 第三步：配置 Hugging Face Secrets

在 Space 的 **Settings → Variables and secrets** 中添加：

### Secrets（敏感信息）

| Name | Value | 说明 |
|------|-------|------|
| `MANAGEMENT_SECRET_KEY` | 你的管理密码 | 访问管理面板时使用 |

### Variables（普通配置）

| Name | Value | 说明 |
|------|-------|------|
| `PORT` | `7860` | HF Spaces 要求 |
| `TZ` | `Asia/Shanghai` | 时区 |

---

## 第四步：配置 GitHub Secrets（保活用）

在你的 GitHub 仓库中，进入 **Settings → Secrets and variables → Actions**：

### Variables

| Name | Value | 用途 |
|------|-------|------|
| `HF_SPACE_URL` | `https://你的用户名-cliproxy.hf.space` | 保活 URL |

---

## 第五步：访问和使用

### 5.1 访问服务

- **API 地址**: `https://<你的HF用户名>-<space名称>.hf.space`
- **管理面板**: `https://<你的HF用户名>-<space名称>.hf.space/v0/management/`

### 5.2 登录管理面板

1. 访问管理面板 URL
2. 输入你设置的 `MANAGEMENT_SECRET_KEY`
3. 在面板中添加 OAuth 凭证

### 5.3 添加凭证

在管理面板中可以：
- 添加 Gemini OAuth 凭证
- 添加 Claude Code OAuth 凭证
- 添加 Codex OAuth 凭证
- 添加 Qwen Code OAuth 凭证
- 添加 iFlow OAuth 凭证
- 配置 API Keys
- 查看使用统计

---

## 本地获取 OAuth 凭证

如果需要本地获取凭证后上传：

```bash
# 安装 CLIProxyAPI
go install github.com/router-for-me/CLIProxyAPI/cmd/server@latest

# Gemini 登录
./server -login

# Claude 登录
./server -claude-login

# Codex 登录
./server -codex-login

# Qwen 登录
./server -qwen-login

# iFlow 登录
./server -iflow-login
```

凭证保存在 `~/.cli-proxy-api/` 目录，可以导出后在管理面板导入。

---

## 客户端配置

### OpenAI 兼容客户端

```
API Base URL: https://你的space.hf.space
API Key: config.yaml 中配置的 api-keys
```

### 支持的模型

- `gemini-2.5-pro` / `gemini-2.5-flash` (Gemini)
- `claude-sonnet-4` / `claude-opus-4` (Claude Code)
- `gpt-4o` / `o1-pro` / `o3-mini` (Codex)
- `qwen-max` / `qwen-plus` (Qwen Code)

---

## 故障排查

### Space 无法访问 (502)

1. 查看 Space 的 **Logs**
2. 检查 `PORT` 是否设置为 `7860`
3. 检查 `config.yaml` 是否正确

### 管理面板无法访问

1. 确认 `MANAGEMENT_SECRET_KEY` 已设置
2. 确认 `config.yaml` 中 `allow-remote: true`

### 凭证无法保存

HF Spaces 容器重启后数据会丢失。如果需要持久化：
- 考虑使用 PostgreSQL 存储（需配置 `PGSTORE_DSN`）
- 或每次重启后重新上传凭证

---

## 技术规格

| 项目 | 说明 |
|------|------|
| CLIProxyAPI 版本 | latest (eceasy/cli-proxy-api:latest) |
| 端口 | 7860 (HF Spaces 要求) |
| 时区 | Asia/Shanghai |
| 存储 | 容器内存（重启丢失） |

---

## 相关链接

- [CLIProxyAPI 官方文档](https://help.router-for.me/cn/)
- [CLIProxyAPI GitHub](https://github.com/router-for-me/CLIProxyAPI)
- [Hugging Face Spaces 文档](https://huggingface.co/docs/hub/spaces)
