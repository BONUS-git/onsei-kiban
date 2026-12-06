# 地図（INDEX）

読む順は CLAUDE.md の「読む順」: この地図 → 図 `.ai/diagrams/` → 文書の節（地図が指すところだけ）。
パスは `.ai/` から書き、バッククォートで囲む（例 `.ai/brief-map.md`）。リンクにするときは `.ai/` からの相対にする。

`.ai/README.md` の表にあっても、まだない文書は載せない。新しい文書・図・ADR を足した変更が、同じ変更でここに行を足す `[assumed]`。

## 知りたいこと → 図 → 文書の節

図がない行は `—`。

| 知りたいこと | 図 | 文書の節 |
|---|---|---|
| 構想の原文 | — | `.ai/brief.md` |
| ブリーフの節がどの F に当たるか・入れないか | — | `.ai/brief-map.md` |
| 中心の体験と M1 の範囲・順 | `.ai/diagrams/usecase.md` | `.ai/mvp.md`「中心の体験」「M1 の機能（中心の体験の一続きの順）」 |
| M1 に入れない機能 | — | `.ai/mvp.md`「入れない機能」・`.ai/gaps.md` G-007 |
| 誰が何をするか（マスターの手元の作業とジョブ・システムの処理） | `.ai/diagrams/usecase.md`（UC-01〜UC-20） | `.ai/mvp.md` 各 F の「ジョブが作るもの」「マスターが確かめるもの」・「前提」の「完了の判定」 |
| 部品と境界（Mac・GPU サーバー・Adapter・共通 API・BONUS） | `.ai/diagrams/component.md` | `.ai/adr/0001-voice-data-processing.md`（ADR-0001）・`.ai/adr/0002-python-core-cli-api.md`（ADR-0002）・`.ai/mvp.md` F-07・F-09 |
| 端末・部品の数と実行の単位・主な技術（言語と実行環境） | `.ai/diagrams/component.md` | `.ai/adr/0002-python-core-cli-api.md`（ADR-0002）・`.ai/mvp.md`「前提」の「技術の細部」・`.ai/gaps.md` G-013（mvp.md の「画面」の書き方） |
| 声のデータを処理する場所と外部のサービス | `.ai/diagrams/component.md` | `.ai/adr/0001-voice-data-processing.md`（ADR-0001）・`.ai/open-questions.md` OQ-001・`.ai/mvp.md`「前提」の「声のデータの送り先」 |
| 声のデータの置き場（レポジトリの外） | `.ai/diagrams/component.md`（レポジトリの外の枠） | `.ai/adr/0003-voice-assets-outside-repo.md`（ADR-0003）・`.ai/security.md`「声のデータの置き場（レポジトリの外）」・`.ai/gaps.md` G-011・G-012・`.ai/mvp.md`「前提」の「声のデータの置き場」・`.ai/triage.md` 仕分け 1 の K-004・`scripts/check.sh` |
| 録音データのバックアップとアクセス | — | `.ai/gaps.md` G-004 |
| ライセンス | — | `.ai/mvp.md`「前提」の「ライセンス」・`.ai/open-questions.md` OQ-002・`.ai/gaps.md` G-003 |
| 方式の比較と採用（F-01・ゲート） | `.ai/diagrams/usecase.md`（UC-01〜UC-03・UC-10・UC-20） | `.ai/mvp.md` F-01・「前提」の「ゲート」「技術の細部」 |
| 台本（形式・生成・管理） | `.ai/diagrams/usecase.md`（UC-04・UC-11〜UC-13）・`.ai/diagrams/component.md` | `.ai/mvp.md` F-02・F-03・F-04 |
| 録音と品質チェック | `.ai/diagrams/usecase.md`（UC-05・UC-06・UC-14・UC-15） | `.ai/mvp.md` F-05・F-06・`.ai/gaps.md` G-005 |
| 声の設定と合成 | `.ai/diagrams/component.md`（Voice Profile・合成と記録・Adapter） | `.ai/mvp.md` F-07・F-08 |
| GPU サーバーの守り | `.ai/diagrams/component.md`（LAN の中だけの枠） | 常駐の合成は `.ai/mvp.md` F-07・`.ai/gaps.md` G-001。F-01 の試行で参照音声を渡す経路は `.ai/security.md`「F-01 の試行で参照音声を GPU サーバーへ渡す経路」・`.ai/gaps.md` G-009・G-010 |
| セキュリティの守り（声のデータ・経路） | `.ai/diagrams/component.md`・`.ai/diagrams/usecase.md`（UC-20 → UC-19） | `.ai/security.md` |
| 共通 API と BONUS からの呼び出し | `.ai/diagrams/usecase.md`（UC-18）・`.ai/diagrams/component.md`（共通 API） | `.ai/mvp.md` F-09・`.ai/gaps.md` G-002 |
| 通知・モデル更新の運用 | — | `.ai/gaps.md` G-006 |
| マスターに聞くこと・決まったこと | — | `.ai/open-questions.md` |
| 持ち越し（暫定・後回し・決定） | — | `.ai/gaps.md`（G-001〜G-013） |
| 仕分けの結果 | — | `.ai/triage.md`（最新の回が上） |
| 決定の記録 | — | `.ai/adr/README.md`（書き方）・ADR-0001（`.ai/adr/0001-voice-data-processing.md`。声のデータを処理する場所）・ADR-0002（`.ai/adr/0002-python-core-cli-api.md`。端末・部品の構成と主な技術）・ADR-0003（`.ai/adr/0003-voice-assets-outside-repo.md`。声のデータの置き場） |
| 段階の評価とレビュー（指摘と行き先） | — | `.ai/reviews/0001-phase-evaluation-2026-12-05.md`（2026-12-05 の段階の評価。R-001〜R-011） |
| 変更の単位 | — | `.ai/tickets/`（gaps の行を受け持つチケットは題に G-NNN を持つ。M1 の行と受け持つチケットの対応は `.ai/tickets/OK-011-gaps-tickets.md` の「M1 の gaps の行と受け持つチケット」） |
| 進捗 | — | `.ai/status.md`（秘書が書く） |
| 文書の一覧と役割 | — | `.ai/README.md` |

## 図

FR がまだないので、FR の列には `.ai/mvp.md` の M1 の機能の番号（F-NN）を書く `[assumed]`（各図の本文の `[assumed]` の行と同じ）。

| 図 | 描くもの | FR | ADR | 確かめた M |
|---|---|---|---|---|
| `.ai/diagrams/usecase.md` | 利用者とユースケース・手元の作業とジョブ・システムの分かれ目 | F-01〜F-09 | 0001・0002・0003 | M1 |
| `.ai/diagrams/component.md` | 部品・データの置き場・外との境界 | F-01〜F-09 | 0001・0002・0003 | M1 |
