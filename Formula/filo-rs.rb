# Formula token is "filo-rs" (the binary it installs is still "filo").
# The class name is the token camel-cased with separators removed: filo-rs -> FiloRs.
class FiloRs < Formula
  desc "Your Downloads folder cleans itself — safely, predictably, and reversibly"
  homepage "https://github.com/Kanishk2207/filo"
  version "0.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "2b2a597197fa74c52d010794f4aebf2938217868bb234ae151e6a9f0a873dac5"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "c74065f83227d883f3c5f13516e76d2ef4baa0c03cd92cafb5a5a80d396e27ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3aca123ddcc0217c85336c1ec876036e410052da28d3dc6e01917d56ee0729b"
    end
    on_intel do
      url "https://github.com/Kanishk2207/filo/releases/download/v#{version}/filo-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "886a0c43847a33a2234c54f04f880a5600a1dfef59d0133c243a5d57c5da978b"
    end
  end

  def install
    bin.install "filo"
  end

  test do
    assert_match "filo", shell_output("#{bin}/filo --version")
  end
end
