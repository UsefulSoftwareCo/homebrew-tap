# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.89"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.89/executor-2.0.0-beta.89-darwin-arm64.tgz"
      sha256 "ef05ded2e967a67d61801a56da3985dc7c5384e1237548fe26bbf9639372305f"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.89/executor-2.0.0-beta.89-darwin-x64.tgz"
      sha256 "d4b0b9a7ed8deb87588662dc54ece29a3c1f383dc4be6d8a75f624e4e74dd97d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.89/executor-2.0.0-beta.89-linux-arm64.tgz"
      sha256 "3e51a2e18dd6b99845f7e88af59e71529384b8b96c04361f0952ac4289a050c4"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.89/executor-2.0.0-beta.89-linux-x64.tgz"
      sha256 "ddc492f4cd86cc265276c66862220a8fe64b8a0cace88f5b2040d8f000825ed0"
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
