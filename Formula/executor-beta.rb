# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.102"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.102/executor-2.0.0-beta.102-darwin-arm64.tgz"
      sha256 "ab6c06a4b715f9141ee55239fbf43bec7a8f6fd0863d720409937fcc12c9d53a"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.102/executor-2.0.0-beta.102-darwin-x64.tgz"
      sha256 "15de5c55a17df67e583be646dbf04b4174feddb835c90c98e8032717e20a8a92"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.102/executor-2.0.0-beta.102-linux-arm64.tgz"
      sha256 "1dc61d097998ff0e85753487b51a782ff9cbf9131fe70c20ea496516456eaf0b"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.102/executor-2.0.0-beta.102-linux-x64.tgz"
      sha256 "0f9cb60a57fac70108e75f369bf649217d72327ecc566f58cd37b27482fe7573"
    end
  end

  def install
    if OS.mac?
      # Homebrew relocates Mach-O libraries and replaces their Developer ID signatures.
      # Keep native modules and their libraries packed until that pass has finished.
      libraries = Dir["runtime/node_modules/**/*.{node,dylib}"]
      system "/usr/bin/tar", "-cf", "signed-libraries.tar", *libraries
      rm libraries
    end
    # The executable finds the files beside it from its real path, through this symlink.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"executor"
  end

  def post_install
    archive = libexec/"signed-libraries.tar"
    return unless OS.mac? && archive.exist?

    system "/usr/bin/tar", "-xf", archive, "-C", libexec
    rm archive
  end

  test do
    assert_equal "executor v#{version}", shell_output("#{bin}/executor --version").strip
    if OS.mac?
      keyring = libexec.glob("runtime/node_modules/@napi-rs/keyring-darwin-*/keyring.*.node").fetch(0)
      teams = [libexec/"executor", keyring].map do |file|
        system "/usr/bin/codesign", "--verify", "--strict", file
        shell_output("/usr/bin/codesign -dvv #{file} 2>&1")[/^TeamIdentifier=([A-Z0-9]+)$/, 1]
      end
      refute_nil teams.first
      assert_equal teams.first, teams.last
    end
  end
end
