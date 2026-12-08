# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.82"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.82/executor-2.0.0-beta.82-darwin-arm64.tgz"
      sha256 "14ecaeb4d8936892cbdb769c453aef3807b211d423e69cc582d7480889b2a4e9"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.82/executor-2.0.0-beta.82-darwin-x64.tgz"
      sha256 "67daa6e51151a2959fcb7e745b42a08bea15138935107b8d3f19725ee4d8a6d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.82/executor-2.0.0-beta.82-linux-arm64.tgz"
      sha256 "22348e803aa9bb79365b1d3adb0af8e638bf003c4f3b210cec14628e84355495"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.82/executor-2.0.0-beta.82-linux-x64.tgz"
      sha256 "b970a6aee1d3fc730eb7ecee2cb255c38f7b9234b344eca5399ffb7508a579c9"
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
