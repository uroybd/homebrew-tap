class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.11"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-0.9.11-aarch64-apple-darwin.tar.gz"
      sha256 "afa9005ad935d6b8012094b06cc071d9e05b2256980bcdad39bbcbda412fa1fe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-0.9.11-x86_64-apple-darwin.tar.gz"
      sha256 "514971972dddd6e03afd83445890825f3443896cfec815f6b73ba044bd989eaf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-0.9.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47afb8720d3c382e5658a59fd00b3580f5cb63906eea9e5fe485617f5c6ce341"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-0.9.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "604c134965c2aebb471b88dea981cbbd2b0a19cc5735310d8838a1205a245226"
    end
  end

  def install
    bin.install "meghnaad"
    bin.install_symlink "meghnaad" => "meghnaad-tui"
  end

  def caveats
    <<~EOS
      Run meghnaad: it works on the tasks task reads. Its task commands are kept in
      settings.json in $MEGHNAAD_CONFIG_DIR, else ~/.config/meghnaad.
      meghnaad-tui, its old name, still runs it for now.
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.11/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
