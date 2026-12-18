class MullionHelper < Formula
  desc "Optional companion binary for the Mullion OmniWM style"
  homepage "https://github.com/olujicz/omniwm-mullion/tree/main/helper"
  url "https://github.com/olujicz/omniwm-mullion/releases/download/helper-v0.1.6/mullion-helper-0.1.6-arm64.tar.gz"
  version "0.1.6"
  sha256 "4fcfe69ef8762ad1d74393b8f133aeb832624800baeff536abddade4a3eb3ab7"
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
    assert_match '"version":"0.1.6"', shell_output("#{bin}/mullion-helper capabilities")
    assert_equal "0.1.6", shell_output("#{bin}/mullion-helper-idevices --version").strip
  end
end
