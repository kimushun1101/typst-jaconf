# Writing in English with jaconf

[jaconf](https://typst.app/universe/package/jaconf) is a Typst template for papers of academic conferences in Japan. This guide is for authors who write an English manuscript. The [README](README.md) is in Japanese.

## Getting started

Install Typst 0.15.0 or later, and create `main.typ` with the following content.

```typ
#import "@preview/jaconf:0.8.0": jaconf, definition, lemma, theorem, corollary, proof, qedhere, appendix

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

```sh
typst compile main.typ
```

## Samples for conferences

The following samples resemble the formats of five conferences. They are not official templates. Check the guidelines of the conference before submission.

| Conference | Download | Keywords |
|---|---|---|
| SICE Multi-Symposium on Control Systems (制御部門マルチシンポジウム) | [jaconf-mscs.zip](https://github.com/kimushun1101/typst-jaconf/releases/latest/download/jaconf-mscs.zip) | Printed |
| Japan Joint Automatic Control Conference (自動制御連合講演会) | [jaconf-rengo.zip](https://github.com/kimushun1101/typst-jaconf/releases/latest/download/jaconf-rengo.zip) | Printed |
| Annual Conference of the Robotics Society of Japan (日本ロボット学会学術講演会) | [jaconf-rsj-conf.zip](https://github.com/kimushun1101/typst-jaconf/releases/latest/download/jaconf-rsj-conf.zip) | Not printed |
| Annual Conference of the Institute of Systems, Control and Information Engineers (システム制御情報学会 研究発表講演会) | [jaconf-sci.zip](https://github.com/kimushun1101/typst-jaconf/releases/latest/download/jaconf-sci.zip) | Not printed |
| SICE SI Annual Conference (SICE SI部門講演会) | [jaconf-sice-si.zip](https://github.com/kimushun1101/typst-jaconf/releases/latest/download/jaconf-sice-si.zip) | Not printed |

Extract the zip file, compile `example-en.typ`, and edit it to write your paper.

```sh
typst compile example-en.typ
```

## What `language: "en"` changes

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

## Theorems

The theorem environments take an optional name, and can be referred to by a label.

```typ no-run
#theorem("Name of the theorem")[
  Write a theorem here.
] <thm:main>
#proof([of @thm:main])[
  Write a proof here. A box is placed at the end.
]
```

## References and appendix

Write the references in a BibTeX file or a Hayagriva YAML file. Set `bibliography-style` to change the style, for example to `"ieee"`.

```typ no-run
#bibliography("refs.bib")
```

Do not write `language` or `langid` in English entries, because the bundled styles format such entries as Japanese ones. If your reference manager exports these fields, remove them with `drop-english-language`. The file itself is not changed.

```typ no-run
#import "@preview/jaconf:0.8.0": drop-english-language

#bibliography(drop-english-language(read("refs.bib")))
```

To add an appendix, put the following line after the references.

```typ no-run
#show: appendix
```

## Arguments

All the arguments and their default values are listed in the [README](README.md#引数の一覧).
