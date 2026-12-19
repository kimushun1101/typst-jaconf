// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

// Select the Template
#import "mscs/lib.typ": mscs as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "rengo/lib.typ": rengo as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "rsj-conf/lib.typ": rsj-conf as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "sci/lib.typ": sci as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "sice-si/lib.typ": sice-si as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name

// デフォルト値でよい引数は省略可能
#show: temp.with(
  // 基本 Basic
  title: [Typst を使った国内学会論文の書き方 \ - 国内学会予稿集に似せたフォーマットの作成 - ],
  title-en: [How to Write a Conference Paper in Japanese],
  authors: [◯ 著者姓1 著者名1、著者姓2 著者名2(○○○大学)、著者姓3 著者名3 (□□□株式会社)],
  authors-en: [\*A. First, B. Second (○○○ Univ.), and C. Third (□□□ Corp.)],
  abstract: [#lorem(80)],
  keywords: ([Typst], [conference paper writing], [manuscript format]),
  // フォント名 Font family
  font-gothic: "Noto Sans CJK JP",
  font-mincho: "Noto Serif CJK JP",
)

// この文書特有の関数を定義
// 赤字で警告する
#let red-warn(it) = text(it, fill: rgb(red), weight: "bold")
// リンクを青文字にする
#show link: set text(fill: blue)

// 句読点をカンマとピリオドに変換
#show "、": "，"
#show "。": "．"

// 図表の説明の言語は学会の指定に合わせる。この見本は学会を切り替えて使うため、関数で選んでいる
// 実際の原稿では、caption に指定の言語の説明を直接書けばよい
#let caption-ja-or-en(ja, en) = {
  if conference-name in ("日本ロボット学会学術講演会", "システム制御情報学会 研究発表講演会") { ja } else { en }
}

= はじめに <sec:info>
これは#conference-name;のサンプルを参考に作成しています。
#red-warn[実用の際には適宜投稿先の規定を必ずご確認ください。]
発表論文原稿をPDFでご執筆いただき、学会のホームページにアップロードしてください。
このファイルはこのテンプレートの使い方を示しており、同時に発表論文の見本でもあります。
執筆の時は以下の説明をよく読み、執筆要項に従ったフォーマットでご提出ください。
アップロードしたPDFがそのまま公開されます。
というような説明が書かれるであろうテンプレートを作ってみました。
本稿では、このテンプレートファイルの使い方および Typst による執筆作業の概要について解説します。
この原稿のソースコードは https://github.com/kimushun1101/typst-jaconf で公開しております。
ご要望や修正の提案があれば、Issue や Pull Request でお知らせください。筆者に届く形であればSNSなど他の手段でも構いません。
Typst の概要についてお知りになりたい方は、https://github.com/kimushun1101/How-to-use-typst-for-paper-ja にもスライド形式の資料を用意しておりますので、ぜひこちらもご覧ください。

= テンプレートファイルの使い方 <sec:usage>
GitHub に慣れていればテンプレートリポジトリを使用して、新しいリポジトリを作成してクローン。不慣れであれば zip ダウンロードして展開してください。

テンプレートファイルは以下の3つの方法で実行できることを確認しています。
+ VS Code とその拡張機能を使う。
+ Typst app にアップロードする。
+ CLI (Command Line Interface) でコンパイルする。
もちろん他のエディターの拡張機能など、異なる方法での執筆も可能ですが、ここではこの3つの方法について説明します。

== Visual Studio Code による執筆
エディターソフトのこだわりが無い方にはVisual Studio Code (VS Code)の使用をオススメします。
VS Code の拡張機能であるTinymist Typstをインストールすれば、そのPreview機能によって、編集中においても現在の出力結果を常に確認できます。
このリポジトリをクローンしてVS Code で開いた場合、Tinymist Typstがインストールされていなければ拡張機能のRecommendationsに表示されるのでインストールしてください。
表示されない場合には、VS Codeの拡張機能検索からインストールしてください。

== Typst app へのアップロード
Typst appはブラウザ上で動作するため、OSに依存しません。
有料のプランもありますが、無料プランでも十分な機能が使えます。
たとえば、URLを共有して他の人と共同編集することも可能です。
Typst appのページ https://typst.app/ から`Sign up`でアカウントを作成してください。
ご自身のページを開いたら`Empty document`から新規プロジェクトを作成できます。
`git clone`やzip展開したファイルおよびフォルダーをアップロードしてください。

