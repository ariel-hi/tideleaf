#import "lib.typ": scene

// Compile with Typst 0.15.0 or newer. Both breaks use the same setting.
#set document(title: "The Bell at Low Water", author: "Edamame Makers")
#set page(
  width: 260pt, height: 369pt,
  margin: (top: 40pt, bottom: 36pt, x: 31pt),
  header: context {
    set text(size: 7.2pt, tracking: 1.15pt)
    if here().page() > 1 { align(center)[THE BELL AT LOW WATER] }
  },
  footer: context align(center, text(size: 9pt, counter(page).display("1"))),
)
#set text(font: "Libertinus Serif", size: 11.5pt, lang: "en")
#set par(justify: true, first-line-indent: 1em, spacing: 6.3pt, leading: 6.3pt)

#align(center)[
  #text(size: 8pt, tracking: 1.25pt)[A HARBOR STORY] \
  #v(8pt)
  #text(size: 18pt, style: "italic")[The Bell at Low Water]
]
#v(12pt)

#set par(first-line-indent: 0pt)
Every night at nine, June rang the ferry bell for the last crossing. For forty years her father had stood on the opposite bank and answered with a flash of his torch.

#set par(first-line-indent: 1em)
On the first evening after his funeral, she rang it twice and waited.

#scene()

The harbor froze that winter. By February, people were walking to the island with their groceries on little wooden sleds.

The children cut a path right past the ticket office. Sometimes they stopped at her window to buy tickets, just to watch her work the punch.

June put the bell in a cupboard. At nine she took the long way home.

#scene()

On the morning the ice broke up, a parcel arrived at the ticket office. The wrapping paper was a chart of the bay. Inside lay a brass button, two short lengths of copper wire and a note in a hand she knew.

_If you ever have to change the switch, the little spring goes in first._

The postmark was six months old.

June packed the bell and took the first boat across. In the window of her father's kitchen, the torch was still propped on a stack of books, aimed at the landing.

She fitted the spring, pressed the button and watched a circle of light appear on the wet boards where she usually stood.

At nine she rang the bell from his kitchen window. Across the water a boy in a yellow coat held up his ticket, the harbor lights shining through a row of tiny holes.
