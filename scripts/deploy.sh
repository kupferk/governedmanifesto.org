#!/bin/sh
# Deploys the platform to one of its environments: builds what runs there from the commit checked
# out, uploads it, and brings the schema of the database there up to date.
#
#   scripts/deploy.sh <environment>
#
# The environment is the file `deploy/<environment>.conf`, such as `deploy/staging.conf`, which
# sets three variables of the shell: `host`, the login of ssh on the server, `root@<server>`, since
# Froxlor gives its customers no login of ssh; `directory`, the absolute path of the platform
# there, which the remote shell expands, so that it holds no space; and `owner`, the customer who
# owns the domain, as `<customer>:<group>`, the user PHP-FPM runs the website as.
#
# The build is made in a temporary directory from `git archive HEAD`, so that what is committed
# alone goes, with the dependencies of composer.json and none of development. rsync uploads the
# parts that run - bin/, config/, migrations/, public/, src/, templates/, vendor/ and the files of
# Composer - into the directory, gives each the owner, not the user of the build, and every
# directory the mode 755 and every file 644, whatever the umask of the build, so that the web
# server can read what it serves; and it deletes in those directories what the build no longer
# has, but config/config.php, which only the server has. Then bin/migrate.php runs there over ssh,
# as the owner, by `runuser`, so that nothing it makes belongs to root. The deployment refuses a
# working tree with changes not committed or files not added, which the build would leave out
# unnoticed.
set -eu

conf=.env.${1-}
cd "$(git rev-parse --show-toplevel)"
if [ $# -ne 1 ] || [ ! -f "$conf" ]; then
    echo "usage: scripts/deploy.sh <environment>, one of:" >&2
    for file in .env.*; do
        [ -f "$file" ] && basename "$file" .conf >&2
    done
    exit 2
fi

host=
directory=
owner=
# shellcheck disable=SC1090 # the file of the environment is named by the argument
. "./$conf"

# Fails, naming the setting `$1` of the environment, if its value `$2` is empty.
required() {
    if [ -z "$2" ]; then
        echo "deploy: $conf: $1 is not set" >&2
        exit 1
    fi
}

required host "$host"
required directory "$directory"
required owner "$owner"
case $directory in
    /*) ;;
    *)
        echo "deploy: $conf: directory is not an absolute path" >&2
        exit 1
        ;;
esac
case $owner in
    ?*:?*) ;;
    *)
        echo "deploy: $conf: owner is not <customer>:<group>" >&2
        exit 1
        ;;
esac

if [ -n "$(git status --porcelain)" ]; then
    echo "deploy: the working tree has changes not committed or files not added" >&2
    exit 1
fi

build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT
git archive HEAD | tar -x -C "$build"

cd "$build"
rsync -aR --chown="$owner" --chmod=D755,F644 --delete public "$host:$directory/"
