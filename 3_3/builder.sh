#!/bin/sh
set -eu

if [ "$#" -ne 2 ]; then
    printf 'Usage: %s <github-owner/repo> <docker-hub-owner/repo>\n' "$0" >&2
    exit 2
fi

workdir=$(mktemp -d)
trap 'rm -rf -- "$workdir"' EXIT
git clone "https://github.com/$1" "$workdir/source"
docker build -t "$2" "$workdir/source"
docker push "$2"
