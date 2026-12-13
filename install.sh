#!/usr/bin/env bash
# 安装 wifi-fix 到 ~/.local/bin（可用 PREFIX 覆盖目标目录）
set -euo pipefail

src="$(cd "$(dirname "$0")" && pwd)/wifi-fix"
dest="${PREFIX:-$HOME/.local/bin}"

install -d "$dest"
install -m 0755 "$src" "$dest/wifi-fix"
echo "已安装到 $dest/wifi-fix"

case ":$PATH:" in
  *":$dest:"*) ;;
  *) echo "提示：$dest 不在 PATH 中，请加入 PATH 后重开终端。" ;;
esac

echo "直接运行 wifi-fix 打开菜单，或 wifi-fix status 查看状态。"
