#!/usr/bin/env sh
# 核對這個資料夾裡的檔案和 checksums.txt 的 SHA-256 是否一致（macOS / Linux）。
# 用法：把下載的檔案和 checksums.txt 放在同一個資料夾，然後執行
#   sh verify.sh
# 只讀取檔案、計算雜湊並比對，不會連線、不會改動任何東西。
set -eu
dir=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
cd "$dir"
if [ ! -f checksums.txt ]; then
  echo "找不到 checksums.txt，請和下載的檔案放在同一個資料夾。"
  exit 2
fi
if command -v sha256sum >/dev/null 2>&1; then
  sha256sum -c checksums.txt
elif command -v shasum >/dev/null 2>&1; then
  shasum -a 256 -c checksums.txt
else
  echo "找不到 sha256sum 或 shasum。"
  exit 2
fi
