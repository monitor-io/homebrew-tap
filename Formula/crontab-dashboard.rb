class CrontabDashboard < Formula
  desc "Self-hosted, open source web dashboard for managing local cron jobs"
  homepage "https://crontab.guru/dashboard.html"
  version "0.1.0"
  license "FSL-1.1-MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/crontab-dashboard/releases/download/v0.1.0/darwin_arm64.tar.gz"
      sha256 "fccb39349906f1733327cb385700fbba3e62702ce9bce412fd14055ea96ef5f2"
    else
      url "https://github.com/monitor-io/crontab-dashboard/releases/download/v0.1.0/darwin_amd64.tar.gz"
      sha256 "5816f1af7322e5c630b7baf47ed6dfef0955adb552c6a8b593ac715eea208539"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/monitor-io/crontab-dashboard/releases/download/v0.1.0/linux_arm64.tar.gz"
      sha256 "256472d95b92837173d50ad98ff620289e51f862951d8989a2e1897dc25d6063"
    else
      url "https://github.com/monitor-io/crontab-dashboard/releases/download/v0.1.0/linux_amd64.tar.gz"
      sha256 "8f4f8a108b64ca9e451ba9dce3fb9949453339ad958d79dd302fb3f28118ff90"
    end
  end

  def install
    libexec.install "crontab-dashboard", "cronitor"
    bin.install_symlink libexec/"crontab-dashboard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crontab-dashboard --version")
  end
end
