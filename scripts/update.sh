#!/usr/bin/env bash
# Regenerate Formula/openx.rb from the latest openx release.
set -euo pipefail

repo="whinc/openx"

location=$(curl -fsSI "https://github.com/$repo/releases/latest" \
  | tr -d '\r' | awk 'tolower($1) == "location:" { print $2; exit }')
tag=${location##*/}
case "$tag" in
  v[0-9]*) ;;
  *) echo "error: cannot read the latest release tag of $repo" >&2; exit 1 ;;
esac
version=${tag#v}

sums=$(curl -fsSL "https://github.com/$repo/releases/download/$tag/SHA256SUMS")

checksum() {
  local value
  value=$(printf '%s\n' "$sums" | awk -v asset="openx-$1.gz" '$2 == asset { print $1 }')
  if [ "${#value}" -ne 64 ] || [ -n "${value//[0-9a-f]/}" ]; then
    echo "error: SHA256SUMS for $tag has no valid hex checksum for openx-$1.gz" >&2
    exit 1
  fi
  printf '%s' "$value"
}

darwin_arm64=$(checksum darwin-arm64)
darwin_x64=$(checksum darwin-x64)
linux_arm64=$(checksum linux-arm64)
linux_x64=$(checksum linux-x64)

mkdir -p Formula
cat > Formula/openx.rb <<EOF
class Openx < Formula
  desc "Local web viewer for any file: Markdown, images, PDFs and single-file HTML"
  homepage "https://github.com/$repo"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/$repo/releases/download/v$version/openx-darwin-arm64.gz"
      sha256 "$darwin_arm64"
    end

    on_intel do
      url "https://github.com/$repo/releases/download/v$version/openx-darwin-x64.gz"
      sha256 "$darwin_x64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/$repo/releases/download/v$version/openx-linux-arm64.gz"
      sha256 "$linux_arm64"
    end

    on_intel do
      url "https://github.com/$repo/releases/download/v$version/openx-linux-x64.gz"
      sha256 "$linux_x64"
    end
  end

  def install
    # Homebrew unpacks the single gzip download into the bare asset first.
    asset = Dir["openx-*"].first
    raise "openx: no binary in the download" if asset.nil?

    bin.install asset => "openx"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/openx --version")
  end
end
EOF
