class Macmix < Formula
  desc "Alsamixer-style terminal mixer for macOS"
  homepage "https://github.com/olujicz/macmix"
  url "https://github.com/olujicz/macmix/releases/download/v0.2.0/macmix-0.2.0-macos-arm64.tar.gz"
  sha256 "38d5a3cead7ac178fc0f7c9638dcc7f39ac6106bb32b7d0f81e87dfeb44da3bd"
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
