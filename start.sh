#!/bin/bash

echo "🚀 启动 Vue3 炫酷官网项目..."

# 检查 Node.js 版本
echo "📋 检查 Node.js 版本..."
node_version=$(node -v)
echo "当前 Node.js 版本: $node_version"

# 检查 npm 版本
echo "📋 检查 npm 版本..."
npm_version=$(npm -v)
echo "当前 npm 版本: $npm_version"

# 安装依赖
echo "📦 安装项目依赖..."
npm install

if [ $? -eq 0 ]; then
    echo "✅ 依赖安装成功！"
else
    echo "❌ 依赖安装失败，请检查错误信息"
    exit 1
fi

# 启动开发服务器
echo "🌐 启动开发服务器..."
echo "项目将在 http://localhost:3000 启动"
echo "按 Ctrl+C 停止服务器"
npm run dev
