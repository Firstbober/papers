// Academic preprint template (self-contained, no external packages).
// Clean LaTeX/GPT-1 & NeurIPS-inspired typography, natural vertical rhythm,
// and true three-line booktabs tables.

#let booktabs(
  columns: auto,
  align: left,
  text-size: 8.8pt,
  inset: (x: 6pt, y: 4.5pt),
  header: (),
  ..rows,
) = {
  set text(size: text-size, hyphenate: false)
  set par(justify: false, leading: 0.5em)
  table(
    columns: columns,
    align: align,
    stroke: none,
    inset: inset,
    table.header(
      table.hline(stroke: 0.8pt + black),
      ..header.map(h => text(weight: "bold", size: text-size)[#h]),
      table.hline(stroke: 0.5pt + black),
    ),
    ..rows,
    table.hline(stroke: 0.8pt + black),
  )
}

#let preprint(
  title: "",
  authors: (),
  date: "",
  abstract: [],
  doi: none,
  repo-url: none,
  license: "CC BY 4.0",
  body,
) = {
  set document(title: title, author: authors.map(a => a.name))

  set page(
    paper: "us-letter",
    margin: (x: 1.25in, top: 1.05in, bottom: 1.05in),
    header: none,
    footer: context {
      set text(size: 9pt, fill: black)
      if counter(page).get().first() == 1 [
        #v(8pt)
        #line(length: 2in, stroke: 0.4pt + black)
        #v(3pt)
        #text(size: 8.5pt)[
          Preprint (#date).
          #if doi != none [ DOI: #link("https://doi.org/" + doi)[#doi]. ]
          #if repo-url != none [ Source: #link(repo-url)[#repo-url]. ]
          #license.
        ]
        #v(6pt)
      ]
      align(center)[#counter(page).display("1")]
    },
  )

  set text(
    font: ("Nimbus Roman", "Liberation Serif"),
    size: 10pt,
    fill: black,
    lang: "en",
  )

  set par(
    justify: true,
    leading: 0.65em,
    spacing: 1.25em,
    first-line-indent: 0pt,
  )

  show link: set text(fill: black)

  show raw.where(block: false): set text(
    font: ("Liberation Mono", "DejaVu Sans Mono"),
    size: 8pt,
  )

  set heading(numbering: "1.1")
  show heading: set text(hyphenate: false)
  show heading.where(level: 1): it => {
    v(20pt, weak: true)
    set text(size: 12pt, weight: "bold", fill: black)
    block(sticky: true, it)
    v(9pt, weak: true)
  }
  show heading.where(level: 2): it => {
    v(15pt, weak: true)
    set text(size: 10.5pt, weight: "bold", fill: black)
    block(sticky: true, it)
    v(7pt, weak: true)
  }
  show heading.where(level: 3): it => {
    v(11pt, weak: true)
    set text(size: 10pt, weight: "bold", fill: black)
    block(sticky: true, it)
    v(5pt, weak: true)
  }

  // Figures & tables
  show figure: set block(above: 16pt, below: 16pt)
  set figure(gap: 8pt)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: image): set figure.caption(position: bottom)
  show figure.caption: it => {
    set text(size: 9pt)
    set par(justify: true, leading: 0.55em)
    box(width: 100%, align(left)[
      *#it.supplement #context it.counter.display(it.numbering):* #it.body
    ])
  }

  set table(stroke: none, inset: (x: 6pt, y: 4.5pt))
  show table: set par(justify: false, leading: 0.5em)
  show table: set text(hyphenate: false)

  show bibliography: it => {
    set text(size: 8.5pt)
    set par(spacing: 0.55em, leading: 0.48em)
    v(14pt, weak: true)
    it
  }

  // Clean GPT-1 style title block (no heavy 4pt bar, zero hyphenation)
  v(0.1in)
  align(center)[
    #set text(size: 16pt, weight: "bold", fill: black, hyphenate: false)
    #set par(leading: 0.65em, justify: false)
    #title
  ]
  v(0.22in)

  align(center)[
    #set par(leading: 0.65em)
    #for a in authors [
      #text(size: 10.5pt, weight: "bold")[#a.name] \
      #if "affiliation" in a and a.affiliation != none [
        #text(size: 10pt)[#a.affiliation] \
      ]
      #if "orcid" in a and a.orcid != none [
        #text(size: 9pt)[ORCID: #link("https://orcid.org/" + a.orcid)[#a.orcid]] \
      ]
      #if "url" in a and a.url != none [
        #text(size: 9pt, font: ("Liberation Mono", "DejaVu Sans Mono"))[#link(a.url)[#a.url]]
      ]
    ]
  ]

  v(0.25in)
  align(center, text(size: 11pt, weight: "bold")[Abstract])
  v(0.1in)
  pad(x: 0.45in)[
    #set text(size: 9.5pt)
    #set par(justify: true, leading: 0.62em)
    #abstract
  ]
  v(0.22in)

  body
}
