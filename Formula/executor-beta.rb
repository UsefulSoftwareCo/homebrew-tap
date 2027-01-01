# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.125"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.125/executor-2.0.0-beta.125-darwin-arm64.tgz"
      sha256 "46f56bfa5c36d6186d0b59731ce35c87c9149b79d9035a8a3361b55dc626bb46"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.125/executor-2.0.0-beta.125-darwin-x64.tgz"
      sha256 "73e7632f568ff498eaa5c9f1e77a7475156c1188e997891b6421a9dde8bc340c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.125/executor-2.0.0-beta.125-linux-arm64.tgz"
      sha256 "78d6e6754741e5621eb222db971cf8466ec1c74fc7b620b0f870476f1cf31b3a"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.125/executor-2.0.0-beta.125-linux-x64.tgz"
      sha256 "0050836aac67d3e5fdccc6c1dea6fe80253fd7fc1472658a5724d98b8a4273cf"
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
