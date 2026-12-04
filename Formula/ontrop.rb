class Ontrop < Formula
  desc "Sub-1 MB live-programmable coding agent & Eshell substrate in Janet Lisp"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.7.2"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.2/ontrop-0.7.2-macos-arm64.tar.gz"
      sha256 "a08718db68226e41adb7c54e68d1e5b2ea543403bd8502168f2ee9b207505895"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.7.2/ontrop-0.7.2-macos-x86_64.tar.gz"
      sha256 "8888861e109b6692d4c5dd0abfd169c51f8acb8ad115fea2e8ec491e16130f7a"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
