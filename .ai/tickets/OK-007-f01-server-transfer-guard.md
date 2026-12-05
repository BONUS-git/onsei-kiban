# OK-007 F-01 の試行で参照音声を GPU サーバーへ渡す経路の守り（K-005・G-009）
状態: done
M: M1
種類: 設計の文書

## 目的

仕分け 1 の K-005 を決める。F-01 でマスターが GPU サーバーで候補を生成するとき、参照音声（本人の声）を
サーバーへ渡す経路の守り（渡し方・公開しない・置き場・外へ出さない・残さない・書かない）を `.ai/security.md` に置き、
F-01 の「生成の手順」の前提にする。

- 方針（GPU サーバーへの経路はインターネットに公開しない）は ADR-0001 の「影響」にあり、ここで決めるのはその手順の細部なので、ADR は足さない
- 自分の GPU サーバーへ送ることは OQ-001 で決まっているので、マスターに聞くことはなく、OQ は足さない
- 仕分け 1 の K-004（声のデータの置き場の構成の ADR）は、承認待ちの OK-003 の ADR と重なるので、このチケットで扱わない

## 範囲

- 書く: `.ai/security.md`（新規）・`.ai/gaps.md`（G-001 の参照の直し・G-009・G-010）・`.ai/INDEX.md`・
  `.ai/diagrams/usecase.md`・`.ai/diagrams/component.md`（K-005 を指していた注記とラベル）・このチケット
- `.ai/mvp.md` の F-01 と「前提」から `.ai/security.md` への参照は K-005 の残りの部分で、このチケットのすぐ次に mvp.md だけの変更で出す（`.ai/gaps.md` の G-010）
- 変えない: `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/adr/`・`.ai/open-questions.md`・`.ai/brief.md`・
  `scripts/`・済みのチケット。図の見出しの行（FR・ADR・確かめた M）
- コードはないので、テストは足さない。`scripts/check.sh` は `.ai/*.md` が空でないことを確かめるので、`.ai/security.md` もその対象になる

## 受け入れ確認

- [x] `.ai/security.md` に節「F-01 の試行で参照音声を GPU サーバーへ渡す経路」があり、渡し方・公開しない・置き場・外へ出さない・残さない・書かないの 6 つの守りがあり、それぞれに `[assumed]` が付いている
- [x] K-005 のうち `.ai/mvp.md`（F-01 の受け入れ条件と「前提」の「声のデータの送り先」）の参照の直しは、K-005 の残りの部分として `.ai/gaps.md` の G-010 にあり、G-010 に「OK-007 のすぐ次に、次の K や F-01 の生成の手順を作るチケットより前に、mvp.md だけの変更で出す」と書いてある
- [x] `.ai/security.md` の「確かめ方」に、6 つが F-01 の「生成の手順」にすべて入っていることを、その手順を作るチケットの受け入れ確認にする、と書いてある
- [x] `.ai/gaps.md` に G-009（決定・M1・出どころに K-005）と G-010（暫定・M1・mvp.md から security.md への参照）がある。G-001 は F-01 の経路を `.ai/security.md` で指す
- [x] `.ai/INDEX.md` に `security.md` を指す行があり、「GPU サーバーの守り」の行が K-005 ではなく `security.md` を指し、持ち越しの行が G-001〜G-010
- [x] `.ai/diagrams/` と `.ai/INDEX.md` と `.ai/gaps.md` に「まだ決まっていない」がなく、`.ai/diagrams/` に K-005 が残っていない
- [x] 2 つの図の見出しの行（FR・ADR・確かめた M）が変わっていない
- [x] `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/adr/`・`.ai/open-questions.md`・`.ai/brief.md`・`scripts/` に差分がない
- [x] 新しい「要回答」がない（`.ai/open-questions.md` に差分がない）
- [x] 足したファイルと変えたファイルに、個人情報・認証情報・実在の人や団体・ホスト名・アドレス・絶対パスがない（サーバーは `<gpu-host>` などの置き換えの記号で書く）
- [x] `sh scripts/check.sh` が `check: ok` を出す
