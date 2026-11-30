class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-hook-0.9.4-aarch64-apple-darwin.tar.gz"
      sha256 "cc3b51a4791230dc36e69cf690a16bddf724aa234fc7c882825b128fec09d076"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-hook-0.9.4-x86_64-apple-darwin.tar.gz"
      sha256 "82f2470a4b7a1f16ff3ecb7b8d58524fb0bc4aa22340fd4516df84455d6d8d2e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-hook-0.9.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0ff9684264927a6d69a9f6f6a6d4bc05433f56a52f54bb136f2a92172ca061c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.4/meghnaad-hook-0.9.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fdd156fb6c8219b5dcc9f2d26a9effd253f53738e1d0483d7957958ddf94fe28"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.4/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
