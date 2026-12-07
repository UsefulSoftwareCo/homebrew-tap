# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.81"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.81/executor-2.0.0-beta.81-darwin-arm64.tgz"
      sha256 "af644473abf079f85d86332f207b8687fb781af1f8cffd53d6324772df97eefb"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.81/executor-2.0.0-beta.81-darwin-x64.tgz"
      sha256 "5631caa9c292401a7d1fd4fbfbf86577293c9ebacd7cba0fc3bceeba308822df"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.81/executor-2.0.0-beta.81-linux-arm64.tgz"
      sha256 "462115c3723de67e153936fa17b6895a4dae20d990b50f26a68740041f909c1c"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.81/executor-2.0.0-beta.81-linux-x64.tgz"
      sha256 "1898783d7411e629c2789497f8e13796466a3575e7a61c0ba11c7c5a213eecce"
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
