# Homebrew formula for the TJ Coder CLI (tjcoder-labs/cli).
#
# Install with:
#   brew tap tjcoder-labs/tap
#   brew install coder
#
# The formula downloads the platform-specific prebuilt release tarball
# from GitHub and installs the `coder` binary. The sha256 values below are
# for v0.9.336; regenerate them when bumping VERSION_TAG.
class Coder < Formula
  desc "Terminal-first AI coding assistant (TJ Coder / AI Labs)"
  homepage "https://github.com/tjcoder-labs/cli"
  version "0.9.336"
  license "MIT"

  VERSION_TAG = "v0.9.336"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tjcoder-labs/cli/releases/download/#{VERSION_TAG}/coder_#{VERSION_TAG}_darwin_arm64.tar.gz"
      sha256 "3ea4fb4f99d6aa92fc8919a34e3bf8ac394bb3511af7ba13bbd9ce2c7c302896"
    else
      url "https://github.com/tjcoder-labs/cli/releases/download/#{VERSION_TAG}/coder_#{VERSION_TAG}_darwin_amd64.tar.gz"
      sha256 "e2b635787512598a89374a62739f88a65f9ad73a4643ca949c1a2f94983f4ab3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tjcoder-labs/cli/releases/download/#{VERSION_TAG}/coder_#{VERSION_TAG}_linux_arm64.tar.gz"
      sha256 "e0625a4077a80c2b52c7ccb2af573422b9e70203d0ba7a574c944d9ea8ef71be"
    else
      url "https://github.com/tjcoder-labs/cli/releases/download/#{VERSION_TAG}/coder_#{VERSION_TAG}_linux_amd64.tar.gz"
      sha256 "474257b244efeba6a41465fd5da0f4f10c7aa07aa263bd03f6e7d2f50b7d6e5a"
    end
  end

  head "https://github.com/tjcoder-labs/cli.git", branch: "main"

  depends_on "go" => :build if build.head?

  def install
    if build.head?
      system "make", "build"
      bin.install "bin/coder"
    else
      bin.install "coder"
    end
  end

  test do
    assert_match "coder", shell_output("#{bin}/coder --version 2>&1")
  end
end
