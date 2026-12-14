class Monicli < Formula
  desc "Official Monitor.io CLI for cron job monitoring, telemetry, and API management"
  homepage "https://monitor.io"
  version "34.0.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.2/monicli_darwin_arm64.tar.gz"
      sha256 "75e9cc84aa2e5cddcc95f256ee5270f7b20e1a613e8d8cddf25028cb5ee1af69"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.2/monicli_darwin_amd64.tar.gz"
      sha256 "13af156dca04ef0c80bb788c56df57a96654e0a32293a59940bcad75280d2fef"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.2/monicli_linux_arm64.tar.gz"
      sha256 "16f5f32399624b9306dace8de7e0696c43e725e8158bb047addf4376cef221a3"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.2/monicli_linux_amd64.tar.gz"
      sha256 "1731eed7c33713fc17e1b72babda5164b24007d370289f72864723dd1207a53f"
    end
  end

  def install
    bin.install "monicli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/monicli --help")
  end
end
