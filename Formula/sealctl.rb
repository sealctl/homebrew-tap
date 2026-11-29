class Sealctl < Formula
  desc "API keys, SSH keys, encrypted volumes and backups, approved on your phone"
  homepage "https://sealctl.com"
  version "0.7.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.2/sealctl-0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "bd4a6a985deab98f23622edfc5d0af462afeee48e5ab6c53fea783db7e8d8c66"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.2/sealctl-0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "89addb660b271e3ed0797f5055e1efd9808b46bceb72151990fd037c316d5208"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.2/sealctl-0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "03457b8922f20a8f330e5a671f4bf263b87986cefc641ec3fb4fa8a8c94b7927"
    end
    on_intel do
      url "https://github.com/sealctl/sealctl/releases/download/v0.7.2/sealctl-0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5aa123013e0f641158f441ca0e6c9b8bc0856930d08e24237fa881cbc16adcd7"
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
