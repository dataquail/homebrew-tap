# Written by dataquail/chernabog's release workflow (scripts/homebrew-formula.ts).
# Edits here are overwritten by the next release.
class Chernabog < Formula
  desc "Runs coding agents on schedules you set, across your repos"
  homepage "https://github.com/dataquail/chernabog"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.2/chernabog-v0.20.2-darwin-arm64.tar.gz"
      sha256 "13e9dc5b1c0aabda736e089d9b532a6f915148480c3c844155511802eb1e49c4"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.2/chernabog-v0.20.2-darwin-x64.tar.gz"
      sha256 "142109ac56c4a3a18984016e2643b1e287866a71c7b1e69a0f035b219af7751e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.2/chernabog-v0.20.2-linux-arm64.tar.gz"
      sha256 "8a7bae6f962adb52baecc1420751d687bf8bc769d26d30a77f6f08dd005b2c62"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.2/chernabog-v0.20.2-linux-x64.tar.gz"
      sha256 "5ab53f9598434e8754c485717b187ba7eaf538f041cf91ec8660e5388e13152b"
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
