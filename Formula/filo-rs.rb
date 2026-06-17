class FiloRs < Formula
  desc "Your Downloads folder cleans itself — safely, predictably, and reversibly"
  homepage "https://github.com/Kanishk2207/filo"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "af8491a962453f3b1a7f0f19fb47fb607bf315d7b57fbe63bb82676fbd277c4e"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "1f6ad58d31eba22f985b8d8aaea337f7844ca687498c48496eaccec41d56127c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3ff93b228f2b15dd7a4db839f3231540f64b1f1f3516a7e9627897b4d817cfc7"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f0cebf2bc27baf3d73323776b0fff1f9f7a6a1592bf294cb038466050c592f0"
    end
  end

  def install
    bin.install "filo"
  end

  test do
    assert_match "filo", shell_output("#{bin}/filo --version")
  end
end
