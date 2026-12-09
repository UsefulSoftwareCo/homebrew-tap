# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.84"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.84/executor-2.0.0-beta.84-darwin-arm64.tgz"
      sha256 "34528ef1a511cbcc139311ff95e8869f53850699133aad2f25503eca5d26045f"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.84/executor-2.0.0-beta.84-darwin-x64.tgz"
      sha256 "e9c81ebf8413dd6c1a8efffe14b833162f3df5523ebd11e648931c019320e8bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.84/executor-2.0.0-beta.84-linux-arm64.tgz"
      sha256 "e9910baf0399550144e92e8f09e0ac96b67fd42f6f5496cd0a07213f44a6a7cf"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.84/executor-2.0.0-beta.84-linux-x64.tgz"
      sha256 "c43afe51d5c9e32be0a1ad001f4dfdf8a12296bc9a04cdee0e79b92f938704f3"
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
