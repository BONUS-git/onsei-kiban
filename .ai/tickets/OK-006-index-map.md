# OK-006 地図 .ai/INDEX.md を作る（K-001・G-008）
状態: done
M: M1
種類: 地図と図

## 目的

仕分け 1 の K-001 を決め、読む順（地図 → 図 → 文書の節。CLAUDE.md の「読む順」）の入口を作る。
地図は設計の決定ではなく案内なので ADR は作らず、決めたことは `.ai/gaps.md` の G-008（決定）に残す。
マスターにしか決められない論点はないので、OQ は足さない。

## 範囲

- 書く: `.ai/INDEX.md`（新規）・`.ai/gaps.md`（G-008 の行と表の前の説明）・このチケット
- 食い違いの確かめ: `.ai/README.md` の `INDEX.md` の行（知りたいこと → 図 → 文書の節）は地図の形と合っているので、直さない
- 変えない: `.ai/mvp.md`・`.ai/adr/`・`.ai/brief.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/open-questions.md`・
  `.ai/diagrams/`・`.ai/brief-map.md`・`scripts/`・済みのチケット
- 地図が指す ADR は 0001 だけ（OK-003 は承認待ちで、まだ main にない）。ADR を足す変更が、同じ変更で地図の行も足す

## 受け入れ確認

- [x] `.ai/INDEX.md` があり、`| 知りたいこと | 図 | 文書の節 |` の表がある
- [x] 表 1 の図の列に、`diagrams/usecase.md` と `diagrams/component.md` がどちらも 1 回以上出る
- [x] 表 2 に 2 つの図の行があり、FR・ADR（0001）・確かめた M（M1）が各図の見出しの行と同じ
- [x] 地図が指す文書・図・ADR はすべて `.ai/` にあり、指す節の見出しと ID（OQ-001・OQ-002・G-001〜G-008・K-004・K-005・UC 番号）が指す先の文書にある
- [x] README の表にあってまだない文書（`requirements.md`・`architecture.md`・`roadmap.md` など）が地図に載っていない
- [x] 文書や図を足す変更が、同じ変更で地図に行を足すことが地図に書いてある
- [x] `.ai/gaps.md` に G-008 の行があり、仕分けが「決定」、向かう M が M1、出どころに「K-001」がある。表の前の説明に「決定」がある
- [x] `.ai/README.md` の `INDEX.md` の行（知りたいこと → 図 → 文書の節）と、表 1 の列が同じ順
- [x] `.ai/mvp.md`・`.ai/adr/`・`.ai/triage.md`・`.ai/status.md`・`.ai/open-questions.md`・`.ai/brief.md`・`scripts/` に差分がない（`git diff --stat` で確かめる）
- [x] 足したファイルと変えたファイルに、個人情報・認証情報・実在の人や団体・絶対パスがない
- [x] `sh scripts/check.sh` が `check: ok` を出す
