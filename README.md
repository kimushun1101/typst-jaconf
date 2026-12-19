# jaconf

A template for papers of academic conferences in Japan, written in Japanese or in English. For English manuscripts, see [Writing in English](#writing-in-english).

日本語の学会論文テンプレート。英文だけの原稿にも使えます。

制御部門マルチシンポジウム、自動制御連合講演会、日本ロボット学会学術講演会、システム制御情報学会 研究発表講演会、SICE SI部門講演会に似せた[サンプル](#学会別のサンプル)を用意しています。学会の公式テンプレートではありません。

## はじめ方

Typst 0.15.0 以上と、デフォルトのフォント Noto Sans CJK JP、Noto Serif CJK JP が必要です。
フォントは Typst に同梱されていないので、インストールするか、`font-heading` と `font-main` でお使いのコンピュータにあるフォントを指定してください。使用可能なフォントは `typst fonts` で確認できます。

### Typst CLI を使う場合

テンプレートからプロジェクトを作ります。

```
typst init @preview/jaconf
```

できた `jaconf` ディレクトリに移動して、`main.typ` をコンパイルすると `main.pdf` ができます。

```
typst compile main.typ
```

### Typst App を使う場合

アカウントを作成してログインし、`Start from template`からテンプレート名を検索して`Project Title`を記入して`Create`をクリックします。

日本語でより詳細な情報をお求めの方は[Zennの記事](https://zenn.dev/kimushun1101/articles/typst-template)をご覧ください。

## 学会別のサンプル

[examples](https://github.com/kimushun1101/typst-jaconf/tree/main/examples) に、以下の 5 種類の学会に似せたサンプルを用意しています。
投稿の前に、必ず学会の執筆要領を確認してください。

| ディレクトリ | 学会 | キーワードの行 |
|---|---|---|
| `mscs` | 制御部門マルチシンポジウム | あり |
| `rengo` | 自動制御連合講演会 | あり |
| `rsj-conf` | 日本ロボット学会学術講演会 | なし |
| `sci` | システム制御情報学会 研究発表講演会 | なし |
| `sice-si` | SICE SI部門講演会 | なし |

和文の見本は `example.typ`、英文の見本は `example-en.typ` です。
どちらも、先頭にある `#import` の行のコメントアウトを切り替えることで、使用する学会を選べます。

見本を手元で組むには、見本のファイル、`refs.yml`、`figs`、使用する学会のディレクトリを、同じ配置のままコピーしてください。
ご自身の原稿で使う場合には、学会のディレクトリにある `lib.typ` と CSL ファイルだけをコピーしてください。
別の学会に合わせる場合には、近い学会の `lib.typ` で `jaconf` 関数に渡している[引数](#引数の一覧)を書き換えてください。

## 原稿の書き方

文書ファイルの先頭で `jaconf` テンプレートを`import`して、引数付きのshowルールで呼び出してください。
デフォルト値でよい引数は省略できます。

```typ
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#show: jaconf.with(
  title: [日本語の学会論文Typstテンプレート \ jaconf ],
  title-en: [How to Write a Conference Paper in Japanese],
  authors: [◯ 著者姓1 著者名1、著者姓2 著者名2(○○○大学)、著者姓3 著者名3 (□□□株式会社)],
  authors-en: [\*A. First, B. Second (○○○ Univ.), and C. Third (□□□ Corp.)],
  abstract: [#lorem(80)],
  keywords: ([Typst], [conference paper writing], [manuscript format]),
)

= はじめに
本文を記載していく。
```

### 定理環境

`definition` (定義)、`lemma` (補題)、`theorem` (定理)、`corollary` (系)、`proof` (証明) を使えます。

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

証明が箇条書きや数式で終わる場合には、その中に `#qedhere` と書くと、そこに□が付きます。

### 付録

付録は、参考文献の後ろで `appendix` 関数を呼び出して書きます。

```typ
#show: appendix
```

これ以降の見出し番号と図表番号が、付録の番号に変わります。
`jaconf` に `numbering-appendix` を渡した場合には、`#show: appendix.with(numbering-appendix: "A.1")` のように同じ値を渡してください。

## 参考文献

`bibliography-style` には、このパッケージに同梱している `"sice.csl"` と `"rsj.csl"`、および Typst の組み込みスタイル名 (`"ieee"` など) を文字列で指定できます。
独自の CSL ファイルを使う場合には、文字列ではなく `bytes(read("my.csl"))` のように読み込んだ内容を渡してください。
文字列で渡すとパッケージ内のファイルとして探されるため、`file not found` のエラーになります。

```typ
#show: jaconf.with(
  bibliography-style: bytes(read("my.csl")),
)
```

### 和文と英文の文献

同梱の CSL と学会別の CSL は、文献に `language` が書かれているかどうかで、和文と英文を見分けます。

- 和文の文献には、`language: japanese` のように書いてください。BibTeX の形式 (`.bib`) では `langid = {japanese}` と書いても和文と見なされないので、`refs.yml` のような YAML 形式で書いてください。
- 英文の文献には、言語を書かないでください。CSL の仕様では言語の種類まで見分けられず、`language: en` や `langid = {english}` と書くと、著者名などが和文の体裁で出力されます。英語以外の欧文の文献も同じです。

文献管理ソフトの書き出しなどで英語の指定が入っている場合には、`drop-english-language` 関数で取り除けます。元のファイルは変わりません。英語以外の言語の指定は取り除きません。

```typ
#import "@preview/jaconf:0.7.2": drop-english-language

#bibliography(drop-english-language(read("refs.yml")))
```

## Writing in English

This section is for authors who write an English manuscript for a conference in Japan. The other sections are in Japanese.

Install Typst 0.15.0 or later, and create `main.typ` with the following content.

```typ
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#show: jaconf.with(
  language: "en",
  title-en: [Title of Your Paper],
  authors-en: [\*A. First, B. Second (Example Univ.), and C. Third (Example Corp.)],
  abstract: [Write the abstract here.],
  keywords: ([Typst], [conference paper], [manuscript format]),
)

= Introduction <sec:intro>
Write the main text here. @sec:intro is printed as "Section 1".
```

Compile it to get `main.pdf`.

```
typst compile main.typ
```

### What `language: "en"` changes

| Item | Output |
|---|---|
| Title and authors | Only `title-en` and `authors-en` are printed |
| Fonts of headings and body | `font-latin` (New Computer Modern by default) |
| Reference to a section | "Section 1", "Section 1.1" |
| Reference to an appendix | "Appendix A", "Appendix A.1" |
| Theorem environments | Definition, Lemma, Theorem, Corollary, Proof |
| Headings of the references and the appendix | References, Appendix |
| Captions of figures and tables | "Fig. 1", "Table 1" |
| Line breaking | English rules with hyphenation |

The margins, the font sizes, the columns, the numbering, and the reference style stay the same. The fonts, headings, caption prefixes, and front matter order that you pass as arguments take precedence over `language`.

Typst may warn about the missing fonts Noto Sans CJK JP and Noto Serif CJK JP. They are used only for Japanese characters, so you can ignore the warning if your manuscript has none.

### Theorems

The theorem environments take an optional name, and can be referred to by a label.

```typ
#theorem("Name of the theorem")[
  Write a theorem here.
] <thm:main>
#proof([of @thm:main])[
  Write a proof here. A box is placed at the end.
]
```

### References and appendix

Write the references in a BibTeX file or a Hayagriva YAML file. Set `bibliography-style` to change the style, for example to `"ieee"`.

```typ
#bibliography("refs.bib")
```

Do not write `language` or `langid` in English entries, because the bundled styles format such entries as Japanese ones. If your reference manager exports these fields, remove them with `drop-english-language`. The file itself is not changed.

```typ
#import "@preview/jaconf:0.7.2": drop-english-language

#bibliography(drop-english-language(read("refs.bib")))
```

To add an appendix, put the following line after the references.

```typ
#show: appendix
```

### Samples for conferences

The [examples](https://github.com/kimushun1101/typst-jaconf/tree/main/examples) directory has samples that resemble the formats of five conferences. They are not official templates. Check the guidelines of the conference before submission.

| Directory | Conference | Keywords |
|---|---|---|
| `mscs` | SICE Multi-Symposium on Control Systems (制御部門マルチシンポジウム) | Printed |
| `rengo` | Japan Joint Automatic Control Conference (自動制御連合講演会) | Printed |
| `rsj-conf` | Annual Conference of the Robotics Society of Japan (日本ロボット学会学術講演会) | Not printed |
| `sci` | Annual Conference of the Institute of Systems, Control and Information Engineers (システム制御情報学会 研究発表講演会) | Not printed |
| `sice-si` | SICE SI Annual Conference (SICE SI部門講演会) | Not printed |

Copy `example-en.typ`, `refs.yml`, `figs`, and the directory of your conference, keeping the same layout. Select the conference by switching the `#import` lines at the top of `example-en.typ`, and compile it.

```
typst compile example-en.typ
```

## 引数の一覧

`jaconf` 関数の引数です。`typst init` でできる `main.typ` には、すべての引数がデフォルト値つきで並んでいます。
デフォルト値が `auto` の引数は、`language` によって値が変わります。説明の「和文」「英文」は、それぞれ `language` が `"ja"` と `"en"` の時の値です。

### 基本　Basic

| 引数 | デフォルト値 | 説明 |
|---|---|---|
| `language` | `"ja"` | 原稿の言語。`"ja"` か `"en"`。`"en"` で変わる所は [Writing in English](#what-language-en-changes) をご覧ください |
| `title` | `[タイトル]` | 日本語タイトル |
| `title-en` | `[Title in English]` | 英語タイトル |
| `authors` | `[著者]` | 日本語著者名とその所属 |
| `authors-en` | `[Authors in English]` | 英語著者名とその所属 |
| `abstract` | `none` | 概要 |
| `keywords` | `()` | キーワードの配列。空の配列か `none` にすると、キーワードの行を表示しません |

### フォント名　Font family

| 引数 | デフォルト値 | 説明 |
|---|---|---|
| `font-heading` | `auto` | 見出しのフォント。サンセリフ体、ゴシック体などを推奨。和文: `"Noto Sans CJK JP"`、英文: `font-latin` (和文の文字は `"Noto Sans CJK JP"`) |
| `font-main` | `auto` | 本文のフォント。セリフ体、明朝体などを推奨。和文: `"Noto Serif CJK JP"`、英文: `font-latin` (和文の文字は `"Noto Serif CJK JP"`) |
| `font-latin` | `"New Computer Modern"` | 英語のタイトルと著者名、概要、キーワード、参考文献の英数字のフォント |
| `font-math` | `"New Computer Modern Math"` | 数式のフォント |

### 外観　Appearance

| 引数 | デフォルト値 | 説明 |
|---|---|---|
| `paper-margin` | `(top: 20mm, bottom: 27mm, left: 20mm, right: 20mm)` | 余白 |
| `paper-columns` | `2` | 段組みの数 |
| `page-number` | `none` | ページ番号の体裁。`"1/1"` など |
| `column-gutter` | `4%+0pt` | 段と段の間の空き |
| `spacing-heading` | `1.2em` | 見出しと本文の空き |
| `front-matter-order` | `auto` | 前付けの表示順。独自のコンテンツも追加できます。和文: `("title", "authors", "title-en", "authors-en", "abstract", "keywords")`、英文: `("title-en", "authors-en", "abstract", "keywords")` |
| `front-matter-spacing` | `1.5em` | 前付けの各コンテンツの間の空き |
| `front-matter-margin` | `2.0em` | 前付けと本文の間の空き |
| `abstract-margin` | `(top: 1em, bottom: 1em, left: 0.7cm, right: 0.7cm)` | 概要の余白。一部のキーだけを指定すると、残りはデフォルト値になります |
| `abstract-language` | `"en"` | 概要の言語。`"ja"` では `font-main`、`"en"` では `font-latin` を使います |
| `keywords-margin` | `(top: 1em, bottom: 1em, left: 0.7cm, right: 0.7cm)` | キーワードの余白。一部のキーだけを指定すると、残りはデフォルト値になります |
| `keywords-language` | `"en"` | キーワードの言語。フォントの選び方は `abstract-language` と同じです |
| `bibliography-style` | `"sice.csl"` | 参考文献の体裁。[参考文献](#参考文献)をご覧ください |

### 見出し　Headings

| 引数 | デフォルト値 | 説明 |
|---|---|---|
| `heading-abstract` | `[*Abstract--*]` | 概要の見出し |
| `heading-keywords` | `[*Keywords*: ]` | キーワードの見出し |
| `heading-bibliography` | `auto` | 参考文献の見出し。和文: `[参　考　文　献]`、英文: `[References]` |
| `heading-appendix` | `auto` | 付録の見出し。和文: `[付　録]`、英文: `[Appendix]` |

### フォントサイズ　Font size

| 引数 | デフォルト値 | 説明 |
|---|---|---|
| `font-size-title` | `16pt` | 日本語タイトル |
| `font-size-title-en` | `12pt` | 英語タイトル |
| `font-size-authors` | `12pt` | 日本語著者名 |
| `font-size-authors-en` | `12pt` | 英語著者名 |
| `font-size-abstract` | `10pt` | 概要とキーワード |
| `font-size-heading` | `12pt` | 章の見出しと、参考文献の見出し |
| `font-size-main` | `10pt` | 本文と、節以下の見出し |
| `font-size-bibliography` | `9pt` | 参考文献リスト |

### 補足語　Supplement

| 引数 | デフォルト値 | 説明 |
|---|---|---|
| `supplement-image` | `auto` | 図の番号の前に付ける語。和文: `[図]`、英文: `[Fig.]` |
| `supplement-table` | `auto` | 表の番号の前に付ける語。和文: `[表]`、英文: `[Table]` |
| `supplement-separator` | `[: ]` | 図表の番号とタイトルの区切り文字 |
| `supplement-equation` | `[]` | 本文で数式を参照する時に、番号の前に付ける語。`[式]` など |

### 番号付け　Numbering

| 引数 | デフォルト値 | 説明 |
|---|---|---|
| `numbering-headings` | `"1.1"` | 本文の見出し番号の体裁 |
| `numbering-equation` | `"(1)"` | 式番号の体裁 |
| `numbering-appendix` | `"A.1"` | 付録の見出し番号の体裁。変える場合には、[`appendix` の呼び出し](#付録)にも同じ値を渡してください |
