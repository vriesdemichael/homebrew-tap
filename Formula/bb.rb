class Bb < Formula
  desc "A CLI for Bitbucket Data Center"
  homepage "https://github.com/vriesdemichael/bitbucket-data-center-cli"
  version "6.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.3.0/bb_6.3.0_darwin_arm64_noupdate.tar.gz"
      sha256 "84dc8f1c409b1d32273ff6bcc4a1cf028b83e73311be8a82f87f6ee6cd1e750b"
    end
    on_intel do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.3.0/bb_6.3.0_darwin_amd64_noupdate.tar.gz"
      sha256 "fe707eb3dac51f6f92dee3f9d5682d9c4cdb89a2503e537ca42cbde8e269d462"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.3.0/bb_6.3.0_linux_arm64_noupdate.tar.gz"
      sha256 "7c26fa5fcd36ed48854b0078d1682f1e3174e450b35e3e92569458b717c6b816"
    end
    on_intel do
      url "https://github.com/vriesdemichael/bitbucket-data-center-cli/releases/download/v6.3.0/bb_6.3.0_linux_amd64_noupdate.tar.gz"
      sha256 "16c3f789f8076995f4c989ab20b3e5be8af0977e9cb6ad5014066e0da4eb9700"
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
