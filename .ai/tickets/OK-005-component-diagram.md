# OK-005 コンポーネント図を書く
状態: done
M: M1
種類: 地図と図

## 目的

目標の受け入れ条件 4（`.ai/diagrams/` の Mermaid の図）のうち、コンポーネント図を満たす。根幹の段階の手順 4 の続き
（ユースケース図は OK-004 で済み）。仕分け 1 の K-003 の残り: Mac・GPU サーバー・Adapter・API・BONUS の境界
（ADR-0001）と、声のデータの置き場を図で決め、詳細の設計の前提をそろえる。

## 範囲

- 書く: `.ai/diagrams/component.md`（新規）・`.ai/diagrams/usecase.md`（コンポーネント図への参照の行）・このチケット
- 変えない: `.ai/adr/`（新しい ADR も作らない）・`scripts/check.sh`・`.ai/brief.md`・`.ai/mvp.md`・`.ai/README.md`・
  `.ai/gaps.md`・`.ai/triage.md`・`.ai/open-questions.md`・`.ai/status.md`・`.ai/tickets/OK-004-usecase-diagram.md`
- develop にある ADR は 0001 だけなので、図は ADR-0001 と `.ai/mvp.md` だけを根拠にする。実行の単位・端末・主な技術は描かない

## 受け入れ確認

- [x] `.ai/diagrams/component.md` に ```` ```mermaid ```` のブロックが 1 つだけある
- [x] 図の前に `- FR:`・`- ADR: 0001`・`- 確かめた M: M1` の行があり、FR がまだないので F-NN を書いたことを `[assumed]` で注記している
- [x] F-01〜F-09 がどれも図か部品の表の 1 つ以上の部品に出る
- [x] 図に、マスターの Mac・GPU サーバー・公開レポジトリの枠があり、GPU サーバーは「LAN の中だけ」の枠の中にある
- [x] 図に、Adapter・共通 API（`127.0.0.1`）・Voice Profile・合成と記録の部品があり、BONUS が共通 API を呼ぶ線と、Adapter が Mac のエンジンと GPU サーバーを呼ぶ線がある
- [x] F-01 の試行として、マスターから Mac のエンジンと GPU サーバーの前処理と推論の両方への線と、Mac の置き場から GPU サーバーの置き場へ参照音声が渡る点線（守りは K-005）があり、`diagrams/usecase.md` の UC-20 → UC-19 と合う
- [x] 声のデータの置き場が、Mac の上と GPU サーバーの上の両方で「レポジトリの外」の枠として描かれ、公開レポジトリの枠に「声のデータは置かない」とある
- [x] 注記の声のデータの置き場・処理の場所・外部のサービスの扱いが、ADR-0001 と `.ai/mvp.md` の「前提」と食い違わない
- [x] 注記のサーバーの守りが、常駐の合成（F-07・F-08）は F-07 の受け入れ条件と `.ai/gaps.md` の G-001、F-01 の試行の経路は仕分け 1 の K-005（まだ決まっていない）と分けて書き、`.ai/triage.md`・`.ai/gaps.md` と食い違わない
- [x] 決まっていない細部（外部のサービスを図に置かないこと・実行の単位・端末・主な技術）に `[assumed]` がある
- [x] `.ai/diagrams/usecase.md` の最後の注記が `diagrams/component.md` を指している
- [x] `.ai/README.md` の図の行（`diagrams/<種類>.md`、1 図 1 ファイル）と `component.md` の名前が合っている
- [x] 追加・変更したファイルに、個人情報・認証情報・実在の人や団体・絶対パスがない
- [x] `sh scripts/check.sh` が `check: ok` を出す
