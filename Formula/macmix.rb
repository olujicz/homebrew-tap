class Macmix < Formula
  desc "Alsamixer-style terminal mixer for macOS"
  homepage "https://github.com/olujicz/macmix"
  url "https://github.com/olujicz/macmix/releases/download/v0.2.1/macmix-0.2.1-macos-arm64.tar.gz"
  sha256 "a7550f87c4912dbaae9dbdd963bc503b820216d39f8fa03e0294b658f0accd58"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "macmix"
    generate_completions_from_executable(bin/"macmix", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/macmix --version")
    assert_match "complete -c macmix", shell_output("#{bin}/macmix completion fish")
  end
end
