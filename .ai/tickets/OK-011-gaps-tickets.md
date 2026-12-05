# OK-011 R-004 M1 の gaps の行を受け持つチケットを切る
状態: done
M: M1
種類: 指摘の対応

## 目的

秘書の段階の評価（`.ai/reviews/0001-phase-evaluation-2026-12-05.md` の R-004・E-009）を直す。M1 に向かう
`.ai/gaps.md` の行（G-001〜G-004・G-008〜G-012）のそれぞれに、題にその G-NNN を持つチケットを置く。

## 範囲

- 書く: `.ai/tickets/OK-006-index-map.md` と `.ai/tickets/OK-007-f01-server-transfer-guard.md` の題の行
  （G-NNN を足すだけ。状態と受け入れ確認は変えない）・G-001〜G-004・G-012 を受け持つ新しいチケット・
  `.ai/INDEX.md` の「変更の単位」の行・`.ai/tickets/OK-012-f01-guard-references.md` の目的・範囲・受け入れ確認
  （G-011 の mvp.md の参照の直しを足す。題と状態は変えない）・`.ai/tickets/OK-015-voice-dir-config.md` の順の行・
  `.ai/tickets/OK-009-voice-assets-outside-repo.md` の持ち越しの文（直しを受け持つ OK-012 を指す）・このチケット
- G-001 は F-07、G-002 は F-09、G-003 は F-01 を作るチケットとして切り、G-004（バックアップとアクセス）は
  F-01 で参照音声を録る前に文書に入れるチケットとして切る。G-012 は声のデータの置き場の設定を読む部品を作るチケットとして切る
- G-010 は OK-012、G-011 は OK-009 が受け持つ（どちらも題にその G-NNN を持つ）。G-011 の行に残る `.ai/mvp.md` の
  「前提」の「声のデータの置き場」を ADR-0003 への参照にする直しは、mvp.md の参照を直す OK-012 の範囲と受け入れ確認に足す
  （どちらも mvp.md の範囲を変えない参照の直しで、まとめれば確かめ済みが外れるのは 1 回で済む）
- 変えない: `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/brief.md`・`.ai/open-questions.md`・`.ai/gaps.md`・
  OK-003（承認待ち）・OK-008

## M1 の gaps の行と受け持つチケット

| G | 仕分け | 受け持つチケット |
|---|---|---|
| G-001 | 暫定 | `.ai/tickets/OK-016-f07-voice-profile.md`（F-07） |
| G-002 | 暫定 | `.ai/tickets/OK-017-f09-common-api.md`（F-09） |
| G-003 | 暫定 | `.ai/tickets/OK-014-f01-method-comparison.md`（F-01） |
| G-004 | 暫定 | `.ai/tickets/OK-013-recording-backup-access.md`（F-01 で録る前の文書） |
| G-008 | 決定 | `.ai/tickets/OK-006-index-map.md` |
| G-009 | 決定 | `.ai/tickets/OK-007-f01-server-transfer-guard.md`（手順に 6 つの守りを入れることは OK-014 の受け入れ確認） |
| G-010 | 暫定 | `.ai/tickets/OK-012-f01-guard-references.md` |
| G-011 | 決定 | `.ai/tickets/OK-009-voice-assets-outside-repo.md`（残る `.ai/mvp.md` の「声のデータの置き場」の参照の直しは `.ai/tickets/OK-012-f01-guard-references.md` の受け入れ確認） |
| G-012 | 暫定 | `.ai/tickets/OK-015-voice-dir-config.md` |

新しいチケットの順と依存（`.ai/mvp.md` の「最初に通す流れ」の順）: OK-013 → OK-014（OK-012 のあと）→ F-01 のゲート →
F-02〜F-04（台本）→ OK-008 → OK-015（置き場の設定を読む部品）→ F-05・F-06（録音）→ OK-016（F-07。F-05 のあと）→
F-08 → OK-017（F-09）。OK-015 は声のデータの置き場を最初に読み込む部品で（G-012）、F-05 の録音の保存はこれを使う。
そのため F-05 のチケットを切るときは、依存に OK-015 を書き、置き場を自分で読み込まずに OK-015 の部品を使うことを
受け入れ確認に入れる。F-02〜F-06・F-08 は gaps の行ではないので、このチケットでは切らない。

## チケットにしない行

- M1 に向かう行のうち、記録だけの行や外の作業を待つだけの行（ジョブが作るもののない行）はない。そのため、
  M1 の行はすべて上の表のチケットが受け持つ
- G-008・G-009・G-011 は「決定」の行で、決めたチケット（OK-006・OK-007・OK-009）の題にその G-NNN を持たせて
  受け持たせる。新しいチケットは切らない
- G-010 は OK-012 が受け持つので、新しいチケットは切らない
- G-005〜G-007 は向かう M が M2 の行なので、このチケットの対象の外

## 受け入れ確認

- [x] `.ai/tickets/OK-006-index-map.md` の 1 行目の題に G-008 がある
- [x] `.ai/tickets/OK-007-f01-server-transfer-guard.md` の 1 行目の題に G-009 がある
- [x] G-001・G-002・G-003・G-004・G-012 のそれぞれを受け持つ `状態: open`・`M: M1` のチケットがあり、1 行目の題に
      その G-NNN を 1 つ持つ
- [x] `.ai/tickets/OK-012-f01-guard-references.md` の 1 行目の題に G-010 があり、`.ai/tickets/OK-009-voice-assets-outside-repo.md`
      の 1 行目の題に G-011 がある
- [x] M1 に向かう `.ai/gaps.md` の行（G-001〜G-004・G-008〜G-012）のそれぞれが、ちょうど 1 枚のチケットの 1 行目の題にある
- [x] 新しいチケットの受け入れ確認が、読んで確かめられる事実で書いてあり、「持ち越し」の項目がない
- [x] F-01 を作るチケット（G-003）の受け入れ確認に、`.ai/security.md` の節「F-01 の試行で参照音声を GPU サーバーへ
      渡す経路」の 6 つの守りが手順に入っていることがある（G-009）
- [x] G-011 の行に残る `.ai/mvp.md` の「声のデータの置き場」の参照の直しが、`.ai/tickets/OK-012-f01-guard-references.md`
      の範囲と受け入れ確認にあり、上の表の G-011 の行がそのチケットを指す
- [x] 上の順の行で OK-015 が F-05 より前にあり、F-05 のチケットが OK-015 に依存することが書いてある
- [x] このチケットに節「チケットにしない行」があり、新しいチケットを切らない行とその理由が書いてある
- [x] `.ai/INDEX.md` の「変更の単位」の行が、gaps の行と受け持つチケットの対応としてこのチケットを指す
- [x] `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/brief.md`・`.ai/gaps.md`・OK-008 に差分がない
- [x] 新しい「要回答」がない（`.ai/open-questions.md` に差分がない）
- [x] 足したファイルと変えたファイルに、個人情報・認証情報・実在の人や団体・ホスト名・絶対パスがない
- [x] `sh scripts/check.sh` が `check: ok` を出す
