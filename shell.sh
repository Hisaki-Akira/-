#!/bin/bash
HTML_PATH="$(cd "$(dirname "$0")" && pwd)/fakevideo.html"

# パッシブポップアップ（通知風）ではなく、ボタン付きのメッセージを出す
kdialog --title "Goooooooooooooooooooooooooooooooogle" --yesno "無料最高アニメ動画！\n今すぐCheck！" --yes-label "確認する" --no-label "閉じる"

# 「確認する（Yes）」が押されたら終了ステータスが 0 になる
if [ $? -eq 0 ]; then
    xdg-open "$HTML_PATH"
fi
