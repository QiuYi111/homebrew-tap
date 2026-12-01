class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.3.7"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.7/ontrop-0.3.7-macos-arm64.tar.gz"
      sha256 "7903ae102d1392382df6a12755d5db1efc0f9a537f76751947bab7ade1ef5d8a"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.7/ontrop-0.3.7-macos-x86_64.tar.gz"
      sha256 "43c2b21164722b3314e9e07c905c9ebb462cd2bb55308384b40fa2cad1f8998b"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
