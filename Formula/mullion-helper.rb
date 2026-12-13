class MullionHelper < Formula
  desc "Optional companion binary for the Mullion OmniWM style"
  homepage "https://github.com/olujicz/omniwm-mullion/tree/main/helper"
  url "https://github.com/olujicz/omniwm-mullion/releases/download/helper-v0.1.2/mullion-helper-0.1.2-arm64.tar.gz"
  version "0.1.2"
  sha256 "4d535ff8627a3ab920ef08753688f1c2712ea20efd1fb85017ebd60485e9c9a8"
  license "GPL-2.0-only"

  livecheck do
    url "https://github.com/olujicz/omniwm-mullion.git"
    regex(/^helper-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "mullion-helper", "mullion-helper-idevices"
  end

  def caveats
    <<~EOS
      iPhone, iPad and Apple Watch batteries also need libimobiledevice:
        brew install libimobiledevice
      Shortcut hints on Hyper hold use OmniWM's Input Monitoring permission.
    EOS
  end

  test do
    assert_match '"version":"0.1.2"', shell_output("#{bin}/mullion-helper capabilities")
    assert_equal "0.1.2", shell_output("#{bin}/mullion-helper-idevices --version").strip
  end
end
