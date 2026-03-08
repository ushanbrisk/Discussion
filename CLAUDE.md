# Discussion 项目代码规范

本文件定义了 Discussion 项目的开发规范和最佳实践，所有代码修改需遵循此规范。

## 1. 项目结构

```
Discussion/
├── plan.md              # 项目计划文档
├── CLAUDE.md            # 代码规范（本文件）
├── docker-compose.yml   # Docker Compose 配置
├── .env                 # 环境变量配置
└── discourse/           # Discourse 源码（通过官方镜像运行）
```

## 2. Discourse 部署规范

### 2.1 容器配置
- 使用官方的 `discourse/discourse` Docker 镜像
- 必须配置 SMTP 邮件服务
- 使用 PostgreSQL 作为数据库
- 使用 Redis 作为缓存

### 2.2 环境变量

```bash
# 必需的配置文件
DISCOURSE_HOSTNAME=discuss.example.com    # 站点域名
DISCOURSE_DEVELOPER_EMAILS=admin@example.com  # 管理员邮箱
DISCOURSE_SMTP_ADDRESS=smtp.example.com   # SMTP服务器
DISCOURSE_SMTP_PORT=587                    # SMTP端口
DISCOURSE_SMTP_USER_NAME=user@example.com  # SMTP用户名
DISCOURSE_SMTP_PASSWORD=password           # SMTP密码
```

## 3. 板块配置规范

### 3.1 板块命名规则
| 板块名称 | slug (URL) | 颜色代码 | 排序 |
|---------|-----------|---------|-----|
| 开发调优 | dev-tuning | #3b82f6 | 1 |
| 国产替代 | china-alternatives | #10b981 | 2 |
| 资源荟萃 | resources | #f59e0b | 3 |
| 前沿快讯 | news | #ef4444 | 4 |
| 闲聊灌水 | chat | #8b5cf6 | 5 |

### 3.2 板块设置
- 每个板块需设置描述（description）
- 启用板块RSS feed
- 设置合适的阅读权限

## 4. 主题定制规范

### 4.1 站点信息
- 站点名称：Discussion
- 站点标语：技术交流社区
- 页脚信息：© 2024 Discussion

### 4.2 颜色主题
- 主题色：#3b82f6 (蓝色)
- 强调色：#2563eb
- 成功色：#10b981
- 警告色：#f59e0b
- 错误色：#ef4444

## 5. 功能配置规范

### 5.1 用户设置
- 允许用户注册
- 启用邮件验证
- 默认用户组：trust_level_0

### 5.2 内容设置
- 启用 Markdown
- 允许上传附件（最大 10MB）
- 启用图片上传
- 启用视频嵌入

### 5.3 安全设置
- 启用 HTTPS
- 配置防盗链
- 设置发帖频率限制
- 启用垃圾信息过滤

## 6. 搜索配置

### 6.1 Elasticsearch 配置
- 使用中文分词插件
- 启用搜索建议
- 配置同义词

### 6.2 搜索优化
- 定期重建搜索索引
- 配置热门关键词

## 7. 备份与恢复

### 7.1 备份策略
- 每日自动备份数据库
- 保留 7 天备份
- 备份文件加密存储

### 7.2 恢复流程
1. 停止 Discourse 服务
2. 恢复数据库
3. 恢复上传文件
4. 重启服务

## 8. 性能优化

### 8.1 缓存策略
- 使用 Redis 缓存会话
- 缓存页面片段
- 启用 CDN 加速静态资源

### 8.2 数据库优化
- 定期 VACUUM
- 优化索引
- 配置连接池

## 9. 监控与日志

### 9.1 监控指标
- 服务健康状态
- 响应时间
- 错误率
- 活跃用户数

### 9.2 日志管理
- 应用日志：/var/log/discourse
- 访问日志：Nginx 日志
- 错误日志：单独收集

## 10. 安全规范

### 10.1 访问控制
- 强制 HTTPS
- 配置防火墙规则
- 限制管理后台访问IP

### 10.2 数据安全
- 敏感信息加密存储
- 定期更换密钥
- 审计日志记录

## 11. 插件使用规范

### 11.1 推荐插件
| 插件名称 | 用途 |
|---------|------|
| discourse-solved | 标记最佳答案 |
| discourse-voting | 投票功能 |
| discourse-awards | 成就系统 |
| chat | 实时聊天 |

### 11.2 插件安装
```bash
# 在 app.yml 中添加插件
hooks:
  after_code:
    - exec:
        cd: $home/plugins
        cmd:
          - git clone https://github.com/discourse/discourse-solved.git
```

## 12. 开发工作流

### 12.1 配置修改流程
1. 修改配置文件
2. 重建 Docker 容器：`./launcher rebuild app`
3. 检查服务状态

### 12.2 主题修改流程
1. 在后台管理界面修改
2. 或通过 SSH 直接编辑
3. 清除缓存

## 13. 故障排查

### 13.1 常见问题
- 邮件发送失败：检查 SMTP 配置
- 数据库连接失败：检查 PostgreSQL 配置
- 搜索不工作：重建 Elasticsearch 索引

### 13.2 诊断命令
```bash
# 查看容器日志
docker logs -f discourse

# 检查服务状态
./launcher logs app

# 重建搜索索引
rake search:rebuild
```

---

## 14. 联系方式

- 管理员：admin@discuss.example.com
- 技术支持：support@discuss.example.com
