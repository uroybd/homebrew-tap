class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.10"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-0.9.10-aarch64-apple-darwin.tar.gz"
      sha256 "31f7fe82852bee8619ba24d3f0bfaec6a5850284bdd4fe955bce675910d55392"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-0.9.10-x86_64-apple-darwin.tar.gz"
      sha256 "a11d62d6a52721f577e2a45d596d05847b051d5fdfbbf88bd9aeef3900854e91"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-0.9.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "298c7043c9f6f72a271b4258fc3eda1e3096ae0bf863cc0773e24440889e16b1"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-0.9.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ebb4cdce4b51dfbcc9a54a78411076eadbef447d3a5ccff126af6425ddf534b7"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.10/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
