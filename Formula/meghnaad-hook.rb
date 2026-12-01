class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.9"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-hook-0.9.9-aarch64-apple-darwin.tar.gz"
      sha256 "018b20dd79eff910a4156aac725f1866ce242905150d2128ba0139ae219793cc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-hook-0.9.9-x86_64-apple-darwin.tar.gz"
      sha256 "3952c8f49db5f29697316d07e1ebecb502260ce80ceea4f26c009b4bdc353f66"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-hook-0.9.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9746661ee8df2b5d209b831bd10f3b55d6ff5792f9d0c78e7bd71f44defd451a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.9/meghnaad-hook-0.9.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ae2e9b73f02437a99533d4db3ccdf4b8f9e7ae59c5b9adcc7e706c425a4da034"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.9/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
