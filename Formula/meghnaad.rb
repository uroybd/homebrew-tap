class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.1"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "b6750df37ea26433ba15cbb4f3c2fe84c37a7122e97d1fcb47355749282b005a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "72ca83c94934c3324582dd9c7d0b5b52ed03e80186b66d1242b32e0ef9462295"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1e1f55fe24852653efca6646973e8b82db0486eea5282f56f37d900d0554e4c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "15c02467ec44ef2c28693d7f4d5fbdf7e0fe32924b38bd275fab52659f5a6426"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.1/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
