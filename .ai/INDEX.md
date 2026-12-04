# 地図（INDEX）

読む順は CLAUDE.md の「読む順」: この地図 → 図 `diagrams/` → 文書の節（地図が指すところだけ）。
パスは `.ai/` からの相対で書く。

`.ai/README.md` の表にあっても、まだない文書は載せない。新しい文書・図・ADR を足した変更が、同じ変更でここに行を足す `[assumed]`。

## 知りたいこと → 図 → 文書の節

図がない行は `—`。

| 知りたいこと | 図 | 文書の節 |
|---|---|---|
| 構想の原文 | — | `brief.md` |
| ブリーフの節がどの F に当たるか・入れないか | — | `brief-map.md` |
| 中心の体験と M1 の範囲・順 | `diagrams/usecase.md` | `mvp.md`「中心の体験」「M1 の機能（中心の体験の一続きの順）」 |
| M1 に入れない機能 | — | `mvp.md`「入れない機能」・`gaps.md` G-007 |
| 誰が何をするか（マスターの手元の作業とジョブ・システムの処理） | `diagrams/usecase.md`（UC-01〜UC-20） | `mvp.md` 各 F の「ジョブが作るもの」「マスターが確かめるもの」・「前提」の「完了の判定」 |
| 部品と境界（Mac・GPU サーバー・Adapter・共通 API・BONUS） | `diagrams/component.md` | ADR-0001・`mvp.md` F-07・F-09 |
| 声のデータを処理する場所と外部のサービス | `diagrams/component.md` | ADR-0001・`open-questions.md` OQ-001・`mvp.md`「前提」の「声のデータの送り先」 |
| 声のデータの置き場（レポジトリの外） | `diagrams/component.md`（レポジトリの外の枠） | `mvp.md`「前提」の「声のデータの置き場」・`triage.md` 仕分け 1 の K-004 |
| 録音データのバックアップとアクセス | — | `gaps.md` G-004 |
| ライセンス | — | `mvp.md`「前提」の「ライセンス」・`open-questions.md` OQ-002・`gaps.md` G-003 |
| 方式の比較と採用（F-01・ゲート） | `diagrams/usecase.md`（UC-01〜UC-03・UC-10・UC-20） | `mvp.md` F-01・「前提」の「ゲート」「技術の細部」 |
| 台本（形式・生成・管理） | `diagrams/usecase.md`（UC-04・UC-11〜UC-13）・`diagrams/component.md` | `mvp.md` F-02・F-03・F-04 |
| 録音と品質チェック | `diagrams/usecase.md`（UC-05・UC-06・UC-14・UC-15） | `mvp.md` F-05・F-06・`gaps.md` G-005 |
| 声の設定と合成 | `diagrams/component.md`（Voice Profile・合成と記録・Adapter） | `mvp.md` F-07・F-08 |
| GPU サーバーの守り | `diagrams/component.md`（LAN の中だけの枠） | 常駐の合成は `mvp.md` F-07・`gaps.md` G-001。F-01 の試行で参照音声を渡す経路は `security.md`「F-01 の試行で参照音声を GPU サーバーへ渡す経路」・`gaps.md` G-009・G-010 |
| セキュリティの守り（声のデータ・経路） | `diagrams/component.md`・`diagrams/usecase.md`（UC-20 → UC-19） | `security.md` |
| 共通 API と BONUS からの呼び出し | `diagrams/usecase.md`（UC-18）・`diagrams/component.md`（共通 API） | `mvp.md` F-09・`gaps.md` G-002 |
| 通知・モデル更新の運用 | — | `gaps.md` G-006 |
| マスターに聞くこと・決まったこと | — | `open-questions.md` |
| 持ち越し（暫定・後回し・決定） | — | `gaps.md`（G-001〜G-010） |
| 仕分けの結果 | — | `triage.md`（最新の回が上） |
| 決定の記録 | — | `adr/README.md`（書き方）・ADR-0001（`adr/0001-voice-data-processing.md`） |
| 変更の単位 | — | `tickets/` |
| 進捗 | — | `status.md`（秘書が書く） |
| 文書の一覧と役割 | — | `README.md` |

## 図

FR がまだないので、FR の列には `mvp.md` の M1 の機能の番号（F-NN）を書く `[assumed]`（各図の見出しの行と同じ）。

| 図 | 描くもの | FR | ADR | 確かめた M |
|---|---|---|---|---|
| `diagrams/usecase.md` | 利用者とユースケース・手元の作業とジョブ・システムの分かれ目 | F-01〜F-09 | 0001 | M1 |
| `diagrams/component.md` | 部品・データの置き場・外との境界 | F-01〜F-09 | 0001 | M1 |