== Typst CLI でコンパイル
ターミナルでのコマンド操作でコンパイルする方法もあります。
何か不具合があるときには、こちらでのコンパイルが一番確実です。

=== インストール <sec:typst-install>
- Windowsの場合\ Windows PowerShellから以下のコマンドでインストールできます。
```powershell
winget install --id Typst.Typst
```
- Macの場合\ Homebrewを使ってインストールできます。
```sh
# Homebrewのインストール
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# Typst のインストール
brew install typst
```
- Ubuntuの場合\ Snapからインストールできます。
```sh
# Snapのインストール
sudo apt update
sudo apt install snapd
# Typstのインストール
sudo snap install typst
```
- Rustを通じてインストール\ OSに依存せずRustのcargoを使ってインストールすることもできます。
```sh
# Rustのインストール
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
# Typstのインストール
cargo install --locked typst-cli
```

=== コンパイル
ターミナルで対象のディレクトリに移り
```sh
typst compile example.typ
```
とコマンドすればexample.pdfをビルドできます。
編集しながら自動でコンパイルしたい場合は
```sh
typst watch example.typ
```
というコマンドもあります。

= 原稿の体裁 <sec:format>
このテンプレートのソースコードはcharged-ieeeとabiding-ifacconfなどのテンプレートを参考にして作成しました。
テンプレートの検索はTypst Universe https://typst.app/universe ででき、そこで掲載されているテンプレートのソースコードは https://github.com/typst/packages/tree/main/packages/preview で見ることができます。
ここで実行しているテンプレートファイルは "examples/学会名/" に格納しています。
体裁は、各学会が公開している執筆要領や見本に近づけました。
#context{
  show "，": "、"
  show "．": "。"
  [句読点は全角の "，" と "．" を使用します．example.typ に記載した"、"や"。"は自動で変換されます．]
}

== レイアウトとフォント
用紙サイズは A4 です。
余白は学会ごとに異なり、"examples/学会名/lib.typ" の `paper-margin` で決めています。指定がなければ、上 20 mm、下 27 mm、左右 20 mm です。
タイトル、著者、アブストラクトはシングルコラム、本文はダブルコラムです。
アブストラクトは、本文より左右の余白を広く取っています。

フォントの設定は @tab:fonts の通りです。
文字のサイズは学会ごとに異なり、"examples/学会名/lib.typ" で `jaconf` 関数に渡す引数で決めています。
指定のない引数は、`jaconf` 関数のデフォルト値になります。
ただし、`sice-si` の節のタイトルは、同じファイルの中で 11 pt に指定しています。
ここで、ゴシック体や明朝体の具体的なフォントファミリーは @sec:paper-info のコード内で設定しています。

#figure(
  placement: bottom,
  caption: caption-ja-or-en[フォントの設定][Font settings],
  table(
    columns: 3,
    stroke: none,
    table.header(
      [項目],
      [サイズの引数],
      [フォント],
    ),
    table.hline(),
    [和文タイトル], [`font-size-title`], [ゴシック体],
    [和文著者名], [`font-size-authors`], [明朝体],
    [英文タイトル], [`font-size-title-en`], [欧文],
    [英文著者名], [`font-size-authors-en`], [欧文],
    [章タイトル], [`font-size-heading`], [ゴシック体],
    [節、項のタイトル], [`font-size-main`], [ゴシック体],
    [本文], [`font-size-main`], [明朝体],
    [参考文献], [`font-size-bibliography`], [明朝体],
  )
) <tab:fonts>

== 数式・図・表
数式番号は @eq:system のように数式の右側に、図のタイトルは "@fig:quadratic タイトル名"のように図の下部に、表のタイトルは "@tab:fonts タイトル名" のように表の上部につきます。
キャプションの言語は、投稿先によって日本語や英語に指定されています。指示に従ってください。

== 定理環境
以下はtheorem環境の使用例です。
定理などのタイトルフォントをゴシックにしています。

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

== 特殊な章
謝辞と参考文献には、他の章とは異なり章番号をつけません。
参考文献と付録の見出しの文字や位置は、学会ごとの体裁に合わせています。
付録は "A" のように番号の代わりにアルファベットがつくようにしています。

= 編集の仕方 <sec:edit>

