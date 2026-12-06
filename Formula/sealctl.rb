class Sealctl < Formula
  desc "API keys, SSH keys, encrypted volumes and backups, approved on your phone"
  homepage "https://sealctl.com"
  version "0.7.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.4/sealctl-0.7.4-aarch64-apple-darwin.tar.gz"
      sha256 "58ca78c95294c25b48cde520874f702907cbc7cc1ecd86d3f4726f931221f8ac"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.4/sealctl-0.7.4-x86_64-apple-darwin.tar.gz"
      sha256 "a4ddcb839bc367f74e6ee3814917f7eab6149d29de7f8b58a1d56f42c4b6c1ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.4/sealctl-0.7.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "42799c6c1af2c82325fc74d1d44e72b03f3342d2be329c332a5c8b8c2ff4a143"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.4/sealctl-0.7.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37216fb6eb5f9ca84722b114d044e7c980a8b79056327b7423039f67f0995cc6"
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
