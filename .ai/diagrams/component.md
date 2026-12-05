# コンポーネント図（M1）

- FR: F-01・F-02・F-03・F-04・F-05・F-06・F-07・F-08・F-09（FR がまだないので `.ai/mvp.md` の M1 の機能の番号を書く `[assumed]`）
- ADR: 0001・0002・0003
- 確かめた M: M1

音声基盤の部品と、データの置き場と、外との境界を描く。ユースケース（誰が何をするか）は `diagrams/usecase.md`。
声のデータを処理する場所は ADR-0001 のとおりマスターの Mac と GPU サーバーで、声のデータの置き場はレポジトリの外
（ADR-0003）。端末・部品の数・実行の単位・主な技術は ADR-0002。

```mermaid
flowchart LR
    master(["マスター（本人）"])
    secretary(["秘書（AI エージェントのジョブ）"])
    bonus(["BONUS（呼び出すアプリ）"])

    subgraph mac["マスターの Mac"]
        ui["検証用の CLI（F-05・F-08）"]
        intake["台本の入口と検証（F-02・F-03）"]
        scripts["台本の管理（F-04）"]
        rec["録音と採用（F-05）"]
        qc["録音条件の記録と品質チェック（F-06）"]
        profile["Voice Profile（voice_id → 参照音声・モデル・設定）（F-07）"]
        synth["合成と記録（F-08）"]
        adapter["Adapter（エンジン固有の処理と動かす場所を閉じ込める）（F-07）"]
        api["共通 API POST /v1/speech（127.0.0.1 だけ）（F-09）"]
        macengine["エンジン（Mac）: F-01 の試行と、Mac で動かす方式のとき（F-01・F-07・F-08）"]
        subgraph macout["レポジトリの外（Mac の上）"]
            store[("声の資材の置き場（録音・参照音声・生成音声・台本の実データ・評価の記録）")]
        end
    end

    subgraph lan["LAN の中だけ（インターネットに公開しない）"]
        subgraph gpu["GPU サーバー（Debian・GTX 1650）"]
            gpuengine["前処理と推論（GPU サーバーで動かす方式のとき）（F-01・F-07・F-08）"]
            subgraph gpuout["レポジトリの外（サーバーの上）"]
                gpustore[("声のデータ（サーバー）")]
            end
        end
    end

    subgraph repo["公開レポジトリ（声のデータは置かない）"]
        docs["文書（比較表・評価テキスト・手順・図）（F-01）"]
        code["コードと偽のデータの自動テスト"]
    end

    master --> ui
    secretary -- "比較表・手順を書く" --> docs
    secretary -- "台本を投入する" --> intake
    bonus -- "text・voice_id・format" --> api

    intake --> scripts
    ui --> rec
    scripts --> rec
    rec --> qc
    ui --> synth
    api --> synth
    synth -- "voice_id から引く" --> profile
    synth --> adapter
    adapter --> macengine
    adapter -. "決めた相手だけ・上限あり" .-> gpuengine
    master -. "F-01 の試行: 手順に沿って生成" .-> macengine
    master -. "F-01 の試行: 手順に沿って生成" .-> gpuengine

    rec --> store
    qc --> store
    scripts --> store
    profile --> store
    synth --> store
    gpuengine --> gpustore
    macengine --> store
    store -. "F-01 の試行: 参照音声（SSH・LAN の中だけ。守りは security.md）" .-> gpustore
```

