class Uuid < Formula
  desc "CLI tool for generating UUIDs, CUIDs, NanoIDs, ULIDs, XIDs, and MongoDB ObjectIDs"
  homepage "https://github.com/ericfialkowski/uuid-cl"
  version "1.0.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.0.6/uuid-darwin-arm64.tar.gz"
      sha256 "c4d6e9cdadf9f703b0a4ee09bc9e5fa80a7b6550f3654f458b9e6a333cd8912a"
    else
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.0.6/uuid-darwin-amd64.tar.gz"
      sha256 "e4f7f94f75df8d6292e2a1a93656476b27cb94c0316996f7edd127e177061c86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.0.6/uuid-linux-arm64.tar.gz"
      sha256 "e572587ef38fd36bb084dcc8536c65564c9f9031d30010c847627d0742dc57dc"
    else
      url "https://github.com/ericfialkowski/uuid-cl/releases/download/v1.0.6/uuid-linux-amd64.tar.gz"
      sha256 "0ea2590c79c1c6c6dacdab9b74b6f18685047bd98de66da151379f1c92ae5036"
    end
  end

  def install
    bin.install "uuid"
  end

  test do
    assert_match(/[0-9a-f-]{36}/, shell_output("#{bin}/uuid"))
  end
end
