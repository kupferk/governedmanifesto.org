# Open Issues

The issues that are `open` or `in progress`: the bugs first, then by area, those of priority
`low` last; within a section by priority, then by number. Generated from the field lines of the
issue files by `issues/generate.sh`, like [INDEX.md](INDEX.md) - never edit it by hand.

## Bugs

| No. | Status | Priority | Type | Issue |
|---|---|---|---|---|
| [02](02-the-header-of-deploy-sh-describes-another-project.md) | open | medium | bug | The comment at the top of scripts/deploy.sh describes the deployment of a PHP platform with a database, from configuration files in deploy/, while the script uploads public/ alone, with the settings of `.env.<environment>`. |

## Signatures

| No. | Status | Priority | Type | Issue |
|---|---|---|---|---|
| [01](01-a-signature-is-confirmed-but-sent-nowhere.md) | open | high | feature | The form on sign.html sends a signature nowhere, yet tells the person signing that it has been received and gives them a reference number, and no signature is ever stored, verified or published. |
