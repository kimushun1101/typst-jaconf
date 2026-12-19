// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

#let conference-name = "制御部門マルチシンポジウム"
#import "@preview/jaconf:0.8.0": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#let mscs(
  language: "ja",  // 原稿の言語。"ja" or "en"。"en" では title-en と authors-en だけを出す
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
  let en = language == "en"
  show: jaconf.with(
    // 基本 Basic
    language: language,
    title: title,
    title-en: title-en,
    authors: authors,
    authors-en: authors-en,
    abstract: abstract,
    keywords: keywords,
    // フォント名 Font family
    font-heading: if en { (font-latin, font-gothic).flatten() } else { font-gothic },
    font-main: if en { (font-latin, font-mincho).flatten() } else { font-mincho },
    font-latin: font-latin,
    // 外観 Appearance
    bibliography-style: bytes(read("sice.csl")),
    // 見出し Headings
    heading-abstract: [*Abstract--*],
    heading-keywords: [*Key Words:*],
    heading-bibliography: if en [#h(1em)References] else [#h(1em)参考文献],
    heading-appendix: if en [#h(1em)Appendix] else [#h(1em)付録],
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
