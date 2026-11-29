# Written by dataquail/chernabog's release workflow (scripts/homebrew-formula.ts).
# Edits here are overwritten by the next release.
class Chernabog < Formula
  desc "Runs coding agents on schedules you set, across your repos"
  homepage "https://github.com/dataquail/chernabog"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.0/chernabog-v0.19.0-darwin-arm64.tar.gz"
      sha256 "3f3567e20e0ee576f1ed7be771f342c06c7d772967aec2dca829b7769bc4f078"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.0/chernabog-v0.19.0-darwin-x64.tar.gz"
      sha256 "7466d7c8d40810bea4642ce2af3c2ca5a62c2457d3e1bab86853056a62b9a359"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.0/chernabog-v0.19.0-linux-arm64.tar.gz"
      sha256 "1fb13b9db6da7ea4e8c3c6bef9831048157dc07343a7e4068eb6776ca491c8b2"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.19.0/chernabog-v0.19.0-linux-x64.tar.gz"
      sha256 "b2228286c125a6c8ddd3d482984625ccb309f5fae0255da670f44b419d3e3d7a"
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
