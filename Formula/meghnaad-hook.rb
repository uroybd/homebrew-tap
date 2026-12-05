class MeghnaadHook < Formula
  desc "Your Meghnaad Lua hooks script, as hooks for the real Taskwarrior task"
  homepage "https://github.com/uroybd/Meghnaad"
  version "0.9.12"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-hook-0.9.12-aarch64-apple-darwin.tar.gz"
      sha256 "dd1adccbf59910b66ba99bc984adf9afba6ce91bb2cb878d512cc83da567ee88"
    end
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-hook-0.9.12-x86_64-apple-darwin.tar.gz"
      sha256 "71a5224a029c3c0259b27ba15f206e2c5a4f239dd0a0e933237bf530c279ec25"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-hook-0.9.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f4f3cb354eb98517d4871cf89750e9de88b38d833b3ecc6b3c1ea4ec872ac14"
    end
    if Hardware::CPU.arm?
      url "https://github.com/uroybd/Meghnaad/releases/download/v0.9.12/meghnaad-hook-0.9.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3c010c7ad4b6dfff3a2762d01a22e838b253c86fd7e835b249094a226b82c7e"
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
      How it works: https://github.com/uroybd/Meghnaad/blob/v0.9.12/docs/using/hooks.md#the-same-script-with-the-real-task
    EOS
  end

  test do
    (testpath/"hooks.lua").write "function on_add(task) end"
    assert_match "defines on_add", shell_output("#{bin}/meghnaad-hook check #{testpath}/hooks.lua")
  end
end
