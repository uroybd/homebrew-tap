class Meghnaad < Formula
  desc "Meghnaad in the terminal: a TUI around the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.2"
  license "MIT"

  depends_on "task"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "fa2d8a97521f7be270f5d1587fcc0d843693a73f751eafcfc9059417bf8eb772"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "b4171a844faac49dd8ced2bb8d716bdd7652a0507bd421cc71fb62d50707d9ee"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f016ff7b2ade917bc6977901e6270ce2fd4448a5214869809d23fbc5cfe1a188"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2341b665b5d9d7b20fc21205dc683d2409c9359b56472b5914290927aad32693"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.2/docs/terminal.md
    EOS
  end

  test do
    assert_match "Taskwarrior", shell_output("#{bin}/meghnaad --help")
  end
end
