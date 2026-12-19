// MIT No Attribution
// Copyright 2024, 2025 Shunsuke Kimura

// Select the Template
// #import "mscs/lib.typ": mscs as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
#import "rengo/lib.typ": rengo as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "rsj-conf/lib.typ": rsj-conf as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "sci/lib.typ": sci as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name
// #import "sice-si/lib.typ": sice-si as temp, definition, lemma, theorem, corollary, proof, qedhere, appendix, conference-name

// With language: "en", the Japanese title and authors are not shown.
#show: temp.with(
  language: "en",
  title-en: [Sample Manuscript in English \ for a Japanese Academic Conference],
  authors-en: [\*Taro Jido, Hanako Seigyo (Rengo Univ.), and Jiro Jido (Rengo Corp.)],
  abstract: [This document is a sample manuscript written in English. It shows how to write a paper with this template, and it also works as an example of the resulting layout. The layout resembles the one of the selected conference, but it is not an official template. Please check the guidelines of the conference before submission.],
  keywords: ([Typst], [conference paper writing], [manuscript format]),
)

= Introduction <sec:introduction>
This sample explains how to write an English manuscript.
Set `language: "en"` in the first show rule, and select the conference by switching the import lines at the top of this file.
@sec:style describes the style of the manuscript, @sec:theorems shows the theorem environments, and @app:figures shows how to write an appendix.

= Style of Manuscript <sec:style>
== General Information
The paper size, the margins, and the character sizes are set in `lib.typ` of each conference.
The page limit and the maximum file size depend on the conference.

Write the paper in the following order:
- Paper title
- Author names and affiliations
- Abstract
- Keywords, if the conference requires them
- Main body and references

Most of the conferences ask authors to mark the presenter.
Follow the guidelines for the mark to use.

== Figures and Tables
Refer to figures and tables by their labels, as in @fig:quadratic and @tab:names.
Characters in figures and tables should be large enough to read.

#figure(
  image("figs/quadratic.svg", width: 80%),
  caption: [A sample figure.],
) <fig:quadratic>

#figure(
  placement: bottom,
  caption: [Words that depend on the language.],
  table(
    columns: 2,
    stroke: none,
    table.header([Item], [Output]),
    table.hline(),
    [Reference to a section], [@sec:style],
    [Reference to an appendix], [@app:figures],
    [Reference to a theorem], [@thm:sample],
    [Figure], [@fig:quadratic],
    [Table], [@tab:names],
  ),
) <tab:names>

== Equations
An example of equations is as follows:
$ dot(x)(t) &= A x(t) + B u(t), $ <eq:system>
$ y(t) &= C x(t) + D u(t). $ <eq:output>
Equations are referred to by their numbers, as in @eq:system and @eq:output.

== Theorems <sec:theorems>
The following are examples of the theorem environments.

#definition("Term A")[
  Write the definition of the term A here.
] <def:sample>
#lemma[
  Write a lemma here. The title can be omitted.
] <lem:sample>
#theorem("Theorem B")[
  Write a theorem here. It can refer to @def:sample and @lem:sample.
] <thm:sample>
#corollary[
  Write a corollary here.
]
#proof([of @thm:sample])[
  Write a proof here. A box is placed at the end of the proof.
]

= Citations
Cite references by their keys: a journal paper @kimura2015asymptotic, a conference paper @kimura2021control, and a book @khalil2002control.
Write the references in a YAML file such as `refs.yml`, and do not specify `language` for English references.

#bibliography("refs.yml")

#show: appendix

= Figures in the Appendix <app:figures>
Figures in the appendix are numbered separately, as in @fig:appendix.

#figure(
  image("figs/quadratic.svg", width: 60%),
  caption: [A sample figure in the appendix.],
) <fig:appendix>
