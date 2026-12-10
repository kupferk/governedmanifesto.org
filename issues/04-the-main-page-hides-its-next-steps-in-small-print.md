# 04 — The main page hides its next steps in small print

**Status:** done
**Type:** feature
**Priority:** medium
**Area:** Website
**Summary:** The text of every page is set small, and the main page offers the Twelve Principles and the signing of the manifesto only as small links in the navigation at its bottom, alongside everything else.

## Problem

The style sheet `public/style.css` sets the text at the size of the browser's default, 16 pixels in
most browsers, the navigation at the same size and the footer smaller still; on a large screen the
pages read small. On the main page, `index.html`, the two steps a reader of the manifesto takes
next, reading the Twelve Principles and signing the manifesto, are links of the navigation at the
bottom of the page, of the same size as "Why Now", "FAQ" and "Legal Notice", and nothing sets them
apart.

## Why it matters

The main page is where most readers arrive, and what it leads them to is the principles and the
signature. Shown as one link among five, in small print at the bottom, they are easily passed over,
and text that is hard to read is read less.

## Considerations

- Larger text: raising the size of the root, so that every size given in `rem` grows with it, keeps
  the proportions of the headings, the values and the footer, and changes one rule rather than many.
  Raising single sizes instead lets the main page and the text pages be tuned apart. The narrow
  layout below 600 pixels has sizes of its own, which have to stay readable on a phone.
- On the main page, "Twelve Principles" stands centered in larger type below the manifesto, and
  "Sign the Manifesto" below it, as the two steps that follow it, instead of in the navigation.
- `AGENTS.md` ("Completeness is essential") asks every page to repeat the same navigation. Taking
  the two links out of the navigation of the main page alone would break that rule, unless the rule
  is changed; leaving them in the navigation as well keeps it, but shows both links twice on the
  main page.

## Done when

- The text of every page is larger, on a large screen and on a phone.
- On the main page, "Twelve Principles" stands centered in larger type below the manifesto, and
  "Sign the Manifesto" below it, neither of them in the navigation at the bottom alone.
- The navigation and the footer of every page are consistent with the rules of the repository, or
  the rules are changed by this issue.

## History

**2026-12-10** Opened, on request: larger text, and on the main page "Twelve Principles" in larger
type and centered, with "Sign the Manifesto" below it, rather than at the bottom of the page.

**2026-12-10** Done, as decided by Kaya Kupferschmidt: the root size is raised to 112.5 % of the
browser's default, 18 pixels for most readers, so that every size in `rem` grows with it, the
narrow layout included. On the main page, "Twelve Principles" stands centered below the tagline in
1.6 rem, and "Sign the Manifesto" below it in 1.3 rem (1.35 rem and 1.15 rem below 600 pixels),
both in the color of the links. Both are taken out of the navigation of the main page, which keeps
"Why Now", "FAQ" and "Legal Notice"; leaving them in the navigation as well was considered and
rejected. The rule of `AGENTS.md` that every page repeats the same navigation now names the main
page as its one exception, which also covers the missing link of the main page to itself, noted in
[03](03-the-website-names-nobody-responsible-for-it.md). The pages were not looked at in a browser
here, since none is installed where the work was done.

**2026-12-10** On request, "Sign the Manifesto" on the main page is framed by a black line of one
pixel, in the color of the text, with room around its words, so that it reads more as a button;
its words are in the color of the text as well. Pointed at, it turns to light words on black. Not
looked at in a browser here, as before.
