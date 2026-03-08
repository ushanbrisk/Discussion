#!/bin/bash

# Discussion 部署脚本
# 使用方法: ./deploy.sh [command]
# 命令: start | stop | restart | rebuild | logs | status

set -e

# 颜色定义
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# 项目目录
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# 显示帮助信息
show_help() {
    echo "Discussion 部署脚本"
    echo ""
    echo "用法: $0 [command]"
    echo ""
    echo "命令:"
    echo "  start      启动服务"
    echo "  stop       停止服务"
    echo "  restart    重启服务"
    echo "  rebuild    重新构建并启动"
    echo "  logs       查看日志"
    echo "  status     查看服务状态"
    echo "  backup     备份数据"
    echo "  restore    恢复数据"
    echo ""
}

# 检查 Docker
check_docker() {
    if ! command -v docker &> /dev/null; then
        echo -e "${RED}错误: Docker 未安装${NC}"
        exit 1
    fi
    if ! command -v docker-compose &> /dev/null; then
        echo -e "${RED}错误: Docker Compose 未安装${NC}"
        exit 1
    fi
}

# 启动服务
start_services() {
    echo -e "${GREEN}启动 Discussion 服务...${NC}"
    cd "$PROJECT_DIR"
    docker-compose up -d
    echo -e "${GREEN}服务已启动${NC}"
}

# 停止服务
stop_services() {
    echo -e "${YELLOW}停止 Discussion 服务...${NC}"
    cd "$PROJECT_DIR"
    docker-compose down
    echo -e "${GREEN}服务已停止${NC}"
}

# 重启服务
restart_services() {
    echo -e "${YELLOW}重启 Discussion 服务...${NC}"
    cd "$PROJECT_DIR"
    docker-compose restart
    echo -e "${GREEN}服务已重启${NC}"
}

# 重新构建
rebuild_services() {
    echo -e "${YELLOW}重新构建 Discussion 服务...${NC}"
    cd "$PROJECT_DIR"
    docker-compose down
    docker-compose build --no-cache
    docker-compose up -d
    echo -e "${GREEN}服务已重新构建${NC}"
}

# 查看日志
show_logs() {
    cd "$PROJECT_DIR"
    docker-compose logs -f --tail=100
}

# 查看状态
show_status() {
    cd "$PROJECT_DIR"
    docker-compose ps
    echo ""
    echo "服务健康状态:"
    docker-compose ps | grep -E "discourse|postgres|redis" || true
}

# 备份数据
backup_data() {
    BACKUP_DIR="$PROJECT_DIR/backups"
    mkdir -p "$BACKUP_DIR"
    BACKUP_FILE="$BACKUP_DIR/discussion_backup_$(date +%Y%m%d_%H%M%S).tar.gz"

    echo -e "${GREEN}正在备份数据...${NC}"
    cd "$PROJECT_DIR"

    # 停止服务
    docker-compose down

    # 备份数据目录
    tar -czf "$BACKUP_FILE" discourse/data postgres/data redis/data 2>/dev/null || true

    # 重新启动服务
    docker-compose up -d

    echo -e "${GREEN}备份完成: $BACKUP_FILE${NC}"
}

# 恢复数据
restore_data() {
    if [ -z "$1" ]; then
        echo -e "${RED}错误: 请指定备份文件${NC}"
        echo "用法: $0 restore <backup_file>"
        exit 1
    fi

    BACKUP_FILE="$1"
    if [ ! -f "$BACKUP_FILE" ]; then
        echo -e "${RED}错误: 备份文件不存在${NC}"
        exit 1
    fi

    echo -e "${YELLOW}警告: 此操作将覆盖现有数据!${NC}"
    read -p "确认继续? (y/n): " confirm
    if [ "$confirm" != "y" ]; then
        echo "已取消"
        exit 0
    fi

    echo -e "${GREEN}正在恢复数据...${NC}"
    cd "$PROJECT_DIR"
    docker-compose down
    rm -rf discourse/data postgres/data redis/data
    tar -xzf "$BACKUP_FILE"
    docker-compose up -d
    echo -e "${GREEN}数据恢复完成${NC}"
}

# 主命令处理
case "$1" in
    start)
        check_docker
        start_services
        ;;
    stop)
        stop_services
        ;;
    restart)
        restart_services
        ;;
    rebuild)
        check_docker
        rebuild_services
        ;;
    logs)
        show_logs
        ;;
    status)
        show_status
        ;;
    backup)
        check_docker
        backup_data
        ;;
    restore)
        check_docker
        restore_data "$2"
        ;;
    *)
        show_help
        ;;
esac
