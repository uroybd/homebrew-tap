class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-hook-0.9.5-aarch64-apple-darwin.tar.gz"
      sha256 "1556a1a05557d48c7b03ee43e717324d9d647bf500008c2d836a3758c672401e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-hook-0.9.5-x86_64-apple-darwin.tar.gz"
      sha256 "292749239854c100a4fb330f14bc2a8ec37ba54b67f655844c788d4213042aeb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-hook-0.9.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7386ff2e4902c78529bebb4c366f538565e6b3c96350e7322c692f294b5c52dc"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.5/meghnaad-hook-0.9.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "85535b47ee4a5abfc54a1971cd574309da3c6b8ec8b37af974ffedfa148f7ade"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.5/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
