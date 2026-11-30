class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.3"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "5390802c20ce1e15e4c38299719b602f4f64d9a965fd91c7efb95e1187ec2942"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "31f5a5d6f422cf63a95d4481a312c9040fd580430a5a9d76eebc259690987f55"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf02db05691a985fe355abb443ed866dca4c88d212d78a6d423d922a110d3e28"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b9b7dc19b9e535d2886ba0327978be8263527cba79e186e1edc2c36aa9e73bff"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.3/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
