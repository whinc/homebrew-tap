class Openx < Formula
  desc "Local web viewer for any file: Markdown, images, PDFs and single-file HTML"
  homepage "https://github.com/whinc/openx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.13.0/openx-darwin-arm64.gz"
      sha256 "1638573a5f1b5c322dfae63a544ab75da9828d6c94f6795610ab8436a568994b"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.13.0/openx-darwin-x64.gz"
      sha256 "d6624adae9586321a535f76dac8bc1f7909ff75b995aa39fa4e60405e88aee83"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.13.0/openx-linux-arm64.gz"
      sha256 "05b9387ba5607256c50d5dab494cac7544f6bb323ee45e854f402d682c969c05"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.13.0/openx-linux-x64.gz"
      sha256 "1e9d1257a6f6233e55f714ec88a178678369bec5f79021aa9e81d43ebe7ddfc5"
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
