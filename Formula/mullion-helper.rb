class MullionHelper < Formula
  desc "Optional companion binary for the Mullion OmniWM style"
  homepage "https://github.com/olujicz/omniwm-mullion/tree/main/helper"
  url "https://github.com/olujicz/omniwm-mullion/releases/download/helper-v0.1.7/mullion-helper-0.1.7-arm64.tar.gz"
  version "0.1.7"
  sha256 "5c8deff961190b7dc2195c6007cfb646d130782053e51a5423e2b7b9494b1325"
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
