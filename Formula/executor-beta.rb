# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.109"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.109/executor-2.0.0-beta.109-darwin-arm64.tgz"
      sha256 "df1ef4244a0c5c8218b5077bc48b2b18a77e77c4981f03ec7ba712a618ed3b73"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.109/executor-2.0.0-beta.109-darwin-x64.tgz"
      sha256 "327ddd71a0eebb06c26dec46ce0309fdc6e13bd027d26604cbdc4dc78169c71d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.109/executor-2.0.0-beta.109-linux-arm64.tgz"
      sha256 "04c51557594427978c31e86b925e8f716905001fbffa2234b9a0cc2fbd5c90ff"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.109/executor-2.0.0-beta.109-linux-x64.tgz"
      sha256 "6980fc6baeceaa5af7f0f52b5826326b927cc662760adb19f4391735f674ee64"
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
