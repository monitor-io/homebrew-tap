class Monicli < Formula
  desc "Official Monitor.io CLI for cron job monitoring, telemetry, and API management"
  homepage "https://monitor.io"
  version "34.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.1.0/monicli_darwin_arm64.tar.gz"
      sha256 "254a60c8ccaa0866f592f2d74febc3de2cb6c4a5aaa8437fe127702b8928a1f5"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.1.0/monicli_darwin_amd64.tar.gz"
      sha256 "bccca342397bae1032741f886d5c2f1576450c823567b670a78832304567831a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.1.0/monicli_linux_arm64.tar.gz"
      sha256 "4cfc15800ad66c231b023d8765b59d07c8f27b085bf538b5d67ce9d389adacb9"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.1.0/monicli_linux_amd64.tar.gz"
      sha256 "b02b55fa2cabda91ce42f0da82c3c43e59066eff466a59cef25f86feb1beaa45"
    end
  end

  def install
    bin.install "monicli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/monicli --help")
  end
end
