# Tideleaf

Tideleaf keeps a scene break with the paragraph it introduces. Halfway down a page you get a little space. When a new scene starts at the top of the next page or column, an ornament marks the transition that the reader would otherwise miss.

![Two excerpts with a gap between paragraphs on the left and a rising sun above the opening paragraph on the right. The three ornaments are Tide, Seed and Beacon.](preview.png)

## Try it

[Download the working example](https://github.com/ariel-hi/tideleaf/releases/download/v0.1.0/tideleaf-0.1.0.zip) or [read the two-page PDF](https://github.com/ariel-hi/tideleaf/releases/download/v0.1.0/the-bell-at-low-water.pdf). Unzip the files together. Run `typst compile story.typ` with Typst 0.15.0 or later. No downloads are needed during compilation.

For your own project, keep `lib.typ` and the `marks` folder beside your document.

```typ
#import "lib.typ": scene

#set par(first-line-indent: 1em)
She rang the bell twice and waited.

#scene()

The harbor froze that winter.

By February, people were walking to the island.
```

The mark and the gap reserve the same space. Try changing the page height or adding a few lines above the break. The opening paragraph stays flush left with ordinary first-line indentation. The next consecutive paragraph indents as usual.

## Keep an ornament at every break

```typ
#import "lib.typ": scene

No one came to the landing.

#scene(mark: "seed", mode: "always")

The first green shoot appeared in April.
```

## Style existing dividers

```typ
#import "lib.typ": scene

#show divider: it => scene(mark: "beacon", width: 4em, gap: 0.5em)

A second light appeared in the east.

#divider()

It was my turn to answer.
```

## Settings

All arguments to `scene` are named.

| Argument | Default | Use |
| --- | --- | --- |
| `mark` | `"tide"` | Choose `"tide"`, `"seed"`, `"beacon"` or pass the raw bytes of an SVG. |
| `mode` | `"edge"` | Show the mark at a page or column start. Use `"always"` to show it everywhere. |
| `width` | `5.6em` | Width of the image box, as a positive length or percentage. |
| `height` | `1em` | Height reserved even in the middle of the page. The drawing keeps its proportions. |
| `gap` | `0.35em` | Nonnegative space above and below the box. Normal block spacing rules apply. |
| `alt` | `"Scene break"` | Short description for tagged PDF. Set this in the language of your story. |

## Try an SVG at a page turn

This example uses the same flower twice. The first break leaves a gap. The second puts a flower above the first line on page two.

1. In [CopySprig’s scene break picker](https://copysprig.com/dividers/#scene-breaks), choose **Briar** and **Save SVG**.
2. Put `briar.svg` and the following file, `garden.typ`, beside `lib.typ` in the unzipped example folder.
3. Run `typst compile garden.typ` and open `garden.pdf`.

```typ
#import "lib.typ": scene
#let flower = scene.with(mark: read("briar.svg", encoding: none))

The gate had rusted shut.

#flower()

In April a green shoot slipped through the keyhole.

#pagebreak()
#flower()

By June the whole village smelled of roses.
```

I put the page break before the second `#flower()` so you can see both cases in a short proof. In a manuscript, let the paragraphs flow naturally. To show both flowers, add `mode: "always"` inside `scene.with(...)`.

You can swap in `north-star.svg`, `moonrise.svg` or `deco.svg` by saving that design and changing the filename in `read`. The optional CopySprig downloads have their own usage terms. The three drawings bundled here are original to Tideleaf.

## Layout and access

Use one break between two normal paragraphs. A nonbreaking block stays with the following paragraph. An invisible position marker at the top of the text area tells Tideleaf when to draw the ornament. Both the illustration and the mid-page gap carry the PDF description. Typst’s experimental HTML export uses a native horizontal rule.

Hard page breaks immediately after a scene break, oversized content, floats and nested containers can interrupt this layout. Check a proof in the intended page size. A custom paragraph rule that indents every paragraph with `all: true` still applies.

I’m Ariel from CopySprig. I built Tideleaf with AI assistance. Released under the [MIT license](LICENSE).
