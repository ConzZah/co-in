#!/usr/bin/env sh

### /// co-in // ConzZah // 2026-04-17 07:46 ///

cd "${HOME}" || exit 1

## quick depcheck
deps="curl sed"
for dep in $deps; do
! command -v "$dep" >/dev/null && \
printf '%s' "--> ERROR: $dep MISSING" && exit 1
done

## identify system
sys="$(uname -s)"
case $sys in
Darwin) sys="darwin";;
Linux) sys="linux";;
*) printf '%s' "--> ERROR: $sys IS CURRENTLY NOT SUPPORTED" && exit 1
esac

## identify systems architecture
arch="$(uname -m)"
case $arch in
aarch64*) arch="arm64";;
armv7*) arch="armv7";;
armv6*) arch="armv6";;
x86_64) arch="amd64";;
*) printf '%s' "--> ERROR: $arch IS CURRENTLY NOT SUPPORTED" && exit 1
esac

## get name of latest release
rel="$(curl -s "https://api.github.com/repos/Psiphon-Inc/conduit/releases/latest"| head -n5| tail -n1| cut -d '"' -f 4| cut -d '/' -f 8)"

## fill $conduit var
conduit="conduit-${sys}-${arch}"

## download latest conduit release
printf '\n%s\n\n' "--> DOWNLOADING: ${conduit}"
curl -LO "https://github.com/Psiphon-Inc/conduit/releases/download/${rel}/${conduit}"; echo

## make conduit executable and show the help page
[ -f "${conduit}" ] && chmod +x "${conduit}" || exit 1
./"${conduit}" --help| sed "s#conduit#./${conduit}#g" && exit 0 || exit 1
