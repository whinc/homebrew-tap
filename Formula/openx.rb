class Openx < Formula
  desc "Local web viewer for any file: Markdown, images, PDFs and single-file HTML"
  homepage "https://github.com/whinc/openx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.14.0/openx-darwin-arm64.gz"
      sha256 "f1beff5629789a241e6e968265ce6da91ec4b5933a5fe2fb7a58a019eefe85cd"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.14.0/openx-darwin-x64.gz"
      sha256 "cf497ffcbd4bdc04b6556af8eebc371066a16f3a0a22d47337f1e55f7bcfa06d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.14.0/openx-linux-arm64.gz"
      sha256 "fa1c9dd61f1482125c77b48aa4f797f7fe9121a1b8cbf30d58f846446243a02e"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.14.0/openx-linux-x64.gz"
      sha256 "c43bd5de02a1a209022797ebeb9b15049c3568753bf7186f0e241e9b429f39ba"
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
