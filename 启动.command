#!/bin/bash
# 双击此文件即可在浏览器里打开 demo。
# 会自动启动本地服务器（端口 8780），然后用默认浏览器打开。

set -e
cd "$(dirname "$0")"

PORT=8780

# 如果端口被占用，往后找空闲端口
while lsof -i TCP:$PORT -sTCP:LISTEN >/dev/null 2>&1; do
  PORT=$((PORT + 1))
done

# 先打开浏览器再启动服务（用 sleep 确保服务已起）
(
  sleep 1
  open "http://localhost:$PORT/index.html"
) &

echo ""
echo "=============================================="
echo "  全球有礼 · 搜索优化方案 · 交互 Demo"
echo "=============================================="
echo "  地址: http://localhost:$PORT/index.html"
echo "  关闭此窗口即可停止服务。"
echo "=============================================="
echo ""

python3 -m http.server $PORT
