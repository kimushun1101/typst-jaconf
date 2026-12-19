// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

#let conference-name = "システム制御情報学会 研究発表講演会"
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#let sci(
  language: "ja",  // 原稿の言語。"ja" or "en"。"en" では title-en と authors-en だけを出す
  title: [日本語タイトル],
  title-en: [],
  authors: [著者],
  authors-en: [],
  abstract: none,
  keywords: (),  // ページレイアウトにキーワードはないので、渡しても表示しない
  font-gothic: "Noto Sans CJK JP",
  font-mincho: "Noto Serif CJK JP",
  font-latin: "New Computer Modern",
  // 要項の指定は上 25mm、下 30mm 以上。文字の端が少しはみ出すので、上下は 1mm 広くしている。一部の辺だけの指定も可能
  paper-margin: (top: 26mm, bottom: 31mm, left: 18mm, right: 18mm),
  body
) = {
  let en = language == "en"
  // 行末の句読点やハイフンを余白にはみ出させない
  set text(overhang: false)
  // 指定のない辺は要項の値で補う
  let paper-margin = if type(paper-margin) == dictionary {
    let fill(side, axis, default) = paper-margin.at(side, default: paper-margin.at(axis, default: paper-margin.at("rest", default: default)))
    // inside・outside は left・right と併用できない
    let (l, r) = if "inside" in paper-margin or "outside" in paper-margin { ("inside", "outside") } else { ("left", "right") }
    paper-margin + (top: fill("top", "y", 26mm), bottom: fill("bottom", "y", 31mm), (l): fill(l, "x", 18mm), (r): fill(r, "x", 18mm))
  } else { paper-margin }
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
    paper-margin: paper-margin,
    front-matter-order: if en { ("title-en", "authors-en", "abstract") } else { ("title", "title-en", "authors", "authors-en", "abstract") },
    abstract-margin: (top: 1em, bottom: 1em, left: 10mm, right: 10mm),
    bibliography-style: bytes(read("sci.csl")),
    // 見出し Headings
    heading-abstract: [*Abstract--*],
    heading-keywords: [*Keywords*: ],
    heading-bibliography: if en [References] else [参考文献],
    heading-appendix: if en [Appendix] else [付録],
    // フォントサイズ Font size
    font-size-heading: 12pt,
    font-size-main: 10pt,
    font-size-bibliography: 10pt,
    // 補足語 Supplement
    supplement-image: if en [Fig.] else [図],
    supplement-table: if en [Table] else [表],
    supplement-separator: [: ],
  )
  body
}
