class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.10"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-hook-0.9.10-aarch64-apple-darwin.tar.gz"
      sha256 "7accb15b1413e8a2d7bf9c08498cb8af65eed225694b07661732ac5ae1c6fb71"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-hook-0.9.10-x86_64-apple-darwin.tar.gz"
      sha256 "55ece6749775ea762bcefbd39d3a6d95d6a5b04dade53ee416334006e496379d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-hook-0.9.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "82f872b9c1d63d41ff87827ed2488188d4acb336ebc052ca99000915f3c2bddf"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.10/meghnaad-hook-0.9.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46ee630beca119dcc6c7b91f91fb547a41c1894353ed83ef1f1ddc518ccaf212"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.10/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
