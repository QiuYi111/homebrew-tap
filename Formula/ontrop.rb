class Ontrop < Formula
  desc "Sub-1 MB live-hackable Janet Lisp agent harness"
  homepage "https://github.com/QiuYi111/ontrop"
  version "0.3.8"

  on_macos do
    on_arm do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.8/ontrop-0.3.8-macos-arm64.tar.gz"
      sha256 "383c2a8497fd0ed5134e99ec1dc0359a322f4c3817439b230eb8e5a4dcf8ff31"
    end

    on_intel do
      url "https://cdn.jsdelivr.net/gh/QiuYi111/ontrop-dist@v0.3.8/ontrop-0.3.8-macos-x86_64.tar.gz"
      sha256 "110518eaffbc616892dcfd2db088c161cab13f6be72c75f08a7327a74da2e3cd"
    end
  end

  def install
    bin.install "ontrop"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ontrop --version")
  end
end
