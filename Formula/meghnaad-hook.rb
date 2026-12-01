class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.8"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-hook-0.9.8-aarch64-apple-darwin.tar.gz"
      sha256 "31f0f746b028070d26b88b8aedb1549fc9b003790c949b5ab810a13f41e28e8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-hook-0.9.8-x86_64-apple-darwin.tar.gz"
      sha256 "3a9b551d3cc92957b55ff5faed4b9a2d722f392315871461fd2651fd751b3820"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-hook-0.9.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6321a44e27967b5c99f899c6d7d9607c42246583ad75a8dd828283f636d92bd0"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.8/meghnaad-hook-0.9.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5334f8013c1a2ae74878e57cdfb5a264f712e8fa4a13b9e56087db8ceb3f353"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.8/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
