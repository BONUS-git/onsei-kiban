#!/bin/sh
# 声のデータがレポジトリにないことを確かめる（ADR-0003・K-004）。
# 使い方: sh scripts/check-voice-assets.sh <dir>
# <dir> が git の作業ツリーなら追跡しているファイルを、そうでなければ .git を除くすべてのファイルを見る。
# 音声のファイル（*.wav・*.flac・*.mp3・*.m4a・*.aiff・*.aif・*.caf・*.ogg・*.opus・*.aac。大文字小文字を区別しない）か VoiceAssets/ の下のものがあれば失敗する。
set -eu

dir=${1:?使い方: sh scripts/check-voice-assets.sh <dir>}

if git -C "$dir" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    # core.quotePath=false と -z で、日本語や改行を含む名前も引用符や 8 進数に変えずにそのまま見る
    list=$(git -C "$dir" -c core.quotePath=false ls-files -c -z | tr '\0' '\n')
else
    list=$(cd "$dir" && find . -path ./.git -prune -o -type f -print | sed 's|^\./||')
fi

found=$(printf '%s\n' "$list" | LC_ALL=C grep -Ei '\.(wav|flac|mp3|m4a|aiff|aif|caf|ogg|opus|aac)$|(^|/)VoiceAssets/' || true)
if [ -n "$found" ]; then
    printf '%s\n' "$found" | while IFS= read -r p; do
        echo "声のデータがレポジトリにある（ADR-0003）: $p" >&2
    done
    exit 1
fi
exit 0
