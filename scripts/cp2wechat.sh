#!/bin/bash
# 1. 确保目标目录存在
TARGET_DIR="/home/tom/Downloads/wechat_shared"
mkdir -p "$TARGET_DIR"

# 2. 循环处理所有传入的文件
for f in "$@"; do
    # 健壮性检查：如果文件不存在则跳过
    [ ! -e "$f" ] && continue

    # 提取后缀和基础名
    ext="${f##*.}"
    filename="$(basename "$f")"

    if [ "$ext" = "$filename" ]; then
        ext=""
    else
        ext=".$ext"
    fi

    # 3. 拷贝并重命名至特定文件夹
    cp -r "$f" "$TARGET_DIR/$(date +%Y%m%d_%H%M%S_%N)$ext"
done
