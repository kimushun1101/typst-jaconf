# jaconf

This is a template for **academic conference papers in Japanese**.

日本語の学会論文テンプレート。

## 使い方

- Typst CLIを使用する方法：Typstをインストールして以下のコマンドを実行。

   ```
   typst init @preview/jaconf
   ```

- Typst Appを使用する方法：Typst Appでアカウントを作成してログイン。`Start from template`からテンプレート名を検索して`Project Title`を記入して`Create`をクリック。

日本語でより詳細な情報をお求めの方は[Zennの記事](https://zenn.dev/kimushun1101/articles/typst-template)をご覧ください。

## 動作環境

- Typst 0.15.0 以上が必要です。
- デフォルトのフォント Noto Sans CJK JP と Noto Serif CJK JP は Typst に同梱されていません。これらのフォントをインストールするか、`font-heading` と `font-main` でお使いのコンピュータにあるフォントを指定してください。使用可能なフォントは `typst fonts` で確認できます。

## 関数

このテンプレートが提供する `jaconf` 関数は、以下の名前付き引数を持ちます。

- 基本　Basic
  - `language`: 原稿の言語。`"ja"` (デフォルト) か `"en"`。詳しくは[英文の原稿](#英文の原稿)をご覧ください
  - `title`: 日本語タイトル
  - `title-en`: 英語タイトル
  - `authors`: 日本語著者名とその所属
  - `authors-en`: 英語著者名とその所属
  - `abstract`: 概要
  - `keywords`: キーワード。配列で渡してください。空の配列か `none` にすると、キーワードの行を表示しません
- フォント名
  - `font-heading`: 見出しに使うフォント。サンセリフ体、ゴシック体などの指定を推奨。
  - `font-main`: 本文に使うフォント。セリフ体、明朝体などの指定を推奨。
  - `font-latin`: 英文に使うフォント
  - `font-math`: 数式に使うフォント
- 外観　Appearance
  - `paper-margin`: 余白
  - `paper-columns`: 段組みの数
  - `page-number`: ページ番号の体裁
  - `column-gutter`: 左右余白（それぞれ）
  - `spacing-heading`: 見出しと本文の空き
  - `front-matter-order`: 前付けのコンテンツの表示順番。カスタムコンテンツの追加も利用可能。
  - `front-matter-spacing`: 前付けの各コンテンツ間のスペース
  - `front-matter-margin`: 前付けと本文とのマージン
  - `abstract-margin`: アブストラクトの余白。デフォルトは `(top: 1em, bottom: 1em, left: 0.7cm, right: 0.7cm)`。一部のキーだけを指定すると、残りはデフォルトの値になります
  - `abstract-language`: アブストラクトの言語。これによってアブストラクトのフォントが決まります。
  - `keywords-margin`: キーワードリストの余白。デフォルトは `(top: 1em, bottom: 1em, left: 0.7cm, right: 0.7cm)`。一部のキーだけを指定すると、残りはデフォルトの値になります
  - `keywords-language`: キーワードリストの言語。これによってキーワードのフォントが決まります。
  - `bibliography-style`: 参考文献リストの体裁
- 見出し　Headings
  - `heading-abstract`: アブストラクトの見出し
  - `heading-keywords`: キーワードの見出し
  - `heading-bibliography`: 参考文献の見出し
  - `heading-appendix`: 付録の見出し
- フォントサイズ　Font size
  - `font-size-title`: 日本語タイトルのフォントサイズ
  - `font-size-title-en`: 英語タイトルのフォントサイズ
  - `font-size-authors`: 日本語著者名のフォントサイズ
  - `font-size-authors-en`: 英語著者名のフォントサイズ
  - `font-size-abstract`: 概要のフォントサイズ
  - `font-size-heading`: 見出しのフォントサイズ
  - `font-size-main`: 本文のフォントサイズ
  - `font-size-bibliography`: 参考文献リストのフォントサイズ
- 補足語　Supplement
  - `supplement-image`: 図タイトルの接頭辞
  - `supplement-table`: 表タイトルの接頭辞
  - `supplement-separator`: 図表の接頭辞とタイトルの区切り文字
  - `supplement-equation`: 本文中で引用する際に、数式番号につける接頭辞
- 番号付け　Numbering
  - `numbering-headings`: 本文の見出し番号の体裁
  - `numbering-equation`: 式番号の体裁
  - `numbering-appendix`: 付録の見出し番号の体裁。`#show: appendix.with(numbering-appendix:` の呼び出しにも同じ引数を与えてください。

文書ファイルの先頭で `jaconf` テンプレートを`import`して、引数付きのshowルールで呼び出してください。

```typ
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

// デフォルト値でよい引数は省略可能
#show: jaconf.with(
  // 基本 Basic
  language: "ja",  // 原稿の言語。"ja" or "en"。以下の auto の引数は、言語に合わせて値が決まる
  title: [日本語の学会論文Typstテンプレート \ jaconf ],
  title-en: [How to Write a Conference Paper in Japanese],
  authors: [◯ 著者姓1 著者名1、著者姓2 著者名2(○○○大学)、著者姓3 著者名3 (□□□株式会社)],
  authors-en: [\*A. First, B. Second (○○○ Univ.), and C. Third (□□□ Corp.)],
  abstract: [#lorem(80)],
  keywords: ([Typst], [conference paper writing], [manuscript format]),
  // フォント名 Font family
  font-heading: auto,  // ja: "Noto Sans CJK JP"、en: font-latin。サンセリフ体、ゴシック体などの指定を推奨
  font-main: auto,  // ja: "Noto Serif CJK JP"、en: font-latin。セリフ体、明朝体などの指定を推奨
  font-latin: "New Computer Modern",
  font-math: "New Computer Modern Math",
  // 外観 Appearance
  paper-margin: (top: 20mm, bottom: 27mm, left: 20mm, right: 20mm),
  paper-columns: 2,  // 1: single column, 2: double column
  page-number: none,  // e.g. "1/1"
  column-gutter: 4%+0pt,
  spacing-heading: 1.2em,
  front-matter-order: auto,  // ja: ("title", "authors", "title-en", "authors-en", "abstract", "keywords")、en: 和文の "title" と "authors" を除いたもの。独自コンテンツの追加も可能
  front-matter-spacing: 1.5em,
  front-matter-margin: 2.0em,
  abstract-language: "en",  // "ja" or "en"
  keywords-language: "en",  // "ja" or "en"
  bibliography-style: "sice.csl",  // "sice.csl", "rsj.csl", "ieee", etc.
  // 見出し Headings
  heading-abstract: [*Abstract--*],
  heading-keywords: [*Keywords*: ],
  heading-bibliography: auto,  // ja: [参　考　文　献]、en: [References]
  heading-appendix: auto,  // ja: [付　録]、en: [Appendix]
  // フォントサイズ Font size
  font-size-title: 16pt,
  font-size-title-en: 12pt,
  font-size-authors: 12pt,
  font-size-authors-en: 12pt,
  font-size-abstract: 10pt,
  font-size-heading: 12pt,
  font-size-main: 10pt,
  font-size-bibliography: 9pt,
  // 補足語 Supplement
  supplement-image: auto,  // ja: [図]、en: [Fig.]
  supplement-table: auto,  // ja: [表]、en: [Table]
  supplement-separator: [: ],
  supplement-equation: [],  // 式、Eq. など
  // 番号付け Numbering
  numbering-headings: "1.1",
  numbering-equation: "(1)",
  numbering-appendix: "A.1",  // #show: appendix.with(numbering-appendix: "A.1") の呼び出しにも同じ引数を与えてください。
)

= はじめに
本文を記載していく。
```

## 英文の原稿

英文だけの原稿では、`language: "en"` を指定し、タイトルと著者名を `title-en` と `authors-en` に書いてください。

```typ
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#show: jaconf.with(
  language: "en",
  title-en: [Title in English],
  authors-en: [\*A. First, B. Second (○○○ Univ.), and C. Third (□□□ Corp.)],
  abstract: [#lorem(80)],
  keywords: ([Typst], [conference paper writing], [manuscript format]),
)
```

`language` によって、以下が変わります。

| 項目 | `"ja"` | `"en"` |
|---|---|---|
| タイトルと著者名 | 和文と英文 | 英文だけ |
| 見出しと本文のフォント | 和文フォント | `font-latin` (和文の文字は和文フォント) |
| 章や節の参照 | 2章、2章1節 | Section 2、Section 2.1 |
| 付録の参照 | 付録A.1 | Appendix A.1 |
| 定理環境の名前 | 定義、補題、定理、系、証明 | Definition、Lemma、Theorem、Corollary、Proof |
| 参考文献と付録の見出し | 参　考　文　献、付　録 | References、Appendix |
| 図表の接頭辞 | 図、表 | Fig.、Table |
| 改行の規則 | 日本語 | 英語 (単語の途中ではハイフンで改行) |

余白、文字サイズ、段組み、番号と参考文献の体裁は変わりません。
フォント、見出し、図表の接頭辞、前付けの順番は、引数で値を渡すと、言語によらずその値になります。

## 参考文献の体裁

`bibliography-style` には、このパッケージに同梱している `"sice.csl"` と `"rsj.csl"`、および Typst の組み込みスタイル名 (`"ieee"` など) を文字列で指定できます。
独自の CSL ファイルを使う場合には、文字列ではなく `bytes(read("my.csl"))` のように読み込んだ内容を渡してください。
文字列で渡すとパッケージ内のファイルとして探されるため、`file not found` のエラーになります。

```typ
#show: jaconf.with(
  bibliography-style: bytes(read("my.csl")),
)
```

同梱の CSL と学会別の CSL は、文献に `language` が書かれているかどうかで、和文と英文を見分けます。
和文の文献には `language: japanese` のように書き、英文の文献には書かないでください。CSL の仕様では言語の種類まで見分けられず、`language: en` と書くと、著者名などが和文の体裁で出力されます。
BibTeX の形式 (`.bib`) では、`langid = {japanese}` と書いても和文と見なされません。和文の文献は `refs.yml` のような YAML 形式で書いてください。英文の文献に `langid = {english}` や `language = {english}` があると、和文の体裁になります。

文献管理ソフトの書き出しなどで英語の指定が入っている場合には、`drop-english-language` 関数で取り除けます。元のファイルは変わりません。

```typ
#import "@preview/jaconf:0.7.2": drop-english-language

#bibliography(drop-english-language(read("refs.yml")))
```

英語以外の言語の指定は取り除きません。英語以外の欧文の文献には、言語を書かないでください。

## 学会別のサンプル

[examples](https://github.com/kimushun1101/typst-jaconf/tree/main/examples) に、以下の 5 種類の学会に似せたサンプルを用意しています。

- `mscs`: 制御部門マルチシンポジウム
- `rengo`: 自動制御連合講演会
- `rsj-conf`: 日本ロボット学会学術講演会
- `sci`: システム制御情報学会 研究発表講演会
- `sice-si`: SICE SI部門講演会

和文の見本は `example.typ`、英文の見本は `example-en.typ` です。
どちらも、先頭にある `#import` の行のコメントアウトを切り替えることで、使用する学会を選べます。
学会別のサンプルでも `language: "en"` を指定できます。学会の指定に合わせて、一部の文字サイズも変わります。
ご自身のプロジェクトで使う場合には、使用する学会のディレクトリにある `lib.typ` と CSL ファイルをコピーしてください。

## 定理環境

定理環境を使用するために、以下の関数も提供します。

- `definition`: 定義
- `lemma`: 補題
- `theorem`: 定理
- `corollary`: 系
- `proof`: 証明
- `qedhere`: 証明の途中（箇条書きや数式の中など）に証明終了の□を置く

以下のように使用できます。

```typ
#definition("用語 A")[
  用語 A の定義を書きます。
]<def:definition1>
#lemma[
  補題を書きます。タイトルは省略することもできます。
]<lem:lemma1>
#lemma("補題 C")[
  補題を書きます。番号は定義や補題ごとに 1 からカウントします。
]<lem:lemma2>
#theorem("定理 D")[
  ここに定理を書きます。
]<thm:theorem1>
#corollary[
  系を書きます。@def:definition1 のように、ラベルで参照することもできます。
]
#proof([@thm:theorem1 の証明])[
  証明を書きます。証明終了として□印をつけています。
]
```

## 付録

付録を追記するために、`appendix`関数も提供します。
参考文献の後ろに付録を付けたい場合には、引数として`jaconf`に設定したものと同様の`numbering-appendix`を与えて、showルールで呼び出してください。
この関数の呼び出し以降の見出し番号と図表番号が、設定した番号へと変化します。

```typ
#show: appendix.with(numbering-appendix: "A.1")
```
