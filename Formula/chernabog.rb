# Written by dataquail/chernabog's release workflow (scripts/homebrew-formula.ts).
# Edits here are overwritten by the next release.
class Chernabog < Formula
  desc "Runs coding agents on schedules you set, across your repos"
  homepage "https://github.com/dataquail/chernabog"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.0/chernabog-v0.20.0-darwin-arm64.tar.gz"
      sha256 "0df32c27851bf2f047a9aaa21b5572c8ca1ed0b50d2e2d7d8e60a7ec52e4f602"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.0/chernabog-v0.20.0-darwin-x64.tar.gz"
      sha256 "37b44f518c5a777d88c617a7e136b3872ed393f35ba45cbaf50fe1aac42f11eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.0/chernabog-v0.20.0-linux-arm64.tar.gz"
      sha256 "216b1d9bf3cb62ae5d9df2bf09aed2185b4402c0cb423afde282f2cc2a976d86"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.0/chernabog-v0.20.0-linux-x64.tar.gz"
      sha256 "0e8b19cdecee3f804f9351ec11ef962af7f2abda561d102124b2d1206c05cb12"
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
