class Monicli < Formula
  desc "Official Monitor.io CLI for cron job monitoring, telemetry, and API management"
  homepage "https://monitor.io"
  version "34.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.1/monicli_darwin_arm64.tar.gz"
      sha256 "1d498d8143389f860593498e192240469c50060c416cb316d35b8e344a0edda6"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.1/monicli_darwin_amd64.tar.gz"
      sha256 "bd3ff8ac66680cf44f2e9f9ce633ba13941ab23c770d4f193fa5365f4926d020"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.1/monicli_linux_arm64.tar.gz"
      sha256 "963f3f1d705f591a1276cf049e174725b06e429d41d0bf732aeb07b2858d58a5"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.1/monicli_linux_amd64.tar.gz"
      sha256 "1d8b7bdf5c3ad7e1d8247e86a681d9c42545c4afc6933a84ba5c8712567fb576"
    end
  end

  def install
    bin.install "monicli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/monicli --help")
  end
end
