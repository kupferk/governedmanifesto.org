# Issues — Index

Every issue, one line each, under its area and by number. Generated from the field lines of the
issue files by `issues/generate.sh` - never edit it by hand: change the issue file, and the
pre-commit hook (`.githooks/pre-commit`) or a run of the script brings this file up to date. How
issues are kept is described in [README.md](README.md); those open or in progress are listed in
[OPEN.md](OPEN.md).

## Website

| No. | Status | Issue |
|---|---|---|
| [03](03-the-website-names-nobody-responsible-for-it.md) | done | No page of the website says who provides it, how to reach them or who is responsible for its content, as a legal notice (Impressum) would. |
| [04](04-the-main-page-hides-its-next-steps-in-small-print.md) | done | The text of every page is set small, and the main page offers the Twelve Principles and the signing of the manifesto only as small links in the navigation at its bottom, alongside everything else. |
| [05](05-the-legal-notice-is-linked-from-the-navigation-not-the-footer.md) | done | The link to the legal notice stands in the navigation of every page, among the pages of the manifesto, instead of in the footer, where a legal notice is commonly looked for. |

## Signatures

| No. | Status | Issue |
|---|---|---|
| [01](01-a-signature-is-confirmed-but-sent-nowhere.md) | rejected | The form on sign.html sends a signature nowhere, yet tells the person signing that it has been received and gives them a reference number, and no signature is ever stored, verified or published. |

## Operations

| No. | Status | Issue |
|---|---|---|
| [02](02-the-header-of-deploy-sh-describes-another-project.md) | done | The comment at the top of scripts/deploy.sh describes the deployment of a PHP platform with a database, from configuration files in deploy/, while the script uploads public/ alone, with the settings of `.env.<environment>`. |
