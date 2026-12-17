class Rjira < Formula
  desc "Keyboard-driven Jira Cloud TUI and CLI"
  homepage "https://github.com/aakara-dev/rjira"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.1.0/rjira-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "adad165a57693c590ac0e74f94d02ae8aa1f549746126deb313a90647d23364c"
    end
    on_intel do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.1.0/rjira-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ee8b1282a9127e27fdec79153ca71360e623c306983a79ea3dbcbd4b1d386fac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.1.0/rjira-v0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "441208ed216e8711a4c32baba395ab2ef8b1f22a712af7022bd9aa596550add7"
    end
    on_intel do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.1.0/rjira-v0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9a9362ddbb3fb0a3c071c766b29dfbfa077d623d22f7de1e5e2f3a0d3983dd68"
    end
  end

  def install
    bin.install "rjira"
    generate_completions_from_executable(bin/"rjira", "completions")
  end

  def caveats
    <<~EOS
      Set your Jira Cloud API token, then run the setup check:
        export RJIRA_API_TOKEN=...   # https://id.atlassian.com/manage-profile/security/api-tokens
        rjira init && rjira doctor
    EOS
  end

  test do
    assert_match "rjira #{version}", shell_output("#{bin}/rjira --version")
  end
end
