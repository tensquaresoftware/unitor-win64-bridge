// Unitor Win64 Bridge — Windows 11 User Guide (Typst)
// Compile: ../compile-win11-wms-en.sh

#import "theme.typ": apply-theme, callout, cover, sommaire

#show: apply-theme.with(lang: "en", edition: "win11")

#cover(
  product: "UNITOR WIN64 BRIDGE",
  subtitle: "Windows 11 User Guide — Windows MIDI Services",
)

#pagebreak()

#callout[
  #strong[Glossary.] Technical terms and acronyms used in this guide
  are explained at the end of the document, in the #link(<glossary>)[glossary].
  You can return to it at any time.
]

#v(1.1em)
#sommaire(title: "Contents")

#pagebreak()

#include "win11-en.typ"
