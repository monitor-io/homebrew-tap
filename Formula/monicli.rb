class Monicli < Formula
  desc "Official Monitor.io CLI for cron job monitoring, telemetry, and API management"
  homepage "https://monitor.io"
  version "34.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.2.0/monicli_darwin_arm64.tar.gz"
      sha256 "407ac4794ad567a2f88aa7a7b02f97c1bb53385e87223e2ac5c58263e5b45e51"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.2.0/monicli_darwin_amd64.tar.gz"
      sha256 "87f6502c259aa9444ac7b2e6241c3f729d1e92c27dcb4d077328412c94a509d8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.2.0/monicli_linux_arm64.tar.gz"
      sha256 "72dab20b551c6a2292188c2433c39946481f92a7f42acee03a7b56c7991c6440"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.2.0/monicli_linux_amd64.tar.gz"
      sha256 "37fd23a5aab46744cd72c7c911562fe6c3c1eb9ea383ab61edd527b9c2d430bb"
    end
  end

  def install
    bin.install "monicli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/monicli --help")
  end
end
