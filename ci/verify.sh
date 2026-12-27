#!/bin/bash
set -euo pipefail
version=$(dpkg-parsechangelog -l source/debian/changelog -S Version)
for name in mangohud mangoapp mangohudctl mangoplot; do
    arch=amd64
    if [[ "$name" == mangoplot ]]; then arch=all; fi
    file="${name}_${version}_${arch}.deb"
    [[ $(dpkg-deb -f "$file" Package) == "$name" ]]
    [[ $(dpkg-deb -f "$file" Version) == "$version" ]]
    [[ $(dpkg-deb -f "$file" Architecture) == "$arch" ]]
done
main="mangohud_${version}_amd64.deb"
[[ $(dpkg-deb -f "$main" Recommends) == "mangohudctl (= $version)" ]]
[[ $(dpkg-deb -f "$main" Suggests) == *"mangoplot (= $version)"* ]]
dpkg-deb -x "$main" unpacked
for program in mangohud mangohud-next mangohud-server; do
    test -x "unpacked/usr/bin/$program"
done
lintian --fail-on error ./*.changes
mkdir out
cp ./*.deb ./*.dsc ./*.orig.tar.xz ./*.debian.tar.* ./*.changes ./*.buildinfo out/
cd out
sha256sum ./* > SHA256SUMS
sha256sum -c SHA256SUMS
