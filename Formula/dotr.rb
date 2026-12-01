class Dotr < Formula
  desc "A dotfiles manager that is as dear as a daughter"
  homepage "https://github.com/uroybd/DotR"
  version "2.7.0"
  
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/DotR/releases/download/v2.7.0/dotr-aarch64-apple-darwin.tar.gz"
      sha256 "602d9524a3f214be6e1e7c0f4b413954c3c217ef354aef46e43d591c92d1944d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/DotR/releases/download/v2.7.0/dotr-x86_64-apple-darwin.tar.gz"
      sha256 "befe700afb72d4989eeaa4e7dcb7d20e7df81ca2412cc7f6a1f97642f5d69bb1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/DotR/releases/download/v2.7.0/dotr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36483b2db1fbc03d4bfc559f580e2a83fda2d6336081b819b6a2dcf74cbaf36c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/DotR/releases/download/v2.7.0/dotr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "62ae28f06eaa06daea19e780a8634003060086e12f34088951110622495985c5"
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
