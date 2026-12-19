// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

#let conference-name = "自動制御連合講演会"
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#let rengo(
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
    spacing-heading: 1.5em,
    bibliography-style: bytes(read("rengo.csl")),
    abstract-language: "en",  // "ja" or "en"
    // 見出し Headings
    heading-abstract: [*Abstract:*],
    heading-keywords: [*Keywords:*],
    heading-bibliography: if en [References] else [参考文献],
    heading-appendix: if en [Appendix] else [付録],
    // フォントサイズ Font size
    font-size-title-en: if en { 16pt } else { 12pt },
    font-size-heading: if en { 12pt } else { 11pt },
    font-size-bibliography: 10pt,
    // 補足語 Supplement
    supplement-image: [Fig.],
    supplement-table: [Table],
  )
  body
}
