# Generated from the release manifest by ci/src/implementation/publication.ts in the Executor repository.
class ExecutorBeta < Formula
  desc "Run Executor locally and connect your agents to your apps"
  homepage "https://executor.sh"
  version "2.0.0-beta.85"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.85/executor-2.0.0-beta.85-darwin-arm64.tgz"
      sha256 "61dc37d48c2d487c1d29484e66bd38550a4004603cc9477b3e3529a1ba9bea6f"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.85/executor-2.0.0-beta.85-darwin-x64.tgz"
      sha256 "4bff98f4084eae42fc7bc8e99d0d20bb2627f72bdfb1829c35a7a135f8461ac6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.85/executor-2.0.0-beta.85-linux-arm64.tgz"
      sha256 "70335169bb53faae8655633a26d9d13bee5ff11f30837dce9d069efec6f8e6b5"
    end
    on_intel do
      url "https://github.com/UsefulSoftwareCo/executor/releases/download/executor%402.0.0-beta.85/executor-2.0.0-beta.85-linux-x64.tgz"
      sha256 "eecafb35820e66b28fd6af55d16d7c93f4afb0a1fcd710e29ec5135ab7641611"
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
