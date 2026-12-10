# 05 — The legal notice is linked from the navigation, not the footer

**Status:** open
**Type:** feature
**Priority:** medium
**Area:** Website
**Summary:** The link to the legal notice stands in the navigation of every page, among the pages of the manifesto, instead of in the footer, where a legal notice is commonly looked for.

## Problem

Every page links to the legal notice, `public/impressum.html`, as "Legal Notice" at the end of its
navigation, alongside "Why Now", "FAQ" and, outside the main page, the manifesto, the principles
and the signing. The footer of every page holds only the sentence "This declaration may be freely
reproduced, provided it is reproduced in full and with attribution."

## Why it matters

The navigation leads to the content of the manifesto; the legal notice is not part of it, and in
the navigation it takes the same place as the pages a reader is meant to go on to. A legal notice
is commonly looked for in the footer of a page.

## Considerations

- The link is to stand in the footer directly after its present sentence, in the same type as that
  sentence, its size and font, set apart from it only by its color, as a link.
- The link is taken out of the navigation of every page, `impressum.html` included, and added to
  the footer of every page; `AGENTS.md` ("Completeness is essential") asks a change to either to be
  made in every page, in the same commit.
- The same rule asks for a page added to `public/` to be added to the navigation of every page.
  With the legal notice reached from the footer alone, that rule no longer holds for it, unless the
  rule is changed by this issue, for instance to let a page be reached from the footer instead.
- On `impressum.html` its navigation marks the link to itself with `aria-current="page"`; the link
  in its footer can do the same.
- The color of the link: that of the links of the navigation, `--accent`, keeps the website
  consistent. Whether it is underlined, or only when pointed at, is to be decided.
- [03](03-the-website-names-nobody-responsible-for-it.md) placed the link in the navigation and
  left the footer as it was; this issue reverses that decision.

## Done when

- The footer of every page ends with a link "Legal Notice" to `impressum.html`, directly after its
  present sentence, in the same type, recognizable as a link by its color alone.
- No navigation links to the legal notice any more.
- The rules of `AGENTS.md` are consistent with where the legal notice is linked, or are changed by
  this issue.

## History

**2026-12-10** Opened, on request: the "Legal Notice" link is to move from the navigation into the
footer, directly after its present text, in the same type as that text and marked as a link only
by its color.
