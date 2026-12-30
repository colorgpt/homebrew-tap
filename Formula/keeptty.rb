class Keeptty < Formula
  desc "Terminal multiplexer for coding agents, with tmux's keys and undo"
  homepage "https://www.colorgpt.io/keeptty"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.0/keeptty-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "7a663af15ea4dba6fe9979f5814c0f3425474c7f4fae96ffabe8bbce922d3aaa"
    end
    on_intel do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.0/keeptty-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "5446aa1c599721297c77c349c6682ce49e8633e1bf2e8aa2b8ed5f5a49e46d68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.0/keeptty-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c171a6c80c2b31985178e44efead57af6b326798a868c090ec72b73b51cb5535"
    end
    on_intel do
      url "https://github.com/colorgpt/keeptty/releases/download/v0.4.0/keeptty-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b11927b38b401afda334ea6bef414ca7f27811a520375ac058616a234d99078"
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
