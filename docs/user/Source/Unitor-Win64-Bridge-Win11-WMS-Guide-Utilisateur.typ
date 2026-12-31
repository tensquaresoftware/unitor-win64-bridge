// Unitor Win64 Bridge — Guide utilisateur Windows 11 (Typst)
// Compile: ../compile-win11-wms-fr.sh

#import "theme.typ": apply-theme, callout, cover, sommaire

#show: apply-theme.with(lang: "fr", edition: "win11")

#cover(
  product: "UNITOR WIN64 BRIDGE",
  subtitle: "Guide utilisateur Windows 11 — Windows MIDI Services",
)

#pagebreak()

#callout[
  #strong[Lexique.] Les termes techniques et acronymes utilisés dans ce guide
  sont expliqués en fin de document, dans le #link(<lexique>)[lexique].
  Vous pouvez y revenir à tout moment.
]

#v(1.1em)
#sommaire()

#pagebreak()

#include "win11-fr.typ"
