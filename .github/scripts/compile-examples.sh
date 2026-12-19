#!/usr/bin/env bash
# template/main.typ と examples の 5 学会分 (和文と英文) を、repo の src を
# @preview/jaconf:<typst.toml の version> として見せてコンパイルする。
set -euo pipefail

version=$(sed -n 's/^version *= *"\(.*\)"/\1/p' typst.toml)

# 版がずれた import は Typst Universe から公開版を取ってきてしまい、
# repo の src を検証できないので、先に照合する
stale=$(grep -rnoE '@preview/jaconf:[0-9.]+' README.md README.en.md template examples tests \
  | grep -v "@preview/jaconf:$version\$" || true)
if [ -n "$stale" ]; then
  echo "imports not matching typst.toml version $version:" >&2
  echo "$stale" >&2
  exit 1
fi
pkg_dir=$(mktemp -d)
trap 'rm -rf "$pkg_dir"' EXIT
mkdir -p "$pkg_dir/preview/jaconf"
ln -s "$PWD" "$pkg_dir/preview/jaconf/$version"

out_dir=${1:-out}
mkdir -p "$out_dir"

compile() {
  echo "::group::$1"
  typst compile --root . --package-path "$pkg_dir" "$1" "$2"
  echo "::endgroup::"
}

compile template/main.typ "$out_dir/template.pdf"

# 見本 (和文と英文) の import 行を学会ごとに切り替えたコピーを作る
for sample in example example-en; do
  for conf in mscs rengo rsj-conf sci sice-si; do
    src="examples/_ci-$sample-$conf.typ"
    # 切り替えるのは冒頭の #show: temp.with( までの import 行だけ
    # (本文のコード例にも同じ import 行がある)
    sed -E \
      -e '1,/^#show: temp.with/s|^#import "([a-z-]+)/lib.typ": ([a-z-]+) as temp|// &|' \
      -e "1,/^#show: temp.with/s|^// #import \"$conf/lib.typ\": $conf as temp|#import \"$conf/lib.typ\": $conf as temp|" \
      "examples/$sample.typ" > "$src"
    if ! grep -q "^#import \"$conf/lib.typ\"" "$src"; then
      echo "import line for $conf not found in examples/$sample.typ" >&2
      rm -f "$src"
      exit 1
    fi
    compile "$src" "$out_dir/$sample-$conf.pdf"
    rm -f "$src"
  done
done
