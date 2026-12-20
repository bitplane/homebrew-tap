set -eu
[[ "$TAG" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]
[[ "$SHA" =~ ^[0-9a-f]{64}$ ]]
url="https://github.com/bitplane/rars/archive/refs/tags/$TAG.tar.gz"
sed -i.bak -e "s|^  url .*|  url \"$url\"|" -e "s|^  sha256 .*|  sha256 \"$SHA\"|" Formula/rars.rb
rm Formula/rars.rb.bak
