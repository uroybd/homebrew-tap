class Dotr < Formula
  desc "A dotfiles manager that is as dear as a daughter"
  homepage "https://github.com/uroybd/DotR"
  version "2.6.0"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/DotR/releases/download/v2.6.0/dotr-aarch64-apple-darwin.tar.gz"
      sha256 "6dccd17423b76825700d51eb4edb5de3b82dfa7a213973e6b9a3a9b12ff35ec9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/DotR/releases/download/v2.6.0/dotr-x86_64-apple-darwin.tar.gz"
      sha256 "4d2722cf09bc96b401fec8a4b067f23f243a364c5f35f6eed3c3a19477ce5dc1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/DotR/releases/download/v2.6.0/dotr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "68d534a63fcf6814bb9ae1b26ee8e345e61874c78d1ab325236fd3fe8fbbfe4c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/DotR/releases/download/v2.6.0/dotr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8e946bbf0d865737b370baeb2c3054f49eb90f14dab27d026cb385a7c7bad9f1"
    end
  end

  def install
    bin.install "dotr"
    man1.install Dir["*.1"]
  end

  test do
    system "#{bin}/dotr", "--help"
  end
end
