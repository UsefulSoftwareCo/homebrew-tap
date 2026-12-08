# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.83"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.83/executor-2.0.0-beta.83-darwin-arm64.tgz"
      sha256 "f00cd277775ce1dd1bed833130475d175f9b917d479c22a44f0503442dbb3f28"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.83/executor-2.0.0-beta.83-darwin-x64.tgz"
      sha256 "28983ed14404038bef68ca936ae09ea2ee7dbfc6df50c27f1b68f5fdfce08d09"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.83/executor-2.0.0-beta.83-linux-arm64.tgz"
      sha256 "43f5c05f3bddfdbc0efe89427572c788f3438755cb96693b9aac4821965d5902"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.83/executor-2.0.0-beta.83-linux-x64.tgz"
      sha256 "a6f9abaea4a8823a8a59a2f14026291b7d003f6d0e0c262c33dbeb1475feed95"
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
