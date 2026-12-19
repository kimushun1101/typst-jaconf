// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

#let conference-name = "システム制御情報学会 研究発表講演会"
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#let sci(
  title: [日本語タイトル],
  title-en: [],
  authors: [著者],
  authors-en: [],
  abstract: none,
  keywords: (),  // ページレイアウトにキーワードはないので、渡しても表示しない
  font-gothic: "Noto Sans CJK JP",
  font-mincho: "Noto Serif CJK JP",
  font-latin: "New Computer Modern",
  body
) = {
  show: jaconf.with(
    // 基本 Basic
    title: title,
    title-en: title-en,
    authors: authors,
    authors-en: authors-en,
    abstract: abstract,
    keywords: keywords,
    // フォント名 Font family
    font-heading: font-gothic,
    font-main: font-mincho,
    font-latin: font-latin,
    // 外観 Appearance
    paper-margin: (top: 25mm, bottom: 30mm, left: 18mm, right: 18mm),
    front-matter-order: ("title", "title-en", "authors", "authors-en", "abstract"),
    abstract-margin: (top: 1em, bottom: 1em, left: 10mm, right: 10mm),
    bibliography-style: bytes(read("sci.csl")),
    // 見出し Headings
    heading-abstract: [*Abstract--*],
    heading-keywords: [*Keywords*: ],
    heading-bibliography: [参考文献],
    heading-appendix: [付録],
    // フォントサイズ Font size
    font-size-heading: 12pt,
    font-size-main: 10pt,
    font-size-bibliography: 10pt,
    // 補足語 Supplement
    supplement-image: [Fig.],
    supplement-table: [Table],
    supplement-separator: [: ],
  )
  body
}
