# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.86"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.86/executor-2.0.0-beta.86-darwin-arm64.tgz"
      sha256 "84364ebfcb724826aa2b38f540edda0c6f1f33408f483f03e45313bf0925604f"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.86/executor-2.0.0-beta.86-darwin-x64.tgz"
      sha256 "8233a3f0181134104e5efcf8945158184daf48d0cc964b3ffc57b02cb7582e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.86/executor-2.0.0-beta.86-linux-arm64.tgz"
      sha256 "370116d71502a3b56f9653b3bbf7b8d10717d239c3c7a4ad092b4d8e55bf327c"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.86/executor-2.0.0-beta.86-linux-x64.tgz"
      sha256 "412c164face5634cad8f54922f23d8934afe90e6a166e5423e8c53e6ae2a6484"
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
