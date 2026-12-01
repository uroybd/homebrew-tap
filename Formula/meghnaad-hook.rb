class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-hook-0.9.6-aarch64-apple-darwin.tar.gz"
      sha256 "af9495194365d3611315f5ebd6dab20ec3a3461889dba9d166333637425662ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-hook-0.9.6-x86_64-apple-darwin.tar.gz"
      sha256 "d5c3f2fc9422a117ad8710d4b1401ca1b1e515067284f929e89e5a3c261854ce"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-hook-0.9.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6d34dfc2dfc1ac400ddaed30edee5ec1ed3ff1ed6207a7ab0824d4deb5891f18"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.6/meghnaad-hook-0.9.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d5a26e165a88df33765c61e50a3f820f68ec38c9f0e991d15446e5df8a1378ce"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.6/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
