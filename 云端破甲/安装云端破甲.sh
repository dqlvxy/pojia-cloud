#!/usr/bin/env bash
# 安装云端破甲（macOS / Linux）
# 用法：curl -fsSL "https://raw.githubusercontent.com/dqlvxy/pojia-cloud/main/%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2/%E5%AE%89%E8%A3%85%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2.sh" | bash
set -e

基址="https://raw.githubusercontent.com/dqlvxy/pojia-cloud/main/%E4%BA%91%E7%AB%AF%E7%A0%B4%E7%94%B2"
临时文件="${TMPDIR:-/tmp}/云端安装器.py"

curl -fsSL "$基址/%E4%BA%91%E7%AB%AF%E5%AE%89%E8%A3%85%E5%99%A8.py" -o "$临时文件"

if command -v python3 >/dev/null 2>&1; then
    python3 "$临时文件" 破甲
elif command -v python >/dev/null 2>&1; then
    python "$临时文件" 破甲
else
    echo "未找到 Python 3。请先安装 Python 3 后重试。"
    exit 1
fi
