class Rtask < Formula
  desc "Fast local terminal task list with Markdown notes (CLI + TUI)"
  homepage "https://github.com/aakara-dev/rtask"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.2.0/rtask-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "86b9b93d0255ca34753d613faf9daaf9b0727f3a9056c56bc7e89f5c40f81d76"
    end
    on_intel do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.2.0/rtask-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "4ed596a7cd8e78bca47a42ce1f46ebc8524beefc551f62c5389612fde47dbceb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.2.0/rtask-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d12391d6b6bea8a31b63155405d80a784e12ce9f0f19ca4fa45392b1ee46fe76"
    end
    on_intel do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.2.0/rtask-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7b44283bacfd90b043bf0ffacf9187ef490d8b5ad293ed2c4b4c505ccdc02c54"
    end
  end

  def install
    bin.install "rtask"
  end

  def caveats
    <<~EOS
      Tasks are stored in ~/.local/share/rtask/.
      For the shell shortcuts (ta, tl, tm, tn, tu), add this to ~/.zshrc:
        eval "$(rtask init zsh)"
    EOS
  end

  test do
    assert_match "rtask #{version}", shell_output("#{bin}/rtask --version")
    ENV["HOME"] = testpath
    system bin/"rtask", "add", "brew test task"
    assert_match "brew test task", shell_output("#{bin}/rtask list --json")
  end
end
