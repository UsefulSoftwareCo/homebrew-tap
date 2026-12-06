# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.80"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.80/executor-2.0.0-beta.80-darwin-arm64.tgz"
      sha256 "376b39bce7227c4730c13fcb6c86be75673a357436ab64634b96f88fe020ead4"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.80/executor-2.0.0-beta.80-darwin-x64.tgz"
      sha256 "cef043c81769e6873130dfc73dd8e2addcfb931a0596e16e0bafb2de5f657eac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.80/executor-2.0.0-beta.80-linux-arm64.tgz"
      sha256 "3fca438469ce8d146e572768319c267eff423731915b503b6bb2a4f58f674b6e"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.80/executor-2.0.0-beta.80-linux-x64.tgz"
      sha256 "721eb89a9705b0367f54ff6a28fa30a4bec467283afa5f8b5944a2e01bf119c4"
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
