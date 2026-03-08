# Discussion 技术社区

基于 Discourse 框架搭建的技术社区网站。

## 特性

- 🗂️ 板块分类：开发调优、国产替代、资源荟萃、前沿快讯、闲聊灌水
- 🔍 中文搜索支持
- 📱 响应式设计
- 🚀 高性能部署
- 🔒 安全配置

## 快速开始

### 前置要求

- Docker >= 20.10
- Docker Compose >= 2.0
- 至少 2GB 内存
- 至少 10GB 磁盘空间

### 安装步骤

1. 克隆项目
```bash
git clone https://github.com/your-repo/Discussion.git
cd Discussion
```

2. 配置环境变量
```bash
cp .env.example .env
# 编辑 .env 文件，配置 SMTP 等
```

3. 启动服务
```bash
./deploy.sh start
```

4. 初始化管理员账户
访问 http://discussion.local 并按照指引完成初始化

5. 创建板块
```bash
cd init
chmod +x create-categories.sh
./create-categories.sh
```

## 常用命令

| 命令 | 说明 |
|-----|------|
| `./deploy.sh start` | 启动服务 |
| `./deploy.sh stop` | 停止服务 |
| `./deploy.sh restart` | 重启服务 |
| `./deploy.sh rebuild` | 重新构建 |
| `./deploy.sh logs` | 查看日志 |
| `./deploy.sh status` | 查看状态 |
| `./deploy.sh backup` | 备份数据 |

## 板块说明

| 板块 | 描述 |
|-----|------|
| 开发调优 | 开发技术分享、性能优化、代码技巧 |
| 国产替代 | 国产软硬件替代方案、开源替代 |
| 资源荟萃 | 优质资源、工具推荐、学习资料 |
| 前沿快讯 | 科技新闻、行业动态、技术趋势 |
| 闲聊灌水 | 轻松话题、站长专区 |

## 配置说明

### 邮件服务

需要配置 SMTP 才能发送邮件通知。编辑 `.env` 文件：

```env
DISCOURSE_SMTP_ADDRESS=smtp.example.com
DISCOURSE_SMTP_PORT=587
DISCOURSE_SMTP_USER_NAME=user@example.com
DISCOURSE_SMTP_PASSWORD=your-password
```

### HTTPS 配置

生产环境请启用 HTTPS：

```env
DISCOURSE_FORCE_HTTPS=true
```

## 目录结构

```
Discussion/
├── docker-compose.yml   # Docker Compose 配置
├── deploy.sh           # 部署脚本
├── .env.example        # 环境变量模板
├── templates/          # Discourse 配置模板
├── init/               # 初始化脚本
│   ├── categories.yml  # 板块配置
│   └── create-categories.sh
└── CLAUDE.md          # 代码规范
```

## 技术支持

- 文档: https://docs.discourse.org
- 论坛: https://meta.discourse.org

## 许可证

MIT License
