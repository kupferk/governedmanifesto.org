# 02 — The header of deploy.sh describes another project

**Status:** done
**Type:** bug
**Priority:** medium
**Area:** Operations
**Summary:** The comment at the top of scripts/deploy.sh describes the deployment of a PHP platform with a database, from configuration files in deploy/, while the script uploads public/ alone, with the settings of `.env.<environment>`.

## Problem

`scripts/deploy.sh` was taken over from another project, and its code was changed for this
website, but its comment at the top was not. It says that the environment is a file
`deploy/<environment>.conf`, that the build takes the dependencies of composer.json, that rsync
uploads bin/, config/, migrations/, src/, templates/ and vendor/ besides public/, keeps
config/config.php, and that bin/migrate.php brings the schema of a database up to date. None of
this is done: the script reads `.env.<environment>` and uploads public/ alone.

## Why it matters

Whoever deploys the website, or changes the script, reads the comment first, and is told of files
and steps that do not exist here. What is documented has to be what happens.

## Done when

- The comment describes what the script does: the file of the environment it reads, the settings
  in it, what is uploaded, how, and what the script refuses.

## History

**2026-12-10** Opened, from a comparison of the comment with the code of `scripts/deploy.sh`.

**2026-12-10** The comment now describes what the script does. Found on the way and not changed
here, since the code is not part of this issue: the usage lists the files of the environments by
`basename "$file" .conf`, which prints `.env.prod` rather than `prod`, and lists `.env.example` as
an environment as well; and the message for an `owner` of the wrong form still asks for
`<customer>:<group>`, where the comment now says `<user>:<group>`.
