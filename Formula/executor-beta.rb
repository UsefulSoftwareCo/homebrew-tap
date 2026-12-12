# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.88"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.88/executor-2.0.0-beta.88-darwin-arm64.tgz"
      sha256 "9cc9c210ef721005bb2c3a3bea8eba2216b92abe68cbeb82e8a3897369430fb8"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.88/executor-2.0.0-beta.88-darwin-x64.tgz"
      sha256 "5e510603dd0855126e854dfb6d95286c0af1f03120f8b5244f937a0f4dd6cf05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.88/executor-2.0.0-beta.88-linux-arm64.tgz"
      sha256 "de5732032bc09de233df1dfc4bec5655a8115d449877ca24c1a2f86b6d592948"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.88/executor-2.0.0-beta.88-linux-x64.tgz"
      sha256 "1df047bb833c2cafa678dc899fb8932139502ab5235205c88220cdc78cd3b096"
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
