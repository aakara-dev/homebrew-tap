class Rcred < Formula
  desc "Keyboard-driven local credential manager (TUI and CLI)"
  homepage "https://github.com/aakara-dev/rcred"
  version "0.1.0"
  license "MIT"

  # Apple Silicon only; no Intel Mac build is released.
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/aakara-dev/rcred/releases/download/v0.1.0/rcred-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "a9c91b8ffdd453ad8b680be0b18470542263b9cd80453cb30416480fb2ab2a96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rcred/releases/download/v0.1.0/rcred-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bfed384e431cdca86cd90f7a4151602324ed40960b4fac7497de0a9b1584556"
    end
    on_intel do
      url "https://github.com/aakara-dev/rcred/releases/download/v0.1.0/rcred-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d25455a4058f84635e1a879ad75080bd8ecf3a1a97f185e25d661d07b374a50d"
    end
  end

  def install
    bin.install "rcred"
    generate_completions_from_executable(bin/"rcred", "completions")
  end

  def caveats
    <<~EOS
      Create your vault, then open the TUI:
        rcred init
        rcred
    EOS
  end

  test do
    assert_match "rcred #{version}", shell_output("#{bin}/rcred --version")
    ENV["HOME"] = testpath
    assert_match "rcred init", shell_output("#{bin}/rcred list 2>&1", 1)
  end
end
