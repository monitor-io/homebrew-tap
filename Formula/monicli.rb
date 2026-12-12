class Monicli < Formula
  desc "Official Monitor.io CLI for cron job monitoring, telemetry, and API management"
  homepage "https://monitor.io"
  version "34.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.0/monicli_darwin_arm64.tar.gz"
      sha256 "6ca9a6f5cebe67dba84f037fd65d6f1cca4b64758e3eda5e34f2cadba0e14c7a"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.0/monicli_darwin_amd64.tar.gz"
      sha256 "8a3dbe843ccfab2ebc5c5e0cc4c942a7e47093653857dc13d98181db7565bba5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.0/monicli_linux_arm64.tar.gz"
      sha256 "5f7eace4b6ecc77ff6cdd712f8669e821c63977db9bf6fcce27b10a309330166"
    else
      url "https://github.com/monitor-io/monicli/releases/download/v34.0.0/monicli_linux_amd64.tar.gz"
      sha256 "c640197c5c78096457f99a7a5a3c859e01e692ad122447feda437429cac9e001"
    end
  end

  def install
    bin.install "monicli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/monicli --help")
  end
end
