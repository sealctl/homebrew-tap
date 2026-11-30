class Sealctl < Formula
  desc "API keys, SSH keys, encrypted volumes and backups, approved on your phone"
  homepage "https://sealctl.com"
  version "0.7.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.3/sealctl-0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "1574602619a74d23c777ebcec1823fbc3e13f1a081f5978fc29b2c5dbb025838"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.3/sealctl-0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "428462429e7daef183b3cd638a94318b1ec8ba15f273a90a50f18593a3fec680"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.3/sealctl-0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e33de577b5f4c8ebb202be814746b9c1b3d2bce68cf3231d5c1211db73650a55"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.3/sealctl-0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44299c7eec14f1cd477a3951df5b81f1536ab66755dc7b3c01ba4c187eaac3a7"
    end
  end

  depends_on "restic"

  def install
    bin.install "sealctl"
    # desktop notifications under the name "sealctl" with its icon (SPEC 5.2); sealctl finds
    # it in ../libexec
    libexec.install "sealctl Notifier.app" if OS.mac?
    doc.install "THIRD-PARTY-NOTICES.md"
    bash_completion.install "completions/sealctl.bash" => "sealctl"
    zsh_completion.install "completions/_sealctl"
    fish_completion.install "completions/sealctl.fish"
  end

  def caveats
    <<~EOS
      Get the sealctl app on your phone (https://sealctl.com/docs#install), then run:
        sealctl pair
      For AI coding agents: sealctl ai install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sealctl --version")
    assert_match "pair", shell_output("#{bin}/sealctl --help")
    assert_predicate libexec/"sealctl Notifier.app/Contents/MacOS/sealctl-notifier", :executable? if OS.mac?
  end
end
