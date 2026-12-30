class Sealctl < Formula
  desc "API keys, SSH keys, encrypted volumes and backups, approved on your phone"
  homepage "https://sealctl.com"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.8.0/sealctl-0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "770e2ce7bade68eea63ac07203bbd6859678d86346889ca3b0b9e1fe80875901"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.8.0/sealctl-0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2ecc0405453aff174921922eb2812cf7e15992d821ce08aa0242fdb0693debb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.8.0/sealctl-0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd960720e3ccc01be021fc4f2cb5a4dd37f20f51bac91028e36830ae6c92269c"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.8.0/sealctl-0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5aeac2a3a036da707d00e666baaa3894f6322cecde4fc0584bafc94ff16fa337"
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
