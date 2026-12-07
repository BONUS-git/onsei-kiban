# OK-020 R-018 OK-015〜OK-017 の受け入れ確認を FR と roadmap につなぎ直す（G-020）
状態: open
M: M1
種類: 指摘の対応

## 目的

`.ai/reviews/0004-phase-evaluation-2026-12-08.md` の R-018（E-022）を直す。`.ai/gaps.md` の G-020（M1）を受け持ち、
「決定」にする。作る中身は G-020 の理由のとおり: OK-015〜OK-017 の受け入れ確認は FR と roadmap がないうちに書いたので、
各項目に受け持つ FR の番号を書き、FR と食い違う項目を直し、`.ai/roadmap.md` §4 の表のそれぞれの行とそろえる。

- 依存: `.ai/requirements.md` の FR と `.ai/roadmap.md` の M1 の行（と §4 の表）を置く変更
- OK-015〜OK-017 は、このチケットが done になってから着手する（このチケットで、それぞれの依存の行に OK-020 を足す）

## 範囲

- 書く: `.ai/tickets/OK-015-voice-dir-config.md`・`.ai/tickets/OK-016-f07-voice-profile.md`・
  `.ai/tickets/OK-017-f09-common-api.md` の受け入れ確認と依存の行・`.ai/roadmap.md` §4 の表の OK-015〜OK-017 の行・
  `.ai/gaps.md` の G-020 の行・`.ai/tickets/OK-011-gaps-tickets.md` の対応表（G-020 の行）・このチケット
- 変えない: `.ai/mvp.md`・`.ai/brief.md`・`.ai/status.md`・`.ai/triage.md`（仕分けのジョブが書く）・`.ai/adr/`・
  `.ai/open-questions.md`・コード
- OK-015〜OK-017 の範囲（作るもの）は変えない。直すのは受け入れ確認の項目と FR・roadmap とのつながりだけ

## 受け入れ確認

- [ ] `.ai/requirements.md` と `.ai/roadmap.md` があり、`.ai/roadmap.md` に M1 の行と §4 の表がある
- [ ] OK-015〜OK-017 の受け入れ確認の各項目に、`.ai/requirements.md` にある `FR-NNN` が書いてある
- [ ] OK-015〜OK-017 の受け入れ確認に、書いた FR と食い違う項目がない
- [ ] `.ai/roadmap.md` §4 の表の OK-015〜OK-017 の行の FR が、各チケットの受け入れ確認に書いた FR とそろっている
- [ ] OK-015〜OK-017 の「依存」の行に OK-020 がある
- [ ] `.ai/gaps.md` の G-020 の仕分けが「決定」で、理由がこのチケットを指し、「そのチケットを切る時期」の文がない
- [ ] `.ai/tickets/OK-011-gaps-tickets.md` の対応表に G-020 → OK-020 の行がある
- [ ] このチケットと OK-015〜OK-017 の受け入れ確認に「持ち越し」「次に触る変更で直す」の項目がない
- [ ] `.ai/mvp.md`・`.ai/adr/`・`.ai/status.md`・`.ai/open-questions.md` に、この変更の差分がない
- [ ] 変えた文書に個人情報・ホスト名・ユーザー名を含む絶対パスがない
- [ ] `sh scripts/check.sh` が `check: ok` を出す
