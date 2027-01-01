# Written by packaging in github.com/alx-chuong/mcpstet. Do not edit it by hand.
class Mcpstet < Formula
  desc "Holds back changes to the tools of MCP servers until you approve them"
  homepage "https://github.com/alx-chuong/mcpstet"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/alx-chuong/mcpstet/releases/download/v0.2.0/mcpstet_0.2.0_darwin_arm64.tar.gz"
      sha256 "43f6e6fecefb35ae068745ca057ca904029129ad5687d0e895697fcf37e168b5"
    end
    on_intel do
      url "https://github.com/alx-chuong/mcpstet/releases/download/v0.2.0/mcpstet_0.2.0_darwin_amd64.tar.gz"
      sha256 "52ab775ac209092dcb366935bc2a33b3e703a6503c751cace446963c992968aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alx-chuong/mcpstet/releases/download/v0.2.0/mcpstet_0.2.0_linux_arm64.tar.gz"
      sha256 "6d8bab8d7fa021caa8721beccb97d9927104942e59b34648282a4cc989471619"
    end
    on_intel do
      url "https://github.com/alx-chuong/mcpstet/releases/download/v0.2.0/mcpstet_0.2.0_linux_amd64.tar.gz"
      sha256 "def5d1728587b7fc752d1233b78e7fca3b910f47bc1f826f40ed00c708d99f0a"
    end
  end

  def install
    bin.install "mcpstet"
    doc.install "THIRD-PARTY-NOTICES.txt"
  end

  def caveats
    <<~EOS
      Protected servers need this program to start. Before you uninstall it, run:
        mcpstet guard off --all
    EOS
  end

  test do
    assert_match "mcpstet v#{version}", shell_output("#{bin}/mcpstet --version")
  end
end
