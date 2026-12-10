# 03 — The website names nobody responsible for it

**Status:** done
**Type:** feature
**Priority:** high
**Area:** Website
**Summary:** No page of the website says who provides it, how to reach them or who is responsible for its content, as a legal notice (Impressum) would.

## Problem

The website consists of the manifesto, its principles, "Why Now", the FAQ and the page for signing,
and none of them names who provides the website. There is no name, no postal address, no way of
contacting anyone and nobody responsible for the content. The footer says only that the declaration
may be reproduced with attribution, without saying to whom it is to be attributed.

## Why it matters

A website offered in Germany that is not used for exclusively personal or family purposes has to
name its provider: at least the name and the address under § 18 (1) of the
Medienstaatsvertrag (MStV), and, where the website is offered commercially, the further details of
§ 5 of the Digitale-Dienste-Gesetz (DDG), such as a means of quick electronic contact. Where its
content is journalistic and editorial, § 18 (2) MStV asks in addition for a person responsible for
it. A missing legal notice can be cautioned against, and whoever reads the manifesto cannot tell
who stands behind it. Which of these duties apply depends on who the provider is, and is to be
confirmed by them; this issue records the reading of the time, not legal advice.

## Considerations

- The details are those of the actual provider, given by them. They are not invented, not taken
  from elsewhere, and no placeholder is committed in their place: a legal notice that is not true is
  worse than none.
- The page is to be easy to recognize and reachable at once from every page. The rules of the
  repository (`AGENTS.md`, "Completeness is essential") ask for a page added to `public/` to be
  added to the navigation of every page; legal notices are commonly linked from the footer as well,
  which would then change in every page in the same commit.
- The website is written in English. The page can be in English, titled so that it is recognized
  as the Impressum, in German, or in both.
- The tone of the website is ironic; the legal notice is not. What it states has to be literally
  true.
- The website needs a privacy policy only where it processes personal data; that is a question of
  its own, not part of this issue (see [01](01-a-signature-is-confirmed-but-sent-nowhere.md)).

## Done when

- A page `public/impressum.html` names the provider with the details that apply to them, given by
  the provider.
- It is linked from the navigation of every page.
- It has the same navigation and the same footer as every other page.

## History

**2026-12-10** Opened, on request, from a look at every page of `public/`: none names a provider.
The legal basis was checked against current secondary sources (§ 5 DDG, which replaced § 5 TMG,
and § 18 MStV); the provider is to confirm which duties apply.

**2026-12-10** Done. The provider is a private person, Dr. Kaya Kupferschmidt, who gave their name,
address and email address for the page and decided that the page is in English and names them as
responsible for the content under § 18 (2) MStV as well. `public/impressum.html`, titled "Legal
Notice (Impressum)", names the provider under § 5 DDG and § 18 (1) MStV, the email address
info@governedmanifesto.org for contact, and the person responsible for the content. It is linked
as "Legal Notice" at the end of the navigation of every page; the footer is left as it is, since
the navigation already reaches the page from every page. Not changed here, being outside this
issue: the navigation of `index.html` has no link to the manifesto itself, unlike the other pages,
and `principles.html` indents its body differently from the others.

**2026-12-10** The street of the address is written with a hyphen throughout, as
Freiherr-vom-Stein-Straße, as the provider decided.
