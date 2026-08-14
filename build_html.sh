###########
# 
###########

# pyxapp作成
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

# appファイルの作成
# pyxel app2exe ./docs/GO_FROG.pyxapp