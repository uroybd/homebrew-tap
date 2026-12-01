class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.7"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-hook-0.9.7-aarch64-apple-darwin.tar.gz"
      sha256 "26bd92a9c0f3342bf6f0300243e2a928c0b424b8ce2f69fa01f63134274ca5c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-hook-0.9.7-x86_64-apple-darwin.tar.gz"
      sha256 "6da2c78f8ddd6e871767ed3f9e80eb4d3592d153708284c4fb4136606cd3b74e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-hook-0.9.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b4ed676704a457a163bdcd411b1d073ef52da99bf3b7c19f8855a46fd8c951bd"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.7/meghnaad-hook-0.9.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "729f21446bc50b5524986d5e33fdebb48e18c4876ad7fd5f1386720d15167160"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.7/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
