class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.7"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.7/ontrop-0.6.7-macos-arm64.tar.gz"
      sha256 "6161403865f30fde21e39f3d479b77b659472cf4a1492250a4eecfd7fc532ea0"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.7/ontrop-0.6.7-macos-x86_64.tar.gz"
      sha256 "4527ccfd30f1173e402b714dfc988b9749d8b8d2e2e2714f0d67f8b3226c1fbc"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
