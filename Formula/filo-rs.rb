class FiloRs < Formula
  desc "Your Downloads folder cleans itself — safely, predictably, and reversibly"
  homepage "https://github.com/Kanishk2207/filo"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "0a2d9b2291c79cd9ad18351557e86eeaae34e2ba5945a9061a278aaa3f94eb54"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "6a66865bec1a31318fbae1588da6b42dd02bd9ccd0a099bdf93b971f1abc9182"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d424981fdab238b3ff101392b617bba6f60bd3ae7b184df8d66b8785a2f710e"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d8a6f556c9f22687bfcba95a3654265683ebb1cb02f6200b95bf3e9a1a61e524"
    end
  end

  def install
    bin.install "filo"
  end

  test do
    assert_match "filo", shell_output("#{bin}/filo --version")
  end
end
