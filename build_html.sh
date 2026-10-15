#!/usr/bin/env sh
set -eu

# このシェルが置かれているディレクトリを基準にする
SCRIPT_DIR="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
cd "$SCRIPT_DIR"

# 仮想環境の有効化
source .venv/bin/activate

# GO_FROG
pyxel package source source/main.py

# html化
pyxel app2html source.pyxapp

# ゲームパッド不要の場合
sed 's/gamepad:[[:space:]]*"enabled"/gamepad: "disabled"/g' source.html > source.html.tmp &&
mv source.html.tmp source.html

# docsへ移動
mv source.html ./docs/index.html
mv source.pyxapp ./docs/GO_FROG.pyxapp
# アナリティクス設定
printf '%s\n' '<script defer src="https://cloud.umami.is/script.js" data-website-id="a4d8746d-447a-4b50-b34e-f4a0542360c5"></script>' >> ./docs/index.html

# appファイルの作成
# pyxel app2exe ./docs/GO_FROG.pyxapp

deactivate