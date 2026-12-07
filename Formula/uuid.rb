class Uuid < Formula
  desc "CLI tool for generating UUIDs, CUIDs, NanoIDs, ULIDs, XIDs, and MongoDB ObjectIDs"
  homepage "https://github.com/ericfialkowski/uuid-cl"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.1.0/uuid-darwin-arm64.tar.gz"
      sha256 "e5efce56774d3332869ce221161d920e833c204e1514ed3a1f30af99e9d91347"
    else
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.1.0/uuid-darwin-amd64.tar.gz"
      sha256 "f375c119e3983bad02676cd0a75f76ee1632c3df5e33845e395da622e09e47d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.1.0/uuid-linux-arm64.tar.gz"
      sha256 "20acd00ebab531b55b365fc05e3c6df7ea646a3d57b7550ab02fe2c3a9238e36"
    else
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.1.0/uuid-linux-amd64.tar.gz"
      sha256 "c07aca6847f0b5fe89fd8fed843ac91a0965dc8ac4c8a16221e43c044bcce6f7"
    end
  end

  def install
    bin.install "uuid"
  end

  test do
    assert_match(/[0-9a-f-]{36}/, shell_output("#{bin}/uuid"))
  end
end
