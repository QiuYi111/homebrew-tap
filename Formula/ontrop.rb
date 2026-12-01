class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.3.5"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.5/ontrop-0.3.5-macos-arm64.tar.gz"
      sha256 "a981cad2db437e08d855e3ef545a6a4d40ef20e4c2b9e787bb2763457c02de39"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.5/ontrop-0.3.5-macos-x86_64.tar.gz"
      sha256 "caac25d3789bc14417a2d56850cc8ffad973dac98f3c7ff837e56c8a7d08e202"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
