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
  homepage "https://github.com/LoopTier/looptier-core"
  version "0.1.0-rc.6"
  on_macos do
    on_arm do
      url "https://github.com/LoopTier/looptier-core/releases/download/v0.1.0-rc.6/lptr-0.1.0-rc.6-macos-aarch64.tar.gz"
      sha256 "4b6e0c1f6309c9fe1c0fd2c2857063f755a44345422475932290717ed2b36c4f"
    end
    on_intel do
      url "https://github.com/LoopTier/looptier-core/releases/download/v0.1.0-rc.6/lptr-0.1.0-rc.6-macos-x86_64.tar.gz"
      sha256 "eadc91386e123a1af627ae705e7e004e28ad21dfac3ae4de1c048d9bb4f5a06a"
    end
  end
  on_linux do
    on_arm do
      # A 32-bit ARM system also takes the block on_arm. No archive of this
      # formula runs there.
      if Hardware::CPU.is_64_bit?
        url "https://github.com/LoopTier/looptier-core/releases/download/v0.1.0-rc.6/lptr-0.1.0-rc.6-linux-aarch64.tar.gz"
        sha256 "87e5ed5f89356961fcad28f2951252514284a05332ff29603ec7a674235b64a4"
      end
    end
    on_intel do
      url "https://github.com/LoopTier/looptier-core/releases/download/v0.1.0-rc.6/lptr-0.1.0-rc.6-linux-x86_64.tar.gz"
      sha256 "a0ab9ce521a57497a2a24ce28a66c5e8cf4d978a2711dc024c7165ae50018258"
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
    assert_match "lptr 0.1.0-rc.6+", shell_output("#{bin}/lptr --version")
  end
end
