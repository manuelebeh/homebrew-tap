class Tidymac < Formula
  desc "Look at your Mac, clean it and uninstall apps from the command-line"
  homepage "https://github.com/manuelebeh/TidyMac"
  url "https://github.com/manuelebeh/TidyMac/releases/download/v1.0.0/tidymac-1.0.0.tar.gz"
  sha256 "70d2d2c2e9a06f60d915b01af0315400a0f3fa09ab5af8ab8e0bc7f8c753e14a"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on macos: :ventura

  def install
    bin.install "tidymac"
    zsh_completion.install "completions/_tidymac"
    bash_completion.install "completions/tidymac.bash" => "tidymac"
    fish_completion.install "completions/tidymac.fish"
  end

  def caveats
    <<~EOS
      tidymac uses the Full Disk Access of the terminal it runs in. Run `tidymac doctor` to check it.
      The app's cask includes this tool: uninstall this formula before installing it, as both put tidymac in the same place.
      brew install --cask #{tap.name}/tidymac
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/tidymac --version").strip
    assert_equal "doctor", JSON.parse(shell_output("#{bin}/tidymac doctor --json"))["command"]
  end
end
