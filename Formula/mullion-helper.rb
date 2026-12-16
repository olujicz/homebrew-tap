class MullionHelper < Formula
  desc "Optional companion binary for the Mullion OmniWM style"
  homepage "https://github.com/olujicz/omniwm-mullion/tree/main/helper"
  url "https://github.com/olujicz/omniwm-mullion/releases/download/helper-v0.1.5/mullion-helper-0.1.5-arm64.tar.gz"
  version "0.1.5"
  sha256 "baea1c0bba598ddff45a26f53552fafd43e35043acb5ee16934d9d0a2ac90e16"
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
    assert_match '"version":"0.1.5"', shell_output("#{bin}/mullion-helper capabilities")
    assert_equal "0.1.5", shell_output("#{bin}/mullion-helper-idevices --version").strip
  end
end