| 部品 | 場所 | 責務 | F |
|---|---|---|---|
| 検証用の CLI | Mac | 録音の流れと、文を入れて生成・保存・再生する CLI | F-05・F-08 |
| 台本の入口と検証 | Mac | 秘書がアプリの外から台本を投入する入口。重複と不正なデータを報告する | F-02・F-03 |
| 台本の管理 | Mac | 台本の追加・編集・重複の確認・録音の状況の一覧 | F-04 |
| 録音と採用 | Mac | 録音の開始・停止・再生・採用か録り直し。採用のテイクを台本の `id` と紐付けて保存し、上書きしない | F-05 |
| 録音条件の記録と品質チェック | Mac | 録音の条件の記録と、無音・音割れ・音量不足の検出 | F-06 |
| Voice Profile | Mac | `voice_id` から参照音声・採用のモデル・モデルの設定を引く | F-07 |
| 合成と記録 | Mac | 未録音の文の合成を Adapter に頼み、保存し、実行条件とモデルの版を記録する | F-08 |
| Adapter | Mac | エンジン固有の処理と、エンジンを動かす場所（Mac か GPU サーバー）を閉じ込める。サーバーの呼び出しにタイムアウトを設ける | F-07 |
| 共通 API | Mac（`127.0.0.1`） | `POST /v1/speech` で音声のデータを返す。入力の上限とオリジンの制限 | F-09 |
| エンジン（Mac） | Mac | F-01 の試行の生成（マスターが手順で動かす）と、Mac で動かす方式を採用したときの前処理と推論 | F-01・F-07・F-08 |
| 前処理と推論（GPU サーバー） | GPU サーバー（LAN の中だけ） | F-01 の試行の生成と、GPU サーバーで動かす方式を採用したときの前処理と推論 | F-01・F-07・F-08 |
| 声の資材の置き場 | Mac・レポジトリの外 | 録音・参照音声（F-01 で録ったものを含む）・生成音声・台本の実データ・評価の記録。F-01 の試行では参照音声を GPU サーバーの置き場へ渡す（守りは `.ai/security.md`） | F-01・F-05〜F-08 |
| 声のデータ（サーバー） | GPU サーバー・レポジトリの外 | サーバーで処理する参照音声・生成音声・追加学習の成果物 | F-01・F-07・F-08 |
| 文書とコード | 公開レポジトリ | 比較表・評価テキスト・手順・図・コード・偽のデータの自動テスト | F-01 |

- 声のデータの置き場はレポジトリの外。Mac の上でも GPU サーバーの上でも同じ（ADR-0003。処理する場所は ADR-0001）。
  公開レポジトリには文書とコードと偽のデータだけを置き、`scripts/check.sh` が音声のファイルと `VoiceAssets/` がないことを確かめる
- 利用側（検証用の CLI・共通 API・BONUS）はエンジンを動かす場所を意識しない（Adapter に閉じ込める。`.ai/mvp.md` の F-07）。
  GPU サーバーで合成する場合も、API は Mac の `127.0.0.1` で待ち受け、サーバーへは Adapter から呼ぶ（F-09）
- 常駐の合成（F-07・F-08）のサーバー側の守り（LAN の中だけでの待ち受け・決めた相手以外の拒否・上限）は
  `.ai/mvp.md` の F-07 の受け入れ条件による。上限の数値と認証の方式は `.ai/gaps.md` の G-001。
  F-01 の試行は Mac と GPU サーバーの両方で候補を生成する（`diagrams/usecase.md` の UC-20）。
  そのとき参照音声を Mac の置き場からサーバーの置き場へ渡す経路（UC-20 → UC-19）の守りは、`.ai/security.md` の「F-01 の試行で参照音声を GPU サーバーへ渡す経路」による（`.ai/gaps.md` の G-009）
- 外部のサービスは、マスターがサービスごとに承認したものだけを使う（ADR-0001）。まだ承認したものがないので、図に置かない `[assumed]`
- 部品は 2 種類（ADR-0002）: Mac の本体 1 つ（Python のパッケージ。図の Mac の部品と共通 API をモジュールとして持つ）と、
  エンジンの部品 1 種類（本体と別の `venv`）。図と表の「エンジン（Mac）」と「前処理と推論（GPU サーバー）」は、
  このエンジンの部品の 2 つの置き場所（Mac の別プロセスと GPU サーバー）で、Adapter が `voice_id` ごとにどちらかを選ぶ
  （F-01 の試行では両方で生成する。UC-20）。本体の入口は、都度起動する CLI と、
  `127.0.0.1` だけで待ち受ける常駐の API の 2 つ。TTS のエンジンと方式は F-01 を待つ未決（ADR-0002）
