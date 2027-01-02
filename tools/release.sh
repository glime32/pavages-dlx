#!/bin/sh
# Release files in dist/, run in the build sandbox of releases.py (zig in /zig).
set -e
version=$(sed -n 's/^#define VERSION "\(.*\)"/\1/p' pavages.c)
name=pavages-dlx-$version
rm -rf dist
mkdir -p dist/src/$name dist/linux/$name dist/windows

# source archive first: packaging/ stays out, so its checksum can be written there
cp -r pavages.c Makefile LICENSE README.md README.fr.md formes tests.sh dist/src/$name/

build() {
	/zig/zig cc -target "$1" -mcpu=x86_64 -std=c11 -O2 -Wall -Wextra -s -o "$2" pavages.c
}
build x86_64-linux-musl dist/linux/$name/pavages
build x86_64-windows-gnu dist/windows/pavages.exe

cp -r LICENSE README.md README.fr.md formes tests.sh dist/linux/$name/
cp -r LICENSE README.md README.fr.md formes dist/windows/
{
	echo "This program contains the musl C library (https://musl.libc.org)."
	echo
	cat /zig/lib/libc/musl/COPYRIGHT
} >dist/linux/$name/THIRD-PARTY-LICENSES.txt
{
	echo "This program contains mingw-w64 runtime code (https://www.mingw-w64.org)."
	echo
	cat /zig/lib/libc/mingw/COPYING
} >dist/windows/THIRD-PARTY-LICENSES.txt

pack() {
	tar -C "$1" --sort=name --owner=0 --group=0 --numeric-owner --mtime=@0 --mode=u+rwX,go=rX -cf - "$name" | gzip -9n >"$2"
}
pack dist/src dist/source.tar.gz
pack dist/linux dist/linux.tar.gz
cd dist/windows
find . -type f -exec touch -d 1980-01-02 {} +
python3 -I -m zipfile -c ../windows.zip *
