# quint-example

[Quint](https://github.com/quint-co/quint) で書いた Hello World 仕様 10 本。

| # | ファイル | 題材 |
|---|---|---|
| 01 | `specs/01_hello_world.qnt` | 最小構成: 状態変数 1 つ |
| 02 | `specs/02_hello_counter.qnt` | 10 回まで挨拶を数える |
| 03 | `specs/03_hello_languages.qnt` | `oneOf` で多言語を非決定的に選ぶ |
| 04 | `specs/04_hello_map.qnt` | Map で挨拶済みの人を記録する |
| 05 | `specs/05_hello_toggle.qnt` | "Hello" と "World" を交互に出す |
| 06 | `specs/06_hello_list.qnt` | List で単語を 1 つずつ積む |
| 07 | `specs/07_hello_pure.qnt` | `pure def` で翻訳関数を定義 |
| 08 | `specs/08_hello_records.qnt` | レコード型のメッセージ |
| 09 | `specs/09_hello_sum_type.qnt` | 直和型と `match` |
| 10 | `specs/10_hello_mailbox.qnt` | メールボックス越しの送受信 |

各仕様には `init` / `step`、不変条件 `inv`、テスト `run helloTest` があります。

## 使い方

```sh
npm ci
npm run check                                   # 全仕様を typecheck / test / run
npx quint run specs/01_hello_world.qnt --invariant=inv   # 個別にシミュレーション
npx quint -r specs/07_hello_pure.qnt::hello_pure          # REPL
```

## CI

`.github/workflows/quint.yml` が push / PR ごとに、10 仕様それぞれを matrix ジョブで typecheck → test → invariant 付きシミュレーションします。
