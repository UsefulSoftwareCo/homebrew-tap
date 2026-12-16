# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.91"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.91/executor-2.0.0-beta.91-darwin-arm64.tgz"
      sha256 "8d116b21fc611cd347d5ea1be9aebacbf07e3581896c8a13bff4df0c5013c0e5"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.91/executor-2.0.0-beta.91-darwin-x64.tgz"
      sha256 "79a9bddc138f2d9c75a5829f7716481fd3c69cc68865e029b03b355d8b41fe2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.91/executor-2.0.0-beta.91-linux-arm64.tgz"
      sha256 "5dacaf35d7706ddff14b7c5daac89f92959531ffb6bd2d66a4c0af3eb4a7c9bb"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.91/executor-2.0.0-beta.91-linux-x64.tgz"
      sha256 "da8e94b76de398f4d142ad6eba3f1d4a81f9307433a3f321579d989ee7bcbe77"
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
