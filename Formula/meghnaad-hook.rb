class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-hook-0.9.2-aarch64-apple-darwin.tar.gz"
      sha256 "fac0c26d38a547f3678b0ae82aa6957c1ede085d3dcf41f0719e88d91caa6926"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-hook-0.9.2-x86_64-apple-darwin.tar.gz"
      sha256 "fdfa2258a5f0c21705cb19d4545b307fa3ddf0d3ad4587d5715e94be3a5e5488"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-hook-0.9.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7db3005c55f249b7ea2abb36d029992592655e4eec78adbbf472d9c97119d040"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.2/meghnaad-hook-0.9.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb0b51e5e41ad68b6df896a6fe6e52dfa643abc86369282eacf8c67e4c11c0df"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.2/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
