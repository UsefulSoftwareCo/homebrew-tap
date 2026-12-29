# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.116"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.116/executor-2.0.0-beta.116-darwin-arm64.tgz"
      sha256 "6bf793c953fe990c96428450f9a6074d359f62eb5be0971ddc3b3c9bee7bb1fe"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.116/executor-2.0.0-beta.116-darwin-x64.tgz"
      sha256 "0129cc833a88a476da6e6def3f017f460a0973265887c1edb2c34d3ff6ad792d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.116/executor-2.0.0-beta.116-linux-arm64.tgz"
      sha256 "67fe709bf5f650decaaa45fe8e0a288b97ba8c1e60d7cd7d6a53fe441ae2bf6e"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.116/executor-2.0.0-beta.116-linux-x64.tgz"
      sha256 "d8cb9ed9384b642f5bfe59a227d33c309b5075226a6193bcf40b734099da4b9c"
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
