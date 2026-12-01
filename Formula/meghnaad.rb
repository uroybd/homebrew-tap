class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.8"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-0.9.8-aarch64-apple-darwin.tar.gz"
      sha256 "daf070b42af2b23cb7a63273ee5de1c9cba5cc12786774e4aec81af92a0880c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-0.9.8-x86_64-apple-darwin.tar.gz"
      sha256 "9b7e465b88cd4f040281e34857e1ec05711bae31394961e096c47e16aa7149bf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-0.9.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "098a7b1f3615c3bdb87fdb68a6f67076d9e9c6f64af2fafdca8affa7841e7741"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-0.9.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ba1e041793750cd712251ca989035a779b4aacce6a886915e88c8f6b44b3bc9"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.8/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
