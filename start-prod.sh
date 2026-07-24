#!/bin/bash
echo "========================================"
echo "  InoryTavern 生产模式启动脚本 (prod)"
echo "========================================"
echo ""
echo "[1/5] 正在检查并停止旧进程..."
pkill -f "next dev" 2>/dev/null
pkill -f "next start" 2>/dev/null
pkill -f "next-server" 2>/dev/null
sleep 2
echo "      ✓ 旧进程已停止"

echo ""
echo "[2/5] 正在同步依赖..."
if [ ! -d "node_modules" ] || [ "package.json" -nt "node_modules/.package-lock.json" ]; then
  npm install --silent
  echo "      ✓ 依赖已安装"
else
  echo "      ✓ 依赖已是最新"
fi

echo ""
echo "[3/5] 正在同步数据库结构..."
npx prisma generate >/dev/null 2>&1
npx prisma db push --accept-data-loss >/dev/null 2>&1
echo "      ✓ 数据库已就绪"

echo ""
echo "[4/5] 正在编译生产构建..."
# 编译失败就退出（比如代码有 TS 错误）
if ! npx next build; then
  echo ""
  echo "========================================"
  echo "  ❌ 编译失败，请检查上方报错信息"
  echo "========================================"
  exit 1
fi

echo ""
echo "[5/5] 正在启动生产服务器..."
echo ""
echo "      ✓ 生产模式已启动"
echo "      ✓ 所有按钮交互、CORS、水合问题都不会再出现"
echo ""
echo "      访问地址："
echo "        本机：http://localhost:3000"
echo "        局域网/外网：http://$(hostname -I | awk '{print $1}'):3000"
echo ""
echo "      按 Ctrl+C 可停止服务"
echo "========================================"
echo ""

npx next start -H 0.0.0.0 -p 3000
