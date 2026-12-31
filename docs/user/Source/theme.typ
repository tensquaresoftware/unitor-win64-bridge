// Unitor Win64 Bridge user manuals — shared Typst theme
// Adapted from the Luthier / Matrix-Control model.
//
// Spacing model (heading-owned detach; body rhythm via weak collapse):
// - Body blocks (list / enum / figure / code / callout): above = below =
//   space-body (weak). Needed because Typst `par.spacing` does NOT insert
//   space between a paragraph and a following block — above:0 made
//   para→list / para→table look glued.
// - Adjacent weak gaps collapse to max(...), so body→body stays space-body
//   and body→H2 stays space-before-hN (not a sum).
// - Headings: configured bottom; top = 0 after another heading, or at
//   page start (weak); otherwise top = space-before-hN.
// - H1 stays in the flow (these manuals are short; a page break per H1 left empty pages).

#let brand-blue = rgb("#163a5f")
#let brand-blue-mid = rgb("#2a5f8f")
#let brand-blue-soft = rgb("#4a84b0")
#let brand-blue-bullet = rgb("#6a9ec4")
#let brand-blue-pale = rgb("#f4f8fc")
#let brand-blue-row = rgb("#f3f7fb")
#let ink = rgb("#1a1f24")
#let muted = rgb("#6a7682")
#let rule = rgb("#c5d0da")
#let callout-bar = rgb("#2f6fad")
#let link-blue = rgb("#1a5f9e")

// Prefer compile scripts --input (CMake VERSION + today + edition manual version).
#let product-version = sys.inputs.at("product-version", default: "0.1.0")
#let revision-date = sys.inputs.at("revision-date", default: "31/12/2026")
#let manual-version = sys.inputs.at("manual-version", default: "1.3")

#let space-body = 1.8em
#let space-after-h1 = 2em
#let space-after-h2 = 1.5em
#let space-after-h3 = 1.5em
#let space-before-h2 = 2.4em
#let space-before-h3 = 2.4em
#let space-figure-gap = 1.15em

#let after-heading = state("after-heading", false)
#let mark-body() = after-heading.update(false)
#let mark-heading() = after-heading.update(true)

// Unitor manuals are short: keep H1s in the flow instead of starting a new page.
#let h1-pagebreak = state("h1-pagebreak", false)
#let h1-keep-with-previous() = h1-pagebreak.update(false)

/// Body flow wrapper: weak above/below = space-body (collapses with neighbors).
#let body-block(it) = {
  mark-body()
  block(width: 100%, above: space-body, below: space-body, it)
}

