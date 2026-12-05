# OK-011 R-004 M1 の gaps の行を受け持つチケットを切る
状態: open
M: M1
種類: 指摘の対応

## 目的

秘書の段階の評価（`.ai/reviews/0001-phase-evaluation-2026-12-05.md` の R-004・E-009）を直す。M1 に向かう
`.ai/gaps.md` の行（G-001〜G-004・G-008〜G-010）のそれぞれに、題にその G-NNN を持つチケットを置く。

## 範囲

- 書く: `.ai/tickets/OK-006-index-map.md` と `.ai/tickets/OK-007-f01-server-transfer-guard.md` の題の行
  （G-NNN を足すだけ。状態と受け入れ確認は変えない）・G-001〜G-004 を受け持つ新しいチケット・このチケット
- G-001 は F-07、G-002 は F-09、G-003 は F-01 を作るチケットとして切り、G-004（バックアップとアクセス）は
  F-01 で参照音声を録る前に文書に入れるチケットとして切る
- G-010 は OK-012 が受け持つ（題に G-010 を持つ）
- 変えない: `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/brief.md`・`.ai/open-questions.md`・`.ai/gaps.md`

## 受け入れ確認

- [ ] `.ai/tickets/OK-006-index-map.md` の 1 行目の題に G-008 がある
- [ ] `.ai/tickets/OK-007-f01-server-transfer-guard.md` の 1 行目の題に G-009 がある
- [ ] G-001・G-002・G-003・G-004 のそれぞれを受け持つ `状態: open`・`M: M1` のチケットがあり、1 行目の題に
      その G-NNN を 1 つ持つ
- [ ] `.ai/tickets/OK-012-f01-guard-references.md` の 1 行目の題に G-010 がある
- [ ] 新しいチケットの受け入れ確認が、読んで確かめられる事実で書いてある
- [ ] F-01 を作るチケット（G-003）の受け入れ確認に、`.ai/security.md` の節「F-01 の試行で参照音声を GPU サーバーへ
      渡す経路」の 6 つの守りが手順に入っていることがある（G-009）
- [ ] 新しい「要回答」がない（`.ai/open-questions.md` に差分がない）
- [ ] 足したファイルと変えたファイルに、個人情報・認証情報・実在の人や団体・ホスト名・絶対パスがない
- [ ] `sh scripts/check.sh` が `check: ok` を出す
