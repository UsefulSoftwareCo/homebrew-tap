# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.87"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.87/executor-2.0.0-beta.87-darwin-arm64.tgz"
      sha256 "0a42e606a30dd0de6c558d10292302273b4c912dd97e48b9e4451c590ed6747e"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.87/executor-2.0.0-beta.87-darwin-x64.tgz"
      sha256 "9e289e89a5aa3cbebec2541a41121d969d64a7df52d977eb848a317bc2cb7682"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.87/executor-2.0.0-beta.87-linux-arm64.tgz"
      sha256 "d6a50ab204e7d1ff65d9e3fef8a604c83cc2d318ce062cd5e1fec95e83a9509b"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.87/executor-2.0.0-beta.87-linux-x64.tgz"
      sha256 "55b706ffd4d7cc5cc0fe3686b0582cee72b272b6efeb47e099e7bec1e7c1b29c"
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
