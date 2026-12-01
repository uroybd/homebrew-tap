class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.9"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-0.9.9-aarch64-apple-darwin.tar.gz"
      sha256 "de46c966b83bd91250e238db8eb314eb236f5b34db38ecb1259a6f010f763f9c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-0.9.9-x86_64-apple-darwin.tar.gz"
      sha256 "be5577a413e5c0539d48729f7c6dec977b8aa05675d80e898a74331165ab0f7f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-0.9.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5065134226df54c9f387d2ddb43231d78b62420d28d15d7a416d27baa4786e75"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-0.9.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5ab07862215db6aaed906c02b1dc4bb65962917fdb07e3eae1b99a712e9fd1e9"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.9/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
