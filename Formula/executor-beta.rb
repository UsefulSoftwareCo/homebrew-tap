# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.93"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.93/executor-2.0.0-beta.93-darwin-arm64.tgz"
      sha256 "99b218b650d954903b17b681196d80b2d0f379b887c68e4957c36c2c74d6ba9b"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.93/executor-2.0.0-beta.93-darwin-x64.tgz"
      sha256 "b78f6946a1c22316c2881f9ebfed6fc83f3c94eb08d3d532148c2804485ff1b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.93/executor-2.0.0-beta.93-linux-arm64.tgz"
      sha256 "c11b392606c2d91ec330992488d399ccfdf5ecfe5149b69940cbca5f2442e222"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.93/executor-2.0.0-beta.93-linux-x64.tgz"
      sha256 "c16a0c7d90f122f8edf8d84b8bb00e29cce5c33e56bc14bf2829524d32e32d62"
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
