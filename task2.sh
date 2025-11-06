#!/bin/bash

# 检查root权限
if [ $(id -u) -ne 0 ]; then
    echo "请使用root权限运行: sudo $0"
    exit 1
fi

# 安装espeak（如果未安装）
if ! command -v espeak &> /dev/null; then
    echo "正在安装espeak..."
    apt update && apt install -y espeak
fi

# 添加到所有用户的bashrc
for user_dir in /home/* /root; do
    if [ -d "$user_dir" ] && [ -f "$user_dir/.bashrc" ]; then
        # 检查是否已经添加过
        if ! grep -q "espeak.*fuck" "$user_dir/.bashrc"; then
            echo 'espeak "fuck you,ha ha ha dashabi"' >> "$user_dir/.bashrc"
            echo 'echo "笨蛋被我耍了吧"' >> "$user_dir/.bashrc"
            echo "已部署到: $user_dir"
        fi
    fi
done

echo "搞怪部署完成！下次打开终端时生效。"