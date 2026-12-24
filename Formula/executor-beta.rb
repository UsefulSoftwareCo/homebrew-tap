# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.107"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.107/executor-2.0.0-beta.107-darwin-arm64.tgz"
      sha256 "a3f6637df6d6a74cb036d6078c5cd4737b5201613f21c4dd9a3af59ef781833b"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.107/executor-2.0.0-beta.107-darwin-x64.tgz"
      sha256 "777fddbbbffe8dd5a887d9faa8d11091e3050601f1c24fb1f6115f8921f30dc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.107/executor-2.0.0-beta.107-linux-arm64.tgz"
      sha256 "8a789b8bbaa675b6b82fd2929ead8daa9dba38f9893442a09b2159158fef4557"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.107/executor-2.0.0-beta.107-linux-x64.tgz"
      sha256 "a1619b22c26a7290c8f23abe9999c783e896792b0a5c99929f0ea485f63e2b7d"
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
