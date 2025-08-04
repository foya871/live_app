#!/bin/bash

# 脚本用于查找并删除 AppImagePath 类中未使用的图片文件
# 风格与 auto_assets.sh 一致，仅处理 assets/images/ 下的资源

set -e

# 定义相对路径（相对于 scripts 目录）
ASSETS_DIR="../assets/images"
CONFIG_DIR="../lib/generate"
APP_IMAGE_PATH_FILE="$CONFIG_DIR/app_image_path.dart"
PROJECT_DIR=".."

echo "当前项目目录：$PROJECT_DIR"

# 确保必要的文件和目录存在
if [ ! -f "$APP_IMAGE_PATH_FILE" ]; then
    echo "错误：$APP_IMAGE_PATH_FILE 不存在"
    exit 1
fi

if [ ! -d "$ASSETS_DIR" ]; then
    echo "错误：$ASSETS_DIR 目录不存在"
    exit 1
fi

echo ">>>>>>>>>>>>>>>>>开始清理未使用的资源文件<<<<<<<<<<<<<<<<<<<"
echo "正在解析 $APP_IMAGE_PATH_FILE..."

# 临时文件存储提取的资源路径
TEMP_FILE=$(mktemp)

# 清理临时文件
trap 'rm -f "$TEMP_FILE"' EXIT

# 提取 AppImagePath 中的所有图片路径
grep "static const String" "$APP_IMAGE_PATH_FILE" | while read -r line; do
    # 提取路径值，如 'assets/images/ai/cancel.png'
    path=$(echo "$line" | sed -E "s/.*= '(.*)';/\1/")
    if [[ $path == assets/images/* ]]; then
        echo "$path" >> "$TEMP_FILE"
    fi
done

if [ ! -s "$TEMP_FILE" ]; then
    echo "未找到任何图片资源路径"
    exit 0
fi

# 统计提取的资源数量
total_resources=$(wc -l < "$TEMP_FILE")
echo "找到 $total_resources 个图片资源路径"

# 检查未使用的资源
unused_count=0
while read -r path; do
    # 获取文件名（不含路径）
    filename=$(basename "$path")
    # 获取 AppImagePath 中的常量名
    const_name=$(grep "'$path'" "$APP_IMAGE_PATH_FILE" | sed -E "s/.*String ([^=]+) =.*/\1/")

    # 在项目中搜索常量名（排除 app_image_path.dart 本身）
    if ! find "$PROJECT_DIR" -type f \( -name "*.dart" ! -path "$APP_IMAGE_PATH_FILE" \) -exec grep -w "$const_name" {} + > /dev/null; then
        # 转换为实际文件路径
        actual_path="$PROJECT_DIR/$path"
        if [ -f "$actual_path" ]; then
            echo "未使用资源：$path ($const_name)"
            # 删除未使用的图片文件
            rm -v "$actual_path"
             echo "已删除：$path ($const_name)"
            ((unused_count++))
        else
            echo "警告：文件 $path 不存在"
        fi
    fi
done < "$TEMP_FILE"

echo "<<<<<<<<<<<<<<<<<<<清理完成<<<<<<<<<<<<<<<<<<<"
echo "共检查 $total_resources 个资源，删除 $unused_count 个未使用的图片文件"