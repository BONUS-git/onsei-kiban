#!/bin/sh
# scripts/check-voice-assets.sh のテスト（ADR-0003・K-004）。ネットワークなし。
# ファイルは空か偽のテキストで、本物の音声は使わない。commit しないので git の利用者の設定は要らない。
set -eu
cd "$(dirname "$0")/.."
checker="$(pwd)/scripts/check-voice-assets.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT INT TERM

n=0
fail=0

# case_git <期待: pass|fail> <名前> <ファイル...>: 一時レポジトリに git add -f して点検する
case_git() {
    expect=$1; name=$2; shift 2
    n=$((n + 1))
    d="$tmp/git$n"
    mkdir -p "$d"
    git -C "$d" init -q
    for f in "$@"; do
        mkdir -p "$d/$(dirname "$f")"
        echo "fake" > "$d/$f"
        git -C "$d" add -f -- "$f"
    done
    judge "$expect" "git: $name" "$d"
}

# case_dir <期待> <名前> <ファイル...>: git でないディレクトリで点検する
case_dir() {
    expect=$1; name=$2; shift 2
    n=$((n + 1))
    d="$tmp/dir$n"
    mkdir -p "$d"
    for f in "$@"; do
        mkdir -p "$d/$(dirname "$f")"
        echo "fake" > "$d/$f"
    done
    judge "$expect" "dir: $name" "$d"
}

judge() {
    if sh "$checker" "$3" 2>/dev/null; then got=pass; else got=fail; fi
    if [ "$got" != "$1" ]; then
        echo "FAIL: $2（期待 $1・結果 $got）" >&2
        fail=1
    fi
}

case_git pass "README だけ" README.md
case_git pass "名前に wav を含むテキスト" notes/wav.txt
case_git pass "voice-assets という名前の文書" docs/voice-assets.md
case_git fail "wav" a.wav
case_git fail "大文字の FLAC" sub/b.FLAC
case_git fail "mp3" c.mp3
case_git fail "m4a（Mac の標準の録音の形式）" rec/ref.m4a
case_git fail "大文字の AIFF" d.AIFF
case_git fail "aif" e.aif
case_git fail "caf" f.caf
case_git fail "ogg" g.ogg
case_git fail "opus" h.opus
case_git fail "aac" i.aac
case_git pass "名前に m4a を含むテキスト" notes/m4a-memo.txt
case_git fail "日本語の名前の m4a" 録音/参照音声.m4a
case_git fail "日本語の名前の大文字の WAV" 声.WAV
case_git pass "日本語の名前のテキスト" 録音/メモ.txt
case_git fail "途中の VoiceAssets/" x/VoiceAssets/readme.txt
case_git fail "最上位の VoiceAssets/" VoiceAssets/take.txt
case_dir pass "git でない・音声なし" README.md
case_dir fail "git でない・wav あり" rec/take.wav
case_dir fail "git でない・日本語の名前の m4a" 録音/参照音声.m4a

[ "$fail" -eq 0 ] || exit 1
echo "test-check-voice-assets: ok"
