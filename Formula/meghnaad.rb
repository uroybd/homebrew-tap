class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.4"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "493b268ff2965f5997f640004955153ce226b773b0f5dd95d1031c3147e19d39"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "f6e2a9c853310191180324bf15f1ddbb2046d6f55001a90e8f88c8cc78d57ee0"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-0.9.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "84375f1a10fbdb827129d877e3e636dbc5726c246d10312741decf55f8a0ca8b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-0.9.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "725751c675088f8839edc346afd5a1deeabe846135c9c216e9191d1cf595a97b"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.4/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
