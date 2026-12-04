# Written by dataquail/chernabog's release workflow (scripts/homebrew-formula.ts).
# Edits here are overwritten by the next release.
class Chernabog < Formula
  desc "Runs coding agents on schedules you set, across your repos"
  homepage "https://github.com/dataquail/chernabog"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.1/chernabog-v0.20.1-darwin-arm64.tar.gz"
      sha256 "3ade763e5fc9dfd51f9bc6e82f4b5dcb2d70bd24af999cd6ce53682b6eecbe7a"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.1/chernabog-v0.20.1-darwin-x64.tar.gz"
      sha256 "a1a9ddcd3421b2db0895a9319e03e0f255052928b917036b6e2cd560773948c2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.1/chernabog-v0.20.1-linux-arm64.tar.gz"
      sha256 "e739846aeb8937e2a44fd3393c7ea4d2465babf50e3cbbfd4312697029799be8"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.1/chernabog-v0.20.1-linux-x64.tar.gz"
      sha256 "392d47aa3f62953606a063f5cc2c6dfadf93352144b3a61809b0447b5d0b6738"
    end
  end

  def install
    bin.install "chernabog"
  end

  def caveats
    <<~EOS
      Register the daemon with launchd or systemd, then check the setup:
        chernabog install
        chernabog doctor

      After `brew upgrade chernabog`, restart the daemon on the new version:
        chernabog stop && chernabog start
    EOS
  end

  test do
    assert_match "chernabog v#{version}", shell_output("#{bin}/chernabog --version")
  end
end
