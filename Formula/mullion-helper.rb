class MullionHelper < Formula
  desc "Optional companion binary for the Mullion OmniWM style"
  homepage "https://github.com/olujicz/omniwm-mullion/tree/main/helper"
  url "https://github.com/olujicz/omniwm-mullion/releases/download/helper-v0.1.3/mullion-helper-0.1.3-arm64.tar.gz"
  version "0.1.3"
  sha256 "931182b65ededaf1160533a539d3afd2853dce4ea2da8dcf9cb32957a2ae6fd0"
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
    assert_match '"version":"0.1.3"', shell_output("#{bin}/mullion-helper capabilities")
    assert_equal "0.1.3", shell_output("#{bin}/mullion-helper-idevices --version").strip
  end
end
