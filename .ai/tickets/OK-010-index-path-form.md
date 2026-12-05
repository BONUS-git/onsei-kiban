# OK-010 R-003 地図のパスを `.ai/` から始まる形にそろえる
状態: done
M: M1
種類: 指摘の対応

## 目的

秘書の段階の評価（`.ai/reviews/0001-phase-evaluation-2026-12-05.md` の R-003・E-008）を直す。地図 `.ai/INDEX.md` の
パスを、指示の形（`.ai/` のパスをバッククォートで書く）にそろえ、レビュー `.ai/reviews/` も地図に載せる。

## 範囲

- 書く: `.ai/INDEX.md`（冒頭の `[assumed]` の一文・表 1・表 2 のパス・レビューの行）・このチケット
- 変えない: `.ai/mvp.md`・`.ai/triage.md`・`.ai/status.md`・`.ai/brief.md`・`.ai/open-questions.md`・`.ai/adr/`・
  図の見出しの行（FR・ADR・確かめた M）
- 食い違いの確かめ: `.ai/README.md`・`.ai/gaps.md` G-008・`standards/documentation.md` に地図のパスの形と食い違う
  決まりはなく、直さない。地図が指すパスはすべて実在する

## 受け入れ確認

- [x] `.ai/INDEX.md` の表に書いた文書・図・ADR のパスが、すべてバッククォートの `.ai/…` の形
      （例: `.ai/brief-map.md`・`.ai/diagrams/usecase.md`）
- [x] `.ai/INDEX.md` の冒頭に「パスは `.ai/` からの相対で書く」の `[assumed]` の文がなく、パスを `.ai/` から書くと
      書いてある
- [x] `.ai/INDEX.md` に `.ai/reviews/0001-phase-evaluation-2026-12-05.md` を指す行がある
- [x] 新しい「要回答」がない（`.ai/open-questions.md` に差分がない）
- [x] 変えたファイルに、個人情報・認証情報・実在の人や団体・ホスト名・絶対パスがない
- [x] `sh scripts/check.sh` が `check: ok` を出す
