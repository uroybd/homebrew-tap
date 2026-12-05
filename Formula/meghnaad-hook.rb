class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.11"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-hook-0.9.11-aarch64-apple-darwin.tar.gz"
      sha256 "15f999fdd1c039a3900b42e9d2149d19144e1712d332576ec50020bb9c5e37c7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-hook-0.9.11-x86_64-apple-darwin.tar.gz"
      sha256 "e8e7b9590786845131c0e7f7b9ea6987f6adb393d1a6476a960cba40f65fb25c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-hook-0.9.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2f899ec3787aaf60d3c18342261bcee4749cba0a5f8158f0f26512ef073afbb"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.11/meghnaad-hook-0.9.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5687b748c4bc37d75ae7e4c42c02302ab9aea2cea57d341bef762b912b46d2ff"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.11/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
