# Written by dataquail/chernabog's release workflow (scripts/homebrew-formula.ts).
# Edits here are overwritten by the next release.
class Chernabog < Formula
  desc "Runs coding agents on schedules you set, across your repos"
  homepage "https://github.com/dataquail/chernabog"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.1/chernabog-v0.19.1-darwin-arm64.tar.gz"
      sha256 "fb4d45244c5b1dbce01478cd0c61d06ac755cdb38e6d2e754332fb783d85e95d"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.1/chernabog-v0.19.1-darwin-x64.tar.gz"
      sha256 "2c1edac42bb9c9ecc729e30d306797fe3ab1bcbe062459ccbad7d45b21c8d2e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.1/chernabog-v0.19.1-linux-arm64.tar.gz"
      sha256 "f2ec79dee55accf9205554f477c301ad59dcf2e628a69ff02f65fd33ef6ecb0b"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.1/chernabog-v0.19.1-linux-x64.tar.gz"
      sha256 "b8c767bda47663fdf376feae03b61799eee1d4c639e4dd994adb918ec02ea7e0"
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
