// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

#let conference-name = "SICE SI部門講演会"
#import "@preview/jaconf:0.7.2": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

#let sice-si(
  title: [日本語タイトル],
  title-en: [],
  authors: [著者],
  authors-en: [],
  abstract: none,
  keywords: (),  // 執筆要領の構成にキーワードはないので、渡しても表示しない
  font-gothic: "Noto Sans CJK JP",
  font-mincho: "Noto Serif CJK JP",
  font-latin: ("Times New Roman", "Libertinus Serif"),  // 先頭から順に探す。無いフォントがあると警告が出る
  body
) = {
  // 本文の英数字にも font-latin を使い、和文と、和欧で共通の記号 (引用符など) は font-mincho で組む
  let latin = regex("[^\u{00B7}\u{2013}\u{2014}\u{2018}\u{2019}\u{201C}\u{201D}\u{2025}-\u{2027}\u{2E3A}\u{2E80}-\u{9FFF}\u{F900}-\u{FAFF}\u{FF00}-\u{FFEF}\u{20000}-\u{3FFFF}]")
  let to-array(font) = if type(font) == array { font } else { (font,) }
  let font-main = (
    ..to-array(font-latin).map(font => (covers: latin) + if type(font) == str { (name: font) } else { font }),
    ..to-array(font-mincho),
  )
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
    font-main: font-main,
    font-latin: font-latin,
    // 外観 Appearance
    paper-margin: (top: 20mm, bottom: 27mm, x: 15mm),
    paper-columns: 2,  // 1: single column, 2: double column
    page-number: none,  // e.g. "1/1"
    column-gutter: 7.5mm,
    spacing-heading: 0.5em,
    front-matter-order: ("title", "authors", "title-en", "authors-en", "abstract"),  // 独自コンテンツの追加も可能
    front-matter-spacing: 1.5em,
    front-matter-margin: 2.0em,
    abstract-margin: (top: 1em, bottom: 1em, left: 10mm, right: 10mm),
    abstract-language: "en",  // "ja" or "en"
    bibliography-style: bytes(read("sice-si.csl")),  // 独自の CSL は bytes(read(...)) で渡す。"sice.csl", "rsj.csl", "ieee" などは文字列で指定できる
    // 見出し Headings
    heading-abstract: [Abstract:],
    heading-bibliography: [参考文献],
    heading-appendix: [付録],
    // フォントサイズ Font size
    font-size-title: 16pt,
    font-size-title-en: 16pt,
    font-size-authors: 12pt,
    font-size-authors-en: 12pt,
    font-size-abstract: 9pt,
    font-size-heading: 12pt,
    font-size-main: 10pt,
    font-size-bibliography: 10pt,
    // 補足語 Supplement
    supplement-image: [Fig.],
    supplement-table: [Table],
    supplement-separator: [　],
    // 番号付け Numbering
    // 章は「1.」、節以下は「1.1」「1.1.1」
    numbering-headings: (..n) => numbering(if n.pos().len() == 1 { "1." } else { "1.1" }, ..n),
    numbering-equation: "(1)",
    numbering-appendix: "A.1",  // #show: appendix.with(numbering-appendix: "A.1") の呼び出しにも同じ引数を与えてください。
  )
  // 節の見出しは 11pt、図表の「Fig. 1」「Table 1」は太字
  show heading.where(level: 2): set text(size: 11pt)
  show figure.caption: it => context {
    if it.numbering == none or it.supplement in (none, []) {
      it
    } else {
      strong[#it.supplement~#it.counter.display(it.numbering)]
      it.separator
      it.body
    }
  }
  body
}
