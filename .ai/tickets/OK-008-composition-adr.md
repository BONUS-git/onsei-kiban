# OK-008 R-001 端末・部品の構成と主な技術の ADR を書く
状態: done
M: M1
種類: 指摘の対応

## 目的

秘書の段階の評価（`.ai/reviews/0001-phase-evaluation-2026-12-05.md` の R-001・E-007）を直す。根幹で決めるはずの
端末と部品の構成・主な技術を、構成の ADR として 1 つ決める。ADR-0001（声のデータを処理する場所）だけでは、
端末・部品の数・実行の単位・主な技術が決まっていない。

## 範囲

- 書く: `.ai/adr/` の新しい ADR（構成）・`.ai/diagrams/component.md`（「この図で決めない」の注記と ADR の欄）・
  `.ai/diagrams/usecase.md`（ADR の欄）・`.ai/INDEX.md`（新しい ADR の行）・`.ai/adr/README.md`（ADR の一覧）・`.ai/gaps.md`（`.ai/mvp.md` との食い違いの行 G-013）・このチケット
- ADR で決めること（技術と設計の細部は `[assumed]` で決める）: ローカルの Mac で動かす・API は `127.0.0.1` で
  待ち受ける・検証用の操作の端末（CLI か簡易の Web の画面）・Adapter で TTS エンジンを動かす場所を Mac と
  GPU サーバーから選ぶ・部品の数と実行の単位・主な技術（API・CLI の言語と実行環境。TTS エンジンに依らない範囲）
- 決めないこと: TTS のエンジンと方式（F-01 の結果を待つ未決として ADR に明記する）
- 変えない: `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/brief.md`・`.ai/open-questions.md`・
  ADR-0001 の状態の行
- 声の置き場（K-004）は OK-009 が別の ADR で決める。この ADR の「決定」には入れない（1 つの ADR に決定は 1 つ）

## 受け入れ確認

- [x] `.ai/adr/` に構成の ADR が 1 つあり、状態が `採用`、題が 40 字以内
- [x] その ADR の「決定」に、端末・部品の数と実行の単位・Adapter でエンジンを動かす場所を選ぶこと・主な技術
      （言語と実行環境）があり、それぞれに `[assumed]` が付いている
- [x] その ADR に、TTS のエンジンと方式は F-01 の結果を待つ未決であることが書いてある
- [x] `.ai/diagrams/component.md` に「この図で決めない」の注記がなく、図の ADR の欄が新しい ADR を指す
- [x] `.ai/INDEX.md` に新しい ADR を指す行がある
- [x] 新しい「要回答」がない（`.ai/open-questions.md` に差分がない）
- [x] 足したファイルと変えたファイルに、個人情報・認証情報・実在の人や団体・ホスト名・絶対パスがない
- [x] `sh scripts/check.sh` が `check: ok` を出す
