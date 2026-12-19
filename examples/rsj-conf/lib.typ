// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

#let conference-name = "日本ロボット学会学術講演会"
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix as jaconf-appendix

#let rsj-conf(
  title: [日本語タイトル],
  title-en: [],
  authors: [著者],
  authors-en: [],
  abstract: none,
  keywords: (),  // 執筆要領ではキーワードは不要なので、渡しても表示しない
  font-gothic: "Noto Sans CJK JP",
  font-mincho: "Noto Serif CJK JP",
  font-latin: "New Computer Modern",
  abstract-language: "en",
  // 和文原稿には英文の題目・著者名を併記しない。レター同時投稿で併記する場合には、
  // ("title", "authors", "title-en", "authors-en", "abstract") を渡す
  front-matter-order: ("title", "authors", "abstract"),
  numbering-appendix: "A.1.",  // 変える時は #show: appendix.with(numbering-appendix: "A.1") の呼び出しにも同じ引数を与えてください。
  body
) = {
  // 英文だけの原稿 (和文の題目・著者名が空) では、その位置に英文の題目・著者名を出す
  let order = if type(front-matter-order) == str { (front-matter-order,) } else { front-matter-order }
  // 空白やコメントだけの欄も空とみなす
  let blank(it) = it in (none, [], [ ], "", parbreak()) or (type(it) == content and it.has("children") and it.children.all(blank))
  let order = if not blank(title) or not blank(authors) { order } else { order.map(item => {
    if item == "title" and "title-en" not in order { "title-en" }
    else if item == "authors" and "authors-en" not in order { "authors-en" }
    else { item }
  })}
  show: jaconf.with(
    // 基本 Basic
    title: title,
    title-en: title-en,
    authors: authors,
    authors-en: authors-en,
    abstract: abstract,
    keywords: none,
    // フォント名 Font family
    font-heading: font-gothic,
    font-main: font-mincho,
    font-latin: font-latin,
    // 外観 Appearance
    spacing-heading: 10pt,
    front-matter-order: order,
    bibliography-style: bytes(read("rsj-conf.csl")),
    abstract-language: abstract-language,
    // 見出し Headings
    heading-abstract: [#h(1em)],
    heading-bibliography: block(width: 100%, align(center)[参　考　文　献]),
    heading-appendix: block(width: 100%, align(center)[付　録]),
    // フォントサイズ Font size
    font-size-title: 18pt,
    font-size-heading: 11pt,
    font-size-bibliography: 9pt,
    // 補足語 Supplement
    supplement-image: [図],
    supplement-table: [表],
    supplement-separator: [　],
    // 番号付け Numbering
    // 章は「1.」、節以下は「1.1」「1.1.1」
    numbering-headings: (..n) => numbering(if n.pos().len() == 1 { "1." } else { "1.1" }, ..n),
    numbering-appendix: numbering-appendix,
  )
  body
}

#let appendix(numbering-appendix: "A.1.", body) = {
  jaconf-appendix(numbering-appendix: numbering-appendix, body)
}
