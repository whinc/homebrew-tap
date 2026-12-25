class Openx < Formula
  desc "Local web viewer for any file: Markdown, images, PDFs and single-file HTML"
  homepage "https://github.com/whinc/openx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.15.0/openx-darwin-arm64.gz"
      sha256 "90667abdbd92364ebb366fae245b46c70e9db301297681ac93f3f942a1299464"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.15.0/openx-darwin-x64.gz"
      sha256 "19c2d684f9b0fe78eb14a1dbe03c63146cac80d108c9ac8d2733e3fd79b9d277"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.15.0/openx-linux-arm64.gz"
      sha256 "87542cbd33192d5defc8dd469226e865f494b9e86288d32a583afb2c6a80c00b"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.15.0/openx-linux-x64.gz"
      sha256 "43d63a032ad0ab8c5ba9951f1b9dadab2749d62cb5d720f566eda12aafedfc5e"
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
