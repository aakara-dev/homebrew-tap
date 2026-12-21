class Rcred < Formula
  desc "Keyboard-driven local credential manager (TUI and CLI)"
  homepage "https://github.com/aakara-dev/rcred"
  version "0.2.0"
  license "MIT"

  # Apple Silicon only; no Intel Mac build is released.
  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/aakara-dev/rcred/releases/download/v0.2.0/rcred-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "29f072e9522ce7760034e5252e9786db0e2aec771e4e71880759bcf23e77bb8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rcred/releases/download/v0.2.0/rcred-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ee2e4efd5f0b071193d9ff6e65fe7eb4b19306f228e52bfeef03729fb0903cd1"
    end
    on_intel do
      url "https://github.com/aakara-dev/rcred/releases/download/v0.2.0/rcred-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9859d53dd92101a95ec3d4906c8a0266c7492c0b90999606a8de41d408c9b3f"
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
