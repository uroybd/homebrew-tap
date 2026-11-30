class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-hook-0.9.3-aarch64-apple-darwin.tar.gz"
      sha256 "3e61ec6c917917e098c3eec2347b3f88c3df1c1c2b69e9dd0208c87c2ab48f69"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-hook-0.9.3-x86_64-apple-darwin.tar.gz"
      sha256 "a4bb4f981b9e65c9ec3fb51176bec30fab7554c47dfbb02becbb37363f95eed5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-hook-0.9.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59a4f3cdc476aa5b367412ef2b98057bb112c2ca4b7757eb3bb881d7c8c1c7a4"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.3/meghnaad-hook-0.9.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e72d0e0e5e1a4350087a382f94d284e6b7bf33e2ec353a327292b3a67306c195"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.3/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
