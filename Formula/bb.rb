class Bb < Formula
  desc "A CLI for Bitbucket Data Center"
  homepage "https://github.com/vriesdemichael/bitbucket-data-center-cli"
  version "6.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.2.0/bb_6.2.0_darwin_arm64_noupdate.tar.gz"
      sha256 "d6541d85bec4eeb5465d93d2aeb36f7099121777d69132c894996593e0c04c90"
    end
    on_intel do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.2.0/bb_6.2.0_darwin_amd64_noupdate.tar.gz"
      sha256 "0e10259143256151e84ccfa09cc028474980be6fef58f7fb62a212b9b8522ebf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.2.0/bb_6.2.0_linux_arm64_noupdate.tar.gz"
      sha256 "c8392943ff13d5c38dd5f001f322754d01946115052724348b55b849d3a26966"
    end
    on_intel do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.2.0/bb_6.2.0_linux_amd64_noupdate.tar.gz"
      sha256 "9772fc0cd66fb5cfd0bdd3ed306fbc59d270bf5d4b81c9561b3636c3fb8f2d54"
    end
  end

  def install
    bin.install "bb"
    generate_completions_from_executable(bin/"bb", shell_parameter_format: :cobra)
  end

  def caveats
    <<~EOS
      Completion for bash, zsh and fish is installed with Homebrew's other
      completions. Each user sets up the rest:
        bb ai skill install --global               the agent skill, for coding agents
        bb completion install --shell powershell   completion in PowerShell (pwsh)
      Run the skill install again after an upgrade, so the skill matches this bb.
    EOS
  end

  test do
    system "#{bin}/bb", "--version"
  end
end
