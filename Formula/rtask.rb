class Rtask < Formula
  desc "Fast local terminal task list with Markdown notes (CLI + TUI)"
  homepage "https://github.com/aakara-dev/rtask"

  on_macos do
    on_arm do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.3.0/rtask-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "c54b51156eca320bddb60aeadf807eee998e2dabdae5bd334d8b3806686d326b"
    end
    on_intel do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.3.0/rtask-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "ddc1817a176ebaf4ba5c9111a28e68f3c9060333b9f6243dfad84503c41a9c0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.3.0/rtask-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dbc0d85acdb2efdf794a302ce65d5899cc9ed5937bcdbd98ef29b9f47ecfda70"
    end
    on_intel do
      url "https://github.com/aakara-dev/rtask/releases/download/v0.3.0/rtask-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df484de3bdaf5f0958d8af354c9bdd9a008347f4141ed67c17cfda21af7295fc"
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
