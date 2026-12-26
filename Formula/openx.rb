class Openx < Formula
  desc "Local web viewer for any file: Markdown, images, PDFs and single-file HTML"
  homepage "https://github.com/whinc/openx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.16.0/openx-darwin-arm64.gz"
      sha256 "ccee05934c5a56328934de46b03fc674f3fdce7860d274535def7fe24f011c40"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.16.0/openx-darwin-x64.gz"
      sha256 "b87a9b1fbac929a05464dbd8b45d0ef39e31284db8e6b92c26c9515012d69488"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.16.0/openx-linux-arm64.gz"
      sha256 "5f520f402f3442dd8bb0f746ad393ee35d0fc1790b09a988c79ef5a36ab0c6ed"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.16.0/openx-linux-x64.gz"
      sha256 "ea1197e0a7b8f06112f2ff23307f7864ee3f3f52e3013af9e0baf2d566a9f497"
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
