# OK-019 図の FR・ADR・確かめた M の欄を ADR-0002・0003 にそろえる
状態: done
M: M1
種類: 地図と図

## 目的

ユースケース図（`.ai/diagrams/usecase.md`）とコンポーネント図（`.ai/diagrams/component.md`）は、構成の ADR-0002 と
声の置き場の ADR-0003 より前に書かれた。そのため、図の欄がこの 2 つの ADR を指していない、または図の部品が
ADR-0002 の構成と食い違っているおそれがある。図の欄と部品を ADR-0002・0003 にそろえる。

- 依存: なし
- 設計の段階で `.ai/` の文書だけを変えるので、チケットを切る変更で実装して `done` にする

## 範囲

- `.ai/diagrams/component.md` と `.ai/diagrams/usecase.md` を読み、次を満たすようにする
  1. 各図に、決まった形の 3 行 `- FR: …`・`- ADR: …`・`- 確かめた M: M1` と ```` ```mermaid ```` のブロックが 1 つずつある
  2. コンポーネント図の `- ADR:` 行に 0002 と 0003 がある。図の部品を、ADR-0002 の部品 2 つ（Python の本体（CLI と
     `127.0.0.1` の API を入口に持つ）とエンジンの部品）と Adapter にそろえる。秘書の台本の投入は、ADR-0002 の決定の 3
     のとおり CLI を通す。声のデータの置き場は、ADR-0003 のとおりレポジトリの外にあると描く
  3. ユースケース図の `- ADR:` 行には、関係する ADR だけを入れる（図にレポジトリの外の置き場があるので 0003 も入る）
  4. `- FR:` 行は、レポジトリに今ある ID の書き方（`.ai/mvp.md` の F-NN）を使う。`requirements.md` と `roadmap.md` は
     作らない。F-NN を使う理由を `[assumed]` として各図の本文に 1 行書く
- これらと食い違う `.ai/INDEX.md` の「図」の表と注記を同じ変更で直す
- 変えない: `.ai/mvp.md`・`.ai/brief-map.md`（7.1 の「簡易の画面か CLI」は OK-018 の範囲）・ADR-0002（エンジンの
  ノードの名前「エンジン（Mac）」「前処理と推論（GPU サーバー）」を残すので、その参照はそのまま合う）・
  `.ai/gaps.md`・`.ai/open-questions.md`・`.ai/status.md`・`.ai/brief.md`
- ユースケース図の mermaid と UC の表は変えない（他の文書が UC の番号を参照する）

## 受け入れ確認

- [x] `.ai/diagrams/component.md` と `.ai/diagrams/usecase.md` のそれぞれに、`- FR:`・`- ADR:`・`- 確かめた M: M1` の
      3 行がある（変更の前から満たしていたことを確かめた）
- [x] 各図の ```` ```mermaid ```` のブロックは 1 つ（変更の前から満たしていたことを確かめた）
- [x] `.ai/diagrams/component.md` の `- ADR:` 行に 0002 と 0003 がある（`0001・0002・0003`。変更の前から満たしていたことを確かめた）
- [x] コンポーネント図の mermaid で、声の資材の置き場（`store`）と声のデータ（サーバー）（`gpustore`）が
      「レポジトリの外」の枠（`macout`・`gpuout`）の中にある（変更の前から満たしていたことを確かめた）
- [x] コンポーネント図の mermaid に、本体の枠 `subgraph core` があり、その中に `cli`・`api`・`adapter` を含む本体の
      モジュールのノードがある
- [x] コンポーネント図の mermaid に、エンジンの部品のノード `macengine[`・`gpuengine[` が本体の枠の外にあり、ラベルに
      「エンジンの部品（別プロセス・別 venv）」がある。ラベルの先頭は「エンジン（Mac）」「前処理と推論（GPU サーバー）」のまま
- [x] コンポーネント図の mermaid に `secretary -- "台本を投入する" --> cli` と `cli --> intake` があり、ノード `ui` がない
- [x] `.ai/diagrams/usecase.md` の `- ADR:` 行が `0001・0002・0003` で、本文に ADR-0003（声のデータの置き場）と
      ADR-0002（本体の CLI と API・Adapter とエンジンの部品）を指す文がある
- [x] `.ai/requirements.md` と `.ai/roadmap.md` がなく、FR-NNN の番号もないので、両図の `- FR:` 行は F-NN のまま。
      F-NN を使う理由の `[assumed]` の行が、両図の本文に 1 行ずつある
- [x] `.ai/INDEX.md` の「図」の表のユースケース図の行の ADR の列が `0001・0002・0003`
- [x] `.ai/brief-map.md` に図と ADR の番号への言及がなく、直すところがない。ADR-0002 が名前で指すノード
      「エンジン（Mac）」「前処理と推論（GPU サーバー）」がコンポーネント図に残っている
- [x] `.ai/mvp.md`・`.ai/brief-map.md`・`.ai/adr/`・`.ai/status.md`・`.ai/brief.md` に差分がない
- [x] 変えたファイルに、個人情報・認証情報・ホスト名・絶対パスがない
- [x] `sh scripts/check.sh` が `check: ok` を出す
