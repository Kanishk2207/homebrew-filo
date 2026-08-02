class FiloRs < Formula
  desc "Your Downloads folder cleans itself — safely, predictably, and reversibly"
  homepage "https://github.com/Kanishk2207/filo"
  version "0.4.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "64e630dfd364c83732df8363ed040c6b0c41fc2419f163ce4f45bc43854a355d"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "7268ddfb37f108bda7c26576d39a676cca51f77d1e404e3300d02ed5d2d61688"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1db11198ad19c3584f0bbc6bf661ed373dea006f04173310fee7addeeb0ba03"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ef960ce626ab05e108a39a771803e5116dca2f65e0a1a10bb1efbab5badafe9"
    end
  end

  def install
    bin.install "filo"
  end

  test do
    assert_match "filo", shell_output("#{bin}/filo --version")
  end
end
