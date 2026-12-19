// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

#let conference-name = "制御部門マルチシンポジウム"
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#let mscs(
  title: [日本語タイトル],
  title-en: [],
  authors: [著者],
  authors-en: [],
  abstract: none,
  keywords: (),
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
    bibliography-style: bytes(read("sice.csl")),
    // 見出し Headings
    heading-abstract: [*Abstract--*],
    heading-keywords: [*Key Words:*],
    heading-bibliography: [#h(1em)参考文献],
    heading-appendix: [#h(1em)付録],
    // フォントサイズ Font size
    font-size-title: 16pt,
    font-size-heading: 11pt,
    font-size-abstract: 9pt,
    // 補足語 Supplement
    supplement-image: [Fig.],
    supplement-table: [Table],
    supplement-separator: [: ],
  )
  body
}
