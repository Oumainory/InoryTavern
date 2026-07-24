#!/bin/bash
echo "========================================"
echo "  InoryTavern 开发模式启动脚本 (dev)"
echo "========================================"
echo ""
echo "[1/3] 正在检查并停止旧进程..."
pkill -f "next dev" 2>/dev/null
pkill -f "next-server" 2>/dev/null
sleep 2
echo "      ✓ 旧进程已停止"

echo ""
echo "[2/3] 正在同步数据库结构..."
npx prisma generate >/dev/null 2>&1
npx prisma db push --accept-data-loss >/dev/null 2>&1
echo "      ✓ 数据库已就绪"

echo ""
echo "[3/3] 正在启动 Next.js 开发服务器..."
echo ""
echo "      ⚠  注意：开发模式有 HMR 热重载，每次保存代码会自动刷新"
echo "      ⚠  适合调试代码；正式对外服务请用 ./start-prod.sh"
echo ""
echo "      访问地址："
echo "        本机：http://localhost:3000"
echo "        局域网/外网：http://$(hostname -I | awk '{print $1}'):3000"
echo ""
echo "      按 Ctrl+C 可停止服务"
echo "========================================"
echo ""

# 关键：NEXT_ALLOWED_DEV_ORIGINS='*' 放行所有来源，
# 解决 Next 16 dev 模式默认拦截外网 JS 脚本导致按钮失灵的问题
export NEXT_ALLOWED_DEV_ORIGINS='*'
npm run dev -- -H 0.0.0.0 -p 3000
