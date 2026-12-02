class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.6.4"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.4/ontrop-0.6.4-macos-arm64.tar.gz"
      sha256 "47c58f04acd76714edd2df7657ead013b3ae446901d9ddf049f8544dd15242b6"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.6.4/ontrop-0.6.4-macos-x86_64.tar.gz"
      sha256 "b91fea702beab6fb175ec55f4a81cdb27c7a16d9ff9479e48c109ff88cf0dcdc"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
