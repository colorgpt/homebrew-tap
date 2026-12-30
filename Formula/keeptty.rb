class Keeptty < Formula
  desc "Terminal multiplexer for coding agents, with tmux's keys and undo"
  homepage "https://www.colorgpt.io/keeptty"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.1/keeptty-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "9466bd2e9b4ad9a3c1144f11eb9e96b69ff1ea2854def7f706b39fbeceb5209f"
    end
    on_intel do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.1/keeptty-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "3bb9849e1baa12e530e9086fbfa4ed4b95885ffa1b190f3560f8c79f5cf95c01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.1/keeptty-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c7d4326807d40791b9ff22dc602d36e5fd9cf1eba1738b937c899a859fbc52c"
    end
    on_intel do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.1/keeptty-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49225d5413bb9960b4e16988a963aa5cb17ff563becb55cc7f3b6f001e92c28c"
    end
  end

  def install
    bin.install "keeptty"
  end

  def caveats
    <<~EOS
      Start it:
        keeptty
      Or only undo, for Claude Code in any terminal:
        keeptty undo on

      Was keeptty running while brew updated it? This moves your sessions to the
      new version, and nothing in them stops:
        keeptty upgrade
    EOS
  end

  test do
    assert_match "keeptty #{version}", shell_output("#{bin}/keeptty --version")
  end
end
