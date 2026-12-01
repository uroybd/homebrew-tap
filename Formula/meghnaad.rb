class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.7"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-0.9.7-aarch64-apple-darwin.tar.gz"
      sha256 "79bc0bcc92e60f5a1e2c24aa39f1dacfa076c62e76d9d314421b6edadbff644a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-0.9.7-x86_64-apple-darwin.tar.gz"
      sha256 "cf1bd09a2d28438ef47b2b8029739c2e18b09cd401a3837b929fd8ff5a838f8b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-0.9.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4cb3f8ebeb59b65b18bb2804708bc635a0e05c1566be1dff55fb978b19a8056a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-0.9.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5d4aadca0093e53126ea5bd94ec0fa43101eb5a97a0760be560910e9c17afdf"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.7/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