== 論文情報の編集 <sec:paper-info>
example.typ の文頭にある以下のコードを解説します。
```typ
// Select the Template
#import "mscs/lib.typ": mscs as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "rengo/lib.typ": rengo as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "rsj-conf/lib.typ": rsj-conf as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "sci/lib.typ": sci as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "sice-si/lib.typ": sice-si as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name

// デフォルト値でよい引数は省略可能
#show: temp.with(
  // 基本 Basic
  title: [Typst を使った国内学会論文の書き方 \ - 国内学会予稿集に似せたフォーマットの作成 - ],
  title-en: [How to Write a Conference Paper in Japanese],
  authors: [◯ 著者姓1 著者名1、著者姓2 著者名2(○○○大学)、著者姓3 著者名3 (□□□株式会社)],
  authors-en: [\*A. First, B. Second (○○○ Univ.), and C. Third (□□□ Corp.)],
  abstract: [#lorem(80)],
  keywords: ([Typst], [conference paper writing], [manuscript format]),
  // フォント名 Font family
  font-gothic: "Noto Sans CJK JP",
  font-mincho: "Noto Serif CJK JP",
)
```
先頭の`#import`の行は、この原稿の体裁を設定するためのソースコードをimportしています。
これはexample.typ と同じディレクトリにある"mscs"ディレクトリの"lib.typ"ファイルを指定しており、`mscs`関数を`temp`関数として読み出し、他の関数はそのまま読み出しています。
コメントアウトしてある`#import`の行は他の学会のテンプレートです。コメントアウトを切り替えることで、そのテンプレートを適用できます。
`#show: temp.with(`では、`#import`で読み込んだ関数を使用して、原稿体裁を作成しています。
`title`には日本語タイトル、`title-en`には英語タイトル、`authors`には著者一覧、`authors-en`には英語の著者一覧、`abstract`にはアブストラクト、`keywords`にはキーワード、`font-gothic`と`font-mincho`には使用するフォントファミリーを記載します。
英文のタイトル・著者名・アブストラクト・キーワードと、参考文献の英数字のフォントは学会ごとに決めており、`font-latin`で変更できます。`sice-si`では和文の著者名と本文の英数字にも使います。
タイトルなどで途中改行をしたい場合には、`\`で改行してください。
アブストラクトに入力されている`lorem` 関数は英文のダミーテキストを作成してくれる関数です。
`keywords` は`()` のリスト形式で指定されていることに注意してください。
フォントに関しては、設定したフォントがお使いのコンピュータになければ警告を出します。
以下のコマンドで使用可能なフォント一覧を確認できます。
```sh
typst fonts
```
こちらで存在するフォントを設定してください。
たとえば、Windowsであれば"MS PGothic" や "MS PMincho" が、Macであれば"Hiragino Kaku Gothic Pro" や "Hiragino Mincho Pro" が使えるかと思います。
また、使用したいフォントがない場合には、フォントをインストールしてください。

== 基本的な文法
章は `=`、節は `==`、項は `===` で始めます。
改段落は LaTeX と同じく改行を 2 つ以上挟みます。
数字つき箇条書きは `+` で、数字なしの箇条書きは `-` を文頭につけて書くことができます。
テキストの装飾は text 関数で行えます。
LaTeX に慣れている方は、Typst 公式ページの https://typst.app/docs/guides/guide-for-latex-users/ を読むと雰囲気がつかめると思います。

== 数式
数式番号をつけるような中央揃えの数式は、最初の`$` の後ろと閉じの`$` の前にスペースを挟み
```typ
  $ dot(x) &= A x + B u \
  y &= C x $ <eq:system>
```
のように書き、文中に書く数式は、`$` の前後にスペースを挟まず
```typ
  $x in RR^n$
```
というように書きます。
ここで `<eq:system>` は引用するときのラベルになります。

出力例はつぎの通りです。
以下のシステムを考える。
$ dot(x) &= A x + B u \
 y &= C x $ <eq:system>
ここで $x in RR^n$ は状態、$u in RR^m$ は入力、$y in RR^l$ は出力、$A in RR^(n times n)$、$B in RR^(n times m)$。および $C in RR^(l times n)$ は定数行列である。
このシステムに対して、目標値 $r(t)$ に対する偏差を $e = r - y$ とした以下の PI 制御器を使用する。
$ u = K_P e + K_I integral_0^t e d t $ <eq:PI-controller>
ただし、$K_P$ と $K_I$ はそれぞれ比例ゲイン、積分ゲインとする。

== 図と表
SVGとPNGの表示例としては以下の通りです。
図と表のコード例のキャプションは、英語で書く学会の場合です。
```typ
  #figure(
    placement: bottom,
    image("figs/quadratic.svg", width: 90%),
    caption: [Graph of $x^2$],
  ) <fig:quadratic>

  #figure(
    placement: bottom,
    image("figs/sqrt-and-sin.png", width: 90%),
    caption: [Graphs of $sqrt(x)$ and $sin x$],
  ) <fig:sqrt-sin>
