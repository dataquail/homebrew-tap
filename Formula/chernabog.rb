# Written by dataquail/chernabog's release workflow (scripts/homebrew-formula.ts).
# Edits here are overwritten by the next release.
class Chernabog < Formula
  desc "Runs coding agents on schedules you set, across your repos"
  homepage "https://github.com/dataquail/chernabog"
  license "MIT"

  depends_on "gh"

  on_macos do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.3/chernabog-v0.20.3-darwin-arm64.tar.gz"
      sha256 "52a2f711dc009ad4b6f453f9b0d4c17e218ce3e31623e2929e84f2f21906038d"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.3/chernabog-v0.20.3-darwin-x64.tar.gz"
      sha256 "aae68cfb977feeffeb3e19d2bd6c42320c387f763f2edfff42b3d4d7927a3837"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.3/chernabog-v0.20.3-linux-arm64.tar.gz"
      sha256 "9002253a010029603aa93d7fd90fbd060a896b5da692435999cef5ddcd696f9b"
    end
    on_intel do
      url "https://github.com/dataquail/chernabog/releases/download/v0.20.3/chernabog-v0.20.3-linux-x64.tar.gz"
      sha256 "437f19d291e391b6b447c02d63baad02bd5ab1ab6320904d11825c4670ff7ef6"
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
