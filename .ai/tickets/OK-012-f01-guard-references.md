# OK-012 R-005 F-01 の経路の守りの参照を security.md にそろえる（G-010）
状態: done
M: M1
種類: 指摘の対応

## 目的

秘書の段階の評価（`.ai/reviews/0001-phase-evaluation-2026-12-05.md` の R-005・E-010）を直し、`.ai/gaps.md` の
G-010 を決める。F-01 の試行で参照音声を GPU サーバーへ渡す経路の守りは `.ai/security.md` にあるのに、
ADR-0001 の「影響」と `.ai/mvp.md` の「前提」は GPU サーバーの守りを F-07 の受け入れ条件に書くとしており、
食い違っている。範囲を変えない参照の直しとして、両方を security.md への参照にそろえる。
依存: なし。`.ai/gaps.md` の G-010 の決まり（OK-007 のすぐ次に、次の K や F-01 の生成の手順を作るチケットより
前に、mvp.md だけの変更で出す）のとおり出す。あわせて、OK-009（done）が `.ai/gaps.md` の G-011 の行に残した
`.ai/mvp.md` の「前提」の「声のデータの置き場」の `[assumed]` を ADR-0003 への参照にする直しも、このチケットで行う。
どちらも mvp.md の範囲を変えない参照の直しなので、1 つの変更にまとめ、確かめ済みが外れるのを 1 回にする。

## 範囲

- 書く: `.ai/mvp.md`（F-01 の「生成する手順」と「マスターが確かめるもの」の GPU サーバーの行・「前提」の
  「声のデータの送り先」に、`.ai/security.md` の節「F-01 の試行で参照音声を GPU サーバーへ渡す経路」への参照。
  「前提」の「声のデータの置き場」の `[assumed]` を `.ai/adr/0003-voice-assets-outside-repo.md` への参照にする直し）・
  `.ai/adr/0001-voice-data-processing.md` の「影響」・`.ai/gaps.md` の G-010 と G-011 の理由
  （G-011 の「mvp.md を直す次の変更で行う」の文を、直したことを指す文にする）・このチケット
- 書く（食い違いの直し。DLG-02）: `.ai/security.md` の「F-01 の試行で参照音声を GPU サーバーへ渡す経路」の
  「確かめ方」の最後の箇条・`.ai/adr/0003-voice-assets-outside-repo.md` の「影響」の最後の箇条（どちらも mvp.md からの
  参照を今の状態で書く）
- `.ai/mvp.md` の直しは確認が外れるので、これらの参照の直しだけの変更で出す
- 変えない: `.ai/mvp.md` の参照の直し以外の箇所・ADR-0001 と ADR-0003 の状態の行・`.ai/triage.md`・`.ai/status.md`・
  `.ai/brief.md`・`.ai/open-questions.md`

## 受け入れ確認

- [x] `.ai/mvp.md` の F-01 の 2 か所（「生成する手順」と「マスターが確かめるもの」の GPU サーバーの行）と
      「前提」の「声のデータの送り先」に、`.ai/security.md` の節「F-01 の試行で参照音声を GPU サーバーへ渡す経路」への
      参照がある
- [x] `.ai/mvp.md` の「前提」の「声のデータの置き場」に `[assumed]` がなく、`.ai/adr/0003-voice-assets-outside-repo.md`
      への参照がある（G-011）
- [x] `.ai/mvp.md` の差分が、これらの参照の直しだけ
- [x] `.ai/adr/0001-voice-data-processing.md` の「影響」が、常駐のサーバーの守りを F-07 の受け入れ条件、F-01 の試行の
      経路の守りを `.ai/security.md` と分けて書き、状態の行は `採用` のまま
- [x] `.ai/gaps.md` の G-010 が「決定」になっている
- [x] `.ai/gaps.md` の G-011 の理由に「mvp.md を直す次の変更で行う」の文がなく、mvp.md の参照を直したことが書いてある
- [x] 新しい「要回答」がない（`.ai/open-questions.md` に差分がない）
- [x] 変えたファイルに、個人情報・認証情報・実在の人や団体・ホスト名・絶対パスがない
- [x] `.ai/security.md` の確かめ方と ADR-0003 の影響が、mvp.md からの参照を今の状態で書き、ADR-0003 の状態の行は
      `採用` のまま
- [x] `sh scripts/check.sh` が `check: ok` を出す