```
ここで placement は、紙面の上 (top) に寄せるか下 (bottom) に寄せるかを決められます。言及している文章に近い方や見栄えが良い方に調整してください。

#figure(
  placement: bottom,
  image("figs/quadratic.svg", width: 90%),
  caption: caption-ja-or-en[$x^2$ のグラフ][Graph of $x^2$],
) <fig:quadratic>

#figure(
  placement: bottom,
  image("figs/sqrt-and-sin.png", width: 90%),
  caption: caption-ja-or-en[$sqrt(x)$ と $sin x$ のグラフ][Graphs of $sqrt(x)$ and $sin x$],
) <fig:sqrt-sin>

@tab:fonts は以下で記述されております。
```typ
  #figure(
    placement: top,
    caption: [Font settings],
    table(
      columns: 3,
      stroke: none,
      table.header(
        [項目],
        [サイズの引数],
        [フォント],
      ),
      table.hline(),
      [和文タイトル], [`font-size-title`], [ゴシック体],
      [和文著者名], [`font-size-authors`], [明朝体],
      [英文タイトル], [`font-size-title-en`], [欧文],
      [英文著者名], [`font-size-authors-en`], [欧文],
      [章タイトル], [`font-size-heading`], [ゴシック体],
      [節、項のタイトル], [`font-size-main`], [ゴシック体],
      [本文], [`font-size-main`], [明朝体],
      [参考文献], [`font-size-bibliography`], [明朝体],
    )
  ) <tab:fonts>
```
table の columns の数に応じて、文字列の配列が自動的に整列されます。
`stroke: none` は枠線を消しています。
`table.hline()` を挟むとその位置に横線を引けます。

== 定理環境 <sec:theorem>
@def:definition1 や @lem:lemma1 などは以下で記述されております。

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

#red-warn[
  ここで、`definition`, `lemma`, `theorem`, `corollary`, `proof`は `lib.typ` で定義している関数であり、`#import`しなければ使用できません。
]
```typ
#import "mscs/lib.typ": mscs as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
```
さらに元をたどると#link("https://github.com/kimushun1101/typst-jaconf/blob/main/src/lib.typ#L3")[`lib.typ`]でctheoremsパッケージ (https://typst.app/universe/package/ctheorems) をインポートして使用しております。
#red-warn[他のテンプレートを使用する際には#link("https://github.com/kimushun1101/typst-jaconf/blob/main/src/lib.typ#L6-L63")[`lib.typ`のコード]を参考に、以下のようにご自身のコード内で定義および有効化をしてください。]

```typ
#import "@preview/ctheorems:2.0.0": thm, thm-fmt-block, thm-rules, proof as thm-proof
// Theorem environments
#let thmja(counter, supplement) = thm.with(
  supplement: text(font: "Noto Sans CJK JP", supplement),
  counter: counter,
  base: none,
  fmt: thm-fmt-block.with(name-fmt: name => emph[(#name)], title-fmt: strong, body-fmt: body => body, separator: [#h(0.5em)]),
)
#let definition = thmja("definition", [定義])
#let lemma = thmja("lemma", [補題])
#let theorem = thmja("theorem", [定理])
#let corollary = thmja("corollary", [系])
#let proof = thm-proof.with(supplement: text(font: "Noto Sans CJK JP")[証明], counter: "proof", title-fmt: strong, separator: [#h(0.9em)])
// Enable packages.
#show: thm-rules.with(qed-symbol: $square$)
```
なお、`thm-rules`は数式にもshow ruleを設定するため、番号なしの数式がある文書では式番号がずれることがあります。

