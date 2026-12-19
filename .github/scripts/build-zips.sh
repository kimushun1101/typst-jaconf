#!/usr/bin/env bash
# 学会ごとに、見本・lib.typ・CSL・図・文献をまとめた jaconf-<学会>.zip を作る。
# zip を展開した物だけで見本をコンパイルできることも確かめる。
set -euo pipefail

version=$(sed -n 's/^version *= *"\(.*\)"/\1/p' typst.toml)
out_dir=${1:-zips}
mkdir -p "$out_dir"
out_dir=$(cd "$out_dir" && pwd)

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
# repo の src を @preview/jaconf:<version> として見せる
mkdir -p "$work/packages/preview/jaconf" "$work/src" "$work/check"
ln -s "$PWD" "$work/packages/preview/jaconf/$version"

for conf in mscs rengo rsj-conf sci sice-si; do
  name="jaconf-$conf"
  dir="$work/src/$name"
  mkdir "$dir"
  cp -r "examples/$conf" examples/figs examples/refs.yml examples/refs.bib LICENSE "$dir/"
  for sample in example example-en; do
    # この学会だけの見本にする。他の学会の import と、切り替え方の説明を除き、
    # 本文のコード例とパスもこの学会のものに置き換える
    sed -E \
      -e '/^\/\/ (Select the Template$|#import "[a-z-]+\/lib\.typ")/d' \
      -e "s|^#import \"[a-z-]+/lib\.typ\": [a-z-]+ as temp|#import \"$conf/lib.typ\": $conf as temp|" \
      -e '/^コメントアウトしてある`#import`の行は/d' \
      -e '/^Select the conference by switching/d' \
      -e "s|\"mscs\"ディレクトリ|\"$conf\"ディレクトリ|; s|\`mscs\`関数|\`$conf\`関数|" \
      -e "s|examples/学会名/|$conf/|g" \
      "examples/$sample.typ" > "$dir/$sample.typ"
  done

  rm -f "$out_dir/$name.zip"
  (cd "$work/src" && zip -qr "$out_dir/$name.zip" "$name")

  unzip -q "$out_dir/$name.zip" -d "$work/check"
  for sample in example example-en; do
    echo "::group::$name/$sample.typ"
    typst compile --package-path "$work/packages" \
      "$work/check/$name/$sample.typ" "$work/check/$name-$sample.pdf"
    echo "::endgroup::"
  done
done