/// Document-wide show rule.
/// `lang` is `"fr"` (default) or `"en"`. French thin spaces apply only for `"fr"`.
/// `edition` is `"win11"` (default) or `"win10"`.
#let apply-theme(lang: "fr", edition: "win11", body) = {
  let is-fr = lang == "fr"
  let is-win11 = edition == "win11"
  let edition-label-fr = if is-win11 { "Windows 11" } else { "Windows 10" }
  let edition-label-en = if is-win11 { "Windows 11" } else { "Windows 10" }
  let doc-title = if is-fr {
    "Unitor Win64 Bridge — Guide utilisateur " + edition-label-fr
  } else {
    "Unitor Win64 Bridge — " + edition-label-en + " User Guide"
  }
  let header-manual = if is-fr {
    [Guide utilisateur #edition-label-fr]
  } else {
    [#edition-label-en User Guide]
  }
  let footer-manual = if is-fr {
    [Version du manuel : #manual-version]
  } else {
    [Manual version: #manual-version]
  }
  let footer-product = if is-fr {
    [Version du logiciel : #product-version]
  } else {
    [Software version: #product-version]
  }
  let footer-rev = if is-fr {
    [Révision : #revision-date]
  } else {
    [Revision: #revision-date]
  }

  set document(
    title: doc-title,
    author: "Guillaume DUPONT / Ten Square Software",
  )

  set page(
    paper: "a4",
    margin: (left: 2cm, right: 2cm, top: 2.3cm, bottom: 2.3cm),
    numbering: "1",
    header: context {
      let p = counter(page).get().first()
      if p > 1 {
        set text(font: "Lato", size: 8.5pt, fill: muted)
        set par(spacing: 0pt)
        set block(spacing: 0pt)
        stack(
          spacing: 6pt,
          grid(
            columns: (1fr, 1fr),
            align(left)[Unitor Win64 Bridge],
            align(right, header-manual),
          ),
          line(length: 100%, stroke: 0.4pt + rule),
        )
      }
    },
    footer: context {
      let p = counter(page).get().first()
      set text(font: "Lato", size: 8pt, fill: muted)
      if p == 1 {
        grid(
          columns: (1fr, 1fr, 1fr),
          align(left, footer-manual),
          align(center, footer-product),
          align(right, footer-rev),
        )
      } else {
        grid(
          columns: (1fr, 1fr),
          align(left)[Ten Square Software],
          align(right, counter(page).display()),
        )
      }
    },
  )

  set text(font: "Lato", size: 10pt, lang: lang, fill: ink)
  if is-fr {
    show regex(" ([;!?:»])"): it => sym.space.narrow + it.text.slice(1)
    show regex("« "): [«#sym.space.narrow]
    show regex("(\d) %"): it => it.text.first() + sym.space.narrow + "%"
  }
  set par(justify: true, leading: 0.78em, spacing: space-body)
  set heading(numbering: none)

  set list(
    marker: move(
      dy: -1pt,
      box(
        width: 0.42em,
        height: 0.42em,
        fill: brand-blue-bullet,
        radius: 0.5pt,
      ),
    ),
    indent: 0pt,
    body-indent: 0.55em,
    tight: false,
  )
  set enum(
    indent: 0pt,
    body-indent: 0.55em,
    tight: false,
  )

  show par: it => {
    mark-body()
    it
  }

  show heading.where(level: 1): it => context {
    if h1-pagebreak.get() {
      pagebreak(weak: true)
    }
    let below-len = space-after-h1
    let above-len = if h1-pagebreak.get() { 0pt } else { space-before-h2 }
    block(
      width: 100%,
      above: above-len,
      below: below-len,
      {
        set text(
          font: "PT Sans",
          stretch: 75%,
          size: 24pt,
          weight: "bold",
          fill: brand-blue,
        )
        it
      },
    )
    mark-heading()
  }

  show heading.where(level: 2): it => context {
    let chained = after-heading.get()
    let above-len = if chained { 0pt } else { space-before-h2 }
    let below-len = space-after-h2
    block(
      width: 100%,
      above: above-len,
      below: below-len,
      {
        set text(
          font: "PT Sans",
          stretch: 75%,
          size: 18pt,
          weight: "bold",
          fill: brand-blue-mid,
        )
        it
      },
    )
    mark-heading()
  }

  show heading.where(level: 3): it => context {
    let chained = after-heading.get()
    let above-len = if chained { 0pt } else { space-before-h3 }
    let below-len = space-after-h3
    block(
      width: 100%,
      above: above-len,
      below: below-len,
      {
        set text(
          font: "PT Sans",
          stretch: 75%,
          size: 14pt,
          weight: "bold",
          fill: brand-blue-soft,
        )
        it
      },
    )
    mark-heading()
  }

  show raw.where(block: false): it => {
    set text(font: "Source Code Pro", size: 1em, weight: "semibold", fill: ink)
    box(
      fill: rgb("#e4e8ec"),
      inset: (x: 3.2pt, y: 0pt),
      outset: (y: 2.2pt),
      radius: 2pt,
      it,
    )
  }

  show raw.where(block: true): it => {
    set text(font: "Source Code Pro", size: 8.1pt, weight: 400)
    body-block(
      block(
        width: 100%,
        fill: brand-blue-pale,
        inset: (x: 11pt, y: 10pt),
        radius: 5pt,
        stroke: 0.55pt + rgb("#d5e3f0"),
        above: 0pt,
        below: 0pt,
        it,
      ),
    )
  }

  show link: set text(fill: link-blue)

  set figure(gap: space-figure-gap)

  show figure.where(kind: table): set block(breakable: true)

  show figure: it => {
    set align(center)
    body-block(it)
  }

  show figure.caption: it => {
    set text(font: "Lato", size: 9pt, fill: muted, style: "italic")
    it
  }

  show table: set text(size: 9pt, hyphenate: false)
  show table: set par(justify: false)
  set table(
    stroke: 0.4pt + rgb("#d0dbe6"),
    inset: (x: 8pt, y: 7pt),
    align: left + horizon,
    fill: (_, y) => {
      if y == 0 { brand-blue-mid }
      else if calc.rem(y, 2) == 0 { brand-blue-row }
      else { white }
    },
  )
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")

  show outline.entry.where(level: 1): it => {
    v(1.05em, weak: true)
    set text(font: "Lato", size: 10pt, weight: "bold", fill: brand-blue)
    it
  }
  show outline.entry.where(level: 2): it => {
    v(0.48em, weak: true)
    set text(font: "Lato", size: 9.5pt, weight: "regular", fill: ink)
    it
  }
  show outline.entry.where(level: 3): it => {
    v(0.40em, weak: true)
    set text(font: "Lato", size: 9pt, weight: "regular", fill: ink)
    it
  }

  show list: it => body-block(it)
  show enum: it => body-block(it)

  body
}

/// Highlighted note / callout.
#let callout(body) = body-block(
  block(
    width: 100%,
    fill: brand-blue-pale,
    inset: (x: 12pt, y: 10pt),
    radius: 2pt,
    stroke: (left: 3.5pt + callout-bar),
    above: 0pt,
    below: 0pt,
    {
      set text(font: "Lato", size: 10pt, fill: ink)
      set par(justify: true)
      body
    },
  ),
)

/// Cover page: title slightly above vertical center.
#let cover(
  product: "UNITOR WIN64 BRIDGE",
  subtitle: "Guide utilisateur",
) = {
  v(1fr)
  align(center)[
    #set par(justify: false)
    #text(
      font: "Orbitron",
      size: 26pt,
      weight: "bold",
      fill: black,
      tracking: 0.02em,
    )[#product]
    #v(1.25em)
    #text(
      font: "PT Sans",
      stretch: 75%,
      size: 18pt,
      fill: brand-blue-mid,
    )[#subtitle]
  ]
  v(1.2fr)
}

/// Screenshot helper (paths from docs/user/).
#let shot(path, caption, width: 100%) = figure(
  image("/Screenshots/" + path, width: width),
  caption: caption,
)

/// Visible reminder for a screenshot that is not captured yet.
#let shot-todo(caption) = body-block(
  block(
    width: 100%,
    fill: rgb("#f7f4ee"),
    inset: (x: 12pt, y: 10pt),
    radius: 2pt,
    stroke: (paint: rgb("#b0894f"), thickness: 0.8pt, dash: "dashed"),
    above: 0pt,
    below: 0pt,
    {
      set text(font: "Lato", size: 10pt, fill: ink)
      set par(justify: false)
      caption
    },
  ),
)

/// Contents / Sommaire title + outline (levels 1–3).
#let sommaire(title: "Sommaire") = {
  text(
    font: "PT Sans",
    stretch: 75%,
    size: 24pt,
    weight: "bold",
    fill: brand-blue,
  )[#title]
  v(space-after-h1)
  outline(
    title: none,
    depth: 3,
    indent: n => (n - 1) * 1.1em,
  )
}
