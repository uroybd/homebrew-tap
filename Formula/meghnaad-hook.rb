class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-hook-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "e894f2e89902c7d00c2c14cece21dd7d2af9d7459cfd0f5d418522078bcfbb8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-hook-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "220c295c8fc6a7615a3cbe3d2caddfc1a7dfaa931480aa211a64b9d33bd6675e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-hook-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1c695d17624c0ed1cea433cf5d6021579a714c36999b4147b20c266dc8792f2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.1/meghnaad-hook-0.9.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8d4ea3780528abdb2a05835cd36ed5e03a8d62ea0bce58873f48c4c4c26525c8"
    end
  end

  def install
    bin.install "meghnaad-hook"
  end

  def caveats
    <<~EOS
      Point task at your script, once (and again when it defines a hook it did not before):
        meghnaad-hook check ~/hooks.lua
        meghnaad-hook install ~/hooks.lua
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.1/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
