class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.5"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-0.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "73602ef3e31b24b74010f93030c20dd8edcfee31f591b0ef4be3cb33cbf67f49"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-0.9.5-x86_64-apple-darwin.tar.gz"
      sha256 "e94f5285d16871775a6faa4dd77b987f67b6e29496890d0fb536d60d6ebb173a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-0.9.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "91734db8ca2915be6353b0679414f48170b290183b99b9a5f06cc1a7e959ff1f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-0.9.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f513d605cdd0d0fd80a2b145931c7394fd3a071d1e1a4f189581d476d36713a"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.5/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
