class Openx < Formula
  desc "Local web viewer for any file: Markdown, images, PDFs and single-file HTML"
  homepage "https://github.com/whinc/openx"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.12.1/openx-darwin-arm64.gz"
      sha256 "7a915719170ab0b081d227580c59ef8399c3def43a63acdffd9dd72f2ba71769"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.12.1/openx-darwin-x64.gz"
      sha256 "ea0d30685b96444711bb537d2776a053cb13ff3223bde7918fb6adc1e8129eb3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/whinc/openx/releases/download/v0.12.1/openx-linux-arm64.gz"
      sha256 "b014035caa43515a75f4acdccac535842a450cf689e7e407914416296f4fce87"
    end

    on_intel do
      url "https://github.com/whinc/openx/releases/download/v0.12.1/openx-linux-x64.gz"
      sha256 "5aa91593185fcd6b30938f717ac7fbd657f014a7e0b69821a846490d55d7accf"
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
