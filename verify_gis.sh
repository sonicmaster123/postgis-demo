#!/bin/bash

set -e

echo "🔍 开始验证 PostGIS 安装..."

# 检查 1: postgis 扩展版本
echo "📋 检查 1: postgis 扩展版本"
POSTGIS_EXTVERSION=$(psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -t -c "SELECT extversion FROM pg_extension WHERE extname='postgis';")
if [ -z "$POSTGIS_EXTVERSION" ]; then
    echo "❌ 错误: 未找到 postgis 扩展"
    exit 1
fi
echo "✅ postgis 扩展版本: $POSTGIS_EXTVERSION"

# 检查 2: PostGIS 函数版本
echo "📋 检查 2: PostGIS 函数版本"
POSTGIS_VERSION=$(psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -t -c "SELECT PostGIS_version();")
if [ -z "$POSTGIS_VERSION" ]; then
    echo "❌ 错误: PostGIS_version() 函数执行失败"
    exit 1
fi
echo "✅ PostGIS 函数版本: $POSTGIS_VERSION"

# 检查 3: 空间函数执行
echo "📋 检查 3: 空间函数执行"
DISTANCE_RESULT=$(psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" -t -c "SELECT ST_DistanceSphere(ST_MakePoint(0,0), ST_MakePoint(1,1));")
if [ -z "$DISTANCE_RESULT" ]; then
    echo "❌ 错误: 空间函数执行失败"
    exit 1
fi
echo "✅ 距离计算结果: $DISTANCE_RESULT"

# 所有检查通过
echo "✅ PostGIS 正常"
exit 0