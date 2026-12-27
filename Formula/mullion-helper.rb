class MullionHelper < Formula
  desc "Optional companion binary for the Mullion OmniWM style"
  homepage "https://github.com/olujicz/omniwm-mullion/tree/main/helper"
  url "https://github.com/olujicz/omniwm-mullion/releases/download/helper-v0.2.0/mullion-helper-0.2.0-arm64.tar.gz"
  version "0.2.0"
  sha256 "f3846364d45ff2a1c5fed83822ace05405f30922e526d7e2e832fac43de7345c"
  license "GPL-2.0-only"

  livecheck do
    url "https://github.com/olujicz/omniwm-mullion.git"
    regex(/^helper-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on "libimobiledevice"
  depends_on macos: :sequoia

  def install
    bin.install "mullion-helper", "mullion-helper-idevices"
  end

  def caveats
    <<~EOS
      Shortcut hints on Hyper hold use OmniWM's Input Monitoring permission.
    EOS
  end

  test do
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/mullion-helper capabilities")
    assert_equal version.to_s, shell_output("#{bin}/mullion-helper-idevices --version").strip
  end
end
