#!/bin/sh
set -eu

if [ "$#" -ne 2 ]; then
    printf 'Usage: %s <github-owner/repo> <docker-hub-owner/repo>\n' "$0" >&2
    exit 2
fi

workdir=$(mktemp -d)
trap 'rm -rf -- "$workdir"' EXIT
export DOCKER_CONFIG="$workdir/docker-config"
mkdir "$DOCKER_CONFIG"
git clone "https://github.com/$1" "$workdir/source"
docker build -t "$2" "$workdir/source"
printf '%s\n' "${DOCKER_PWD:?Set a Docker Hub access token}" |
    docker login --username "${DOCKER_USER:?Set a Docker Hub username}" --password-stdin
docker push "$2"
