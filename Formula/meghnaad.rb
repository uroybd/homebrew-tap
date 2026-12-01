class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.6"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-0.9.6-aarch64-apple-darwin.tar.gz"
      sha256 "0be89dfc9ead1476a5f3f102468b5bce0b300a718b0d8e90537b6b11d42c0161"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-0.9.6-x86_64-apple-darwin.tar.gz"
      sha256 "4af79e3496500592dc09a0efb5baf080f14807008d7c52781f6e1ab3a1bb7c22"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-0.9.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9165167670e376f10b5eb2937dfb0f012fd3afa7c51e0fd416e823eb5616c952"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-0.9.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "94333864ca0b3d6be7b8f570a87f465417daca2e2347c879edec9e84cd8cfa14"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.6/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
