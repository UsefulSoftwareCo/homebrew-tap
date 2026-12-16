# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.92"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.92/executor-2.0.0-beta.92-darwin-arm64.tgz"
      sha256 "ab4c62da6d8a90976b5aef1136744a4de1bf12922b0245cd8c6ec8901a9a8180"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.92/executor-2.0.0-beta.92-darwin-x64.tgz"
      sha256 "92ddd484ca211bf385d167a7849026e4558305dd96b0b0cd13f6d216d9d9306f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.92/executor-2.0.0-beta.92-linux-arm64.tgz"
      sha256 "7b862b8e306c0a90d1bc0c262f0d8485ec6ed8daed697358dd36c3d7f9651a74"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.92/executor-2.0.0-beta.92-linux-x64.tgz"
      sha256 "147c956b954cd248d1f49576b5eedf9827abcec4843e528687055117e43e0dff"
    end
  end

  def install
    # The executable finds the files beside it from its real path, through this symlink.
    libexec.install Dir["*"]
    bin.install_symlink libexec/"executor"
  end

  test do
    assert_equal "executor v#{version}", shell_output("#{bin}/executor --version").strip
  end
end
