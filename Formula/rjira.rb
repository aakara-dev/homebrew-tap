class Rjira < Formula
  desc "Keyboard-driven Jira TUI and CLI for Cloud and Data Center"
  homepage "https://github.com/aakara-dev/rjira"
  version "0.2.0"
  license "MIT"

  # Apple Silicon only; no Intel Mac build is released.
  on_macos do
    url "https://github.com/aakara-dev/rjira/releases/download/v0.2.0/rjira-v0.2.0-aarch64-apple-darwin.tar.gz"
    sha256 "4a27701c98eccb1bec3d21d31afeb44a38f0d51dc696cea59adc00e9d4dc196b"
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.2.0/rjira-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "012a5afc56f1e7410a3b4850dcaeb87dc9d39304b4860551481f4b6a58535703"
    end
    on_intel do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.2.0/rjira-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "faa97ad0b82af1960bf9775946205c77694b7c39e2ed2ace51881c9d0bd3547d"
    end
  end

  def install
    bin.install "rjira"
    generate_completions_from_executable(bin/"rjira", "completions")
  end

  def caveats
    <<~EOS
      Set your Jira API token (or Data Center personal access token), then run the setup check:
        export RJIRA_API_TOKEN=...   # https://id.atlassian.com/manage-profile/security/api-tokens
        rjira init && rjira doctor
    EOS
  end

  test do
    assert_match "rjira #{version}", shell_output("#{bin}/rjira --version")
  end
end
