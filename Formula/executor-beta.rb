# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.90"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.90/executor-2.0.0-beta.90-darwin-arm64.tgz"
      sha256 "1c54ce59d4a6a72327b5a9e525aaec4cc9dc4ff9ba89ff86d070d0b95e2b1916"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.90/executor-2.0.0-beta.90-darwin-x64.tgz"
      sha256 "e752d43a9c747c6d097471c655a4f8ac8449925bd92fc19b704f6a50a2f9fa34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.90/executor-2.0.0-beta.90-linux-arm64.tgz"
      sha256 "f33f67181fd60f65a1e35aa7510cd96c62a27c2e378b3b660589a93280e898eb"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.90/executor-2.0.0-beta.90-linux-x64.tgz"
      sha256 "59c15967d739288dd050d11542f8100836168578668e37942be42478e899eec4"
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
