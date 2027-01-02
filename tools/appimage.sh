#!/bin/sh
# After "releases.py construire": adds the AppImage to the built release and fixes its notes.
set -e
here=$(dirname "$(readlink -f "$0")")
out=$HOME/.cache/releases/sortie/pavages-dlx
tools=$HOME/.cache/releases/chaine/appimage
version=$(sed -n 's/^#define VERSION "\(.*\)"/\1/p' "$here/../pavages.c")
name=pavages-dlx-$version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

tar -C "$work" -xf "$out/$name-linux-x86_64.tar.gz"
app=$work/AppDir
mkdir -p "$app/usr/bin" "$app/usr/share/pavages-dlx"
cp "$work/$name/pavages" "$app/usr/bin/"
cp -r "$work/$name/formes" "$work/$name/LICENSE" "$work/$name/THIRD-PARTY-LICENSES.txt" "$app/usr/share/pavages-dlx/"
ln -s usr/bin/pavages "$app/AppRun"
cp "$here/../images/soma.svg" "$app/pavages-dlx.svg"
cat >"$app/pavages-dlx.desktop" <<'END'
[Desktop Entry]
Type=Application
Name=pavages-dlx
Comment=Tiling puzzle solver (pentominoes, Soma cube)
Exec=pavages
Icon=pavages-dlx
Terminal=true
Categories=Education;Math;
END

bwrap --die-with-parent --unshare-all --ro-bind /usr /usr --ro-bind /etc /etc \
	--symlink usr/lib /lib --symlink usr/lib /lib64 --symlink usr/bin /bin \
	--proc /proc --dev /dev --tmpfs /tmp --bind "$work" /work --ro-bind "$tools" /tools \
	--setenv ARCH x86_64 --setenv SOURCE_DATE_EPOCH 0 --chdir /work \
	/tools/appimagetool --appimage-extract-and-run --no-appstream \
	--runtime-file /tools/runtime-x86_64 AppDir app.AppImage >"$work/log" 2>&1 || {
	cat "$work/log"
	exit 1
}
cp "$work/app.AppImage" "$out/$name-x86_64.AppImage"
chmod +x "$out/$name-x86_64.AppImage"
"$out/$name-x86_64.AppImage" --appimage-extract-and-run --version

python3 -I - "$out" "$name" <<'END'
import hashlib, json, pathlib, sys
out, name = pathlib.Path(sys.argv[1]), sys.argv[2]
f = out / "fiche.json"
fiche = json.loads(f.read_text())
image = f"{name}-x86_64.AppImage"
fiche["fichiers"][image] = hashlib.sha256((out / image).read_bytes()).hexdigest()
f.write_text(json.dumps(fiche, indent=1))
notes = out / "notes.md"
t = notes.read_text()
for sep, source, app in ((": ", "source code", "a single file for any Linux: chmod +x, then run it in a terminal"),
                         (" : ", "le code source", "un seul fichier pour tout Linux : chmod +x, puis le lancer dans un terminal")):
    plain = "the program, built for any Linux x86-64" if sep == ": " else "le programme compilé, pour tout Linux x86-64"
    t = t.replace(f"- `{name}.tar.gz`{sep}{plain}", f"- `{image}`{sep}{app}\n- `{name}.tar.gz`{sep}{source}")
notes.write_text(t)
END
