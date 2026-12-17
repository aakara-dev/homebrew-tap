class Rjira < Formula
  desc "Keyboard-driven Jira TUI and CLI for Cloud and Data Center"
  homepage "https://github.com/aakara-dev/rjira"
  version "0.3.0"
  license "MIT"

  # Apple Silicon only; no Intel Mac build is released.
  on_macos do
    url "https://github.com/aakara-dev/rjira/releases/download/v0.3.0/rjira-v0.3.0-aarch64-apple-darwin.tar.gz"
    sha256 "3d4046f50caab4635103759fe6cd69e7c753601b99d44ed8ba8dd81770b111b3"
  end

  on_linux do
    on_arm do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.3.0/rjira-v0.3.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b9d4d0ce5e6076f87443052c2de5c843d8abd17a76b819b6dbbd479ea5d17c2"
    end
    on_intel do
      url "https://github.com/aakara-dev/rjira/releases/download/v0.3.0/rjira-v0.3.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7cdf49c508e91b1bdc37ae2c11caad2dab1f59ecf40ed1d6edc37c92ec9bb140"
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
