class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.9"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.9/ontrop-0.6.9-macos-arm64.tar.gz"
      sha256 "7d42373442dd83b9e8f5d2acf3e04ff16ab7e8435eabd9953f49525e92b9e378"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.9/ontrop-0.6.9-macos-x86_64.tar.gz"
      sha256 "a87a976951e3b113256b392a412fc1f6b9cdcf2d7f0ea41b9726f3956a7bb5ef"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
