class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.12"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-0.9.12-aarch64-apple-darwin.tar.gz"
      sha256 "fa23ee82ef50fa435e2da95a6804c69c6db3c14597be716b8c95d7f9487e858f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-0.9.12-x86_64-apple-darwin.tar.gz"
      sha256 "ea4ad8de40caa7d8d71bbdee15a87fe9fa37bb42c99e167f1e05b77fb87fc166"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-0.9.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6285d2f11c7eb59fcc8e5d2bf57fc07238648d1d1efbe323edf480c819becd9a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-0.9.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d74cdbc3bc3eb3a3bd05043f74d05e0628f0f67fd10059d1c7515301a6344df1"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.12/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
