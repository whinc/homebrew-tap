class Openx < Formula
  desc "Local web viewer for any file: Markdown, images, PDFs and single-file HTML"
  homepage "https://github.com/whinc/openx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.15.1/openx-darwin-arm64.gz"
      sha256 "d354dde6ac2ae66199a90434b6e153fd4547f3360ea3a2328b8aa8921bc9bbd0"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.15.1/openx-darwin-x64.gz"
      sha256 "facbf5699cad8418d0f8baaf2c2514f12bf36440e43d7cdf8b5cb13dabd3f3be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.15.1/openx-linux-arm64.gz"
      sha256 "e1f1cc34266f8233fe5c863af0787cbb948777c9f153e5250d225684c8752e96"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.15.1/openx-linux-x64.gz"
      sha256 "2b1057c2b015a6d22fef0b1452f21a2c966a017da6f9be9ca2cab0b3fd6336b1"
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
