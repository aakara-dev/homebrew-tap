class Rdots < Formula
  desc "Install and customise your dotfiles checkout from any directory"
  homepage "https://github.com/aakara-dev/rdots"

  on_macos do
    on_arm do
      url "https://github.com/aakara-dev/rdots/releases/download/v0.1.0/rdots-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "e9d8fb86556fe80f0dab292e1e22fa8c970c2cd05d8e6e2429a70a58eeae2b6d"
    end
    on_intel do
      url "https://github.com/aakara-dev/rdots/releases/download/v0.1.0/rdots-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "d0d365e94e7531396c73ce5a2d211a8da90e292030f1127a0135f1e593919715"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rdots/releases/download/v0.1.0/rdots-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e70d8eebe6cb431b48f86bd875709ff7ab86354719601c62a52195f3c1fc8e9"
    end
    on_intel do
      url "https://github.com/aakara-dev/rdots/releases/download/v0.1.0/rdots-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9fc36c6abd769abd4842c5fd7448d292dbd5f77f715a082e7fb4daf4e5cde2cf"
    end
  end

  def install
    bin.install "rdots"
  end

  def caveats
    <<~EOS
      Set up your dotfiles (asks which folder to use):
        rdots init
      Then install packages, symlinks and macOS defaults:
        rdots install
    EOS
  end

  test do
    assert_match "rdots #{version}", shell_output("#{bin}/rdots --version")
    ENV["HOME"] = testpath
    ENV.delete("DOTFILES")
    assert_match "rdots init", shell_output("#{bin}/rdots doctor 2>&1", 1)
  end
end
