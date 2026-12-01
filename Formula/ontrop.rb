class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.3/ontrop-0.3.3-macos-arm64.tar.gz"
      sha256 "7667e4b04413bd5f9f17aa4cd0c37392a0794c241d0a3a48d35024035ce02678"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.3/ontrop-0.3.3-macos-x86_64.tar.gz"
      sha256 "22602ee5a411b0c3d404bef3b3537dcd06a6c02eb4dbf90d593a8a2432dd4595"
    end
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "x86_64"
    bin.install "ontrop-#{version}-macos-#{arch}/ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
