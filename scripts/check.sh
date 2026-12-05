#!/bin/sh
# このレポジトリの確認の入り口（SEC-056）。秘書の変更のジョブは、これが通らないとマージに進めない。
# ネットワークなしで動くこと。コードとテストが増えたら、ここから動かす。
set -eu
cd "$(dirname "$0")/.."

test -s .ai/brief.md
test -s LICENSE
for f in .ai/*.md .ai/adr/*.md .ai/reviews/*.md; do
    [ -e "$f" ] || continue
    test -s "$f" || { echo "空の文書: $f" >&2; exit 1; }
done
# 声のデータ（音声のファイル・VoiceAssets/）がレポジトリにないこと（ADR-0003・K-004）と、その点検のテスト
sh scripts/check-voice-assets.sh .
sh scripts/test-check-voice-assets.sh
echo "check: ok"