== 参考文献
参考文献は `refs.yml` に記載してください。
Hayagriva という YAML 形式のフォーマットに従っています。
編集するだけであれば特に解説する必要はないと思います。
詳細が気になる方は https://github.com/typst/hayagriva をご参照ください。
参考文献の体裁は `examples/学会名/` にあるCSLファイルで制御しています。
これはCitation Style LanguageというXML形式で記述されております。
CSLファイルは著者が編集する必要はありませんが、詳細が気になる方は https://citationstyles.org/ をご参照ください。
日本語論文として重要な点は、CSL ファイルでは Hayagriva で記述された `language` の属性を見て、著者表示を"カンマ区切りのみ"にするか"カンマ区切り+最終著者の前にand" にするかを決定している点です。
したがって、英語文献だけでしたら YAML ファイルの代わりに bib ファイルも使用することができます。

文献内で引用された順番にフォーマットを整えて自動で参考文献の章が作られます。
引用の方法については後述します。
完成原稿では推奨されませんが、引用されていない論文も記載したい場合には full: true にすれば、すべての文献が出力されます。

== 引用
引用は "\@label" と記述することで、数式であれば@eq:system、図であれば@fig:quadratic、表であれば@tab:fonts、セクションであれば@sec:edit、節や項があるセクションであれば@sec:typst-install、付録セクションであれば@appendix:edit、参考文献であれば@kimura2015asymptotic のように表示されます。
参考文献は連続して引用すると @kimura2025collision @kimura2021control @kimura2020facility @khalil2002control @sugie1999feedback @caamp2025aisuitcase と表示されます。
文法上では特に規則はありませんが、個人的にはラベルの命名規則として、数式の場合には "eq:" から、図の場合には "fig:" から、表の場合には"tab:" から、セクションの場合には "sec:" から、付録セクションであれば "appendix:" から始めるようにラベル名を設定しており、参考文献のラベルは "著者名発行年タイトルの最初の単語"で名付けております。

= おわりに <sec:conclusion>
まだまだTypst自体は発展途上中であり、最新の状態は日々変化しております。
また筆者の理解や表現が誤っている箇所もあるかと思います。
対応していただきたい内容や修正していただきたい内容などありましたら、#link("https://github.com/kimushun1101/typst-jaconf")[GitHub] を通して、Issues や Pull Requests をいただけますと幸いです。
このテンプレートは日本語論文のために作成しておりますため、日本語での投稿で構いません。もちろん英語での投稿でも問題ありません。
誤字脱字や文法、表現など細かい修正でも大変ありがたいです。
筆者は、Typstが普及するためには学会のフォーマットで配布されることが不可欠だと感じています。
異なる学会のフォーマットも随時`examples`ディレクトリに追加していこうと思っております。
これらのファイルがTypst が普及の一助となれば幸いです。

#heading(numbering: none)[謝辞]
謝辞のように章番号を振らない見出しは、`#heading(numbering: none)[謝辞]`と書きます。
「この研究は☆☆☆の助成を受けて行われました。」や「〇〇〇大学との共同研究です。」
みたいな文章が書かれることを想定しています。
最後までお読みいただき誠にありがとうございました。

#bibliography("refs.yml", full: false)

#show: appendix
// #show: appendix.with(numbering-appendix: "A.1")

= 付録の書き方 <appendix:edit>
参考文献の後ろに付録を付けたい場合には、
```typ
  #show: appendix
```
を追加してください。
その場所に`heading-appendix`で設定した文字が挿入されます。
それ以降に見出しを書くことで、章番号が`numbering-appendix`で設定した体裁で見出しがつきます。
章番号はアルファベット順につきます。
体裁を変更する場合には、`#show: appendix.with(numbering-appendix: "A.1")`のように指定し、
`lib.typ`で`jaconf`関数に渡す`numbering-appendix`も同じ値にしてください。`rsj-conf`では、`#show: temp.with(`の引数に同じ値を渡します。
これを怠ると、@appendix:edit のようなラベルがうまく機能しません。

また、@sec:theorem に示す定理環境と同様に、
#red-warn[`appendix`はこのテンプレートで定義している関数であり、`#import`しなければ使用できません。]

= 付録に複数のセクションがある場合
2つ目のセクションはBとなります。

== サブセクションの番号
サブセクションはB.1のようになります。
図はセクションアルファベットとリセットされた図番号が組み合わさります。

#figure(
  placement: bottom,
  image("figs/quadratic.svg", width: 90%),
  caption: caption-ja-or-en[$x^2$ のグラフ][Graph of $x^2$],
) <fig:appendix>
