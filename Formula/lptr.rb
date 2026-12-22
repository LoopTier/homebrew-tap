# The Homebrew formula of lptr.
#
# The release workflow writes the version and the SHA-256 value of each
# archive into this template with packaging/release/render.sh. The result
# goes into the tap as Formula/lptr.rb. Each archive holds one top folder
# with the name of the archive. lptr, lptr.1, and the folder completions
# are in it.
#
# The archive of each system and processor sits in an on_macos or on_linux
# block, with an on_arm or on_intel block inside. Homebrew reads each block
# for each platform, so "brew fetch --all-platforms" gets all four archives.
#
# The formula has no service block and runs no step after the install. The
# sandbox of Homebrew denies a write below the home in such a step, so the
# caveat text gives the commands of the Service to the person.
class Lptr < Formula
  desc "Cross-platform, decentralized device connection and remote control tool"
  homepage "https://github.com/LoopTier/looptier"
  version "0.1.0-rc.5"
  on_macos do
    on_arm do
      url "https://github.com/LoopTier/looptier/releases/download/v0.1.0-rc.5/lptr-0.1.0-rc.5-macos-aarch64.tar.gz"
      sha256 "601a291bf49a0e06b0963ec8049c41a3c80fdff23e0c2097d004dd8c9af10f3b"
    end
    on_intel do
      url "https://github.com/LoopTier/looptier/releases/download/v0.1.0-rc.5/lptr-0.1.0-rc.5-macos-x86_64.tar.gz"
      sha256 "2ee41477935ced2690a1937a9376e23d71ebbad7157578ef7c248ef0f966628c"
    end
  end
  on_linux do
    on_arm do
      # A 32-bit ARM system also takes the block on_arm. No archive of this
      # formula runs there.
      if Hardware::CPU.is_64_bit?
        url "https://github.com/LoopTier/looptier/releases/download/v0.1.0-rc.5/lptr-0.1.0-rc.5-linux-aarch64.tar.gz"
        sha256 "65bb0297fd39bc782e9563547ddf3fb990ccc975e8cb8659e1601ef229fadff1"
      end
    end
    on_intel do
      url "https://github.com/LoopTier/looptier/releases/download/v0.1.0-rc.5/lptr-0.1.0-rc.5-linux-x86_64.tar.gz"
      sha256 "a59a5c1217455835ca08f4c8c47399b3b40fedbba24b359d7b6e4806f478c05f"
    end
  end
  license "Apache-2.0"

  def install
    bin.install "lptr"
    bash_completion.install "completions/lptr.bash"
    zsh_completion.install "completions/_lptr"
    fish_completion.install "completions/lptr.fish"
    man1.install "lptr.1"
  end

  def caveats
    <<~EOS
      Homebrew does not start or move the lptr Service.
      After the first install, run:
        lptr service install
      After each upgrade, run this command. It moves the Service to the new build:
        lptr service upgrade
      Before you run "brew uninstall lptr", run:
        lptr service uninstall
    EOS
  end

  test do
    assert_match "lptr 0.1.0-rc.5+", shell_output("#{bin}/lptr --version")
  end
end
