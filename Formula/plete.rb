# typed: false
# frozen_string_literal: true

class Plete < Formula
  desc "Global git repo index and worktree manager"
  homepage "https://github.com/peterddod/plete"
  version "0.19.0"
  license "MIT"
  head "https://github.com/peterddod/plete.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.19.0/plete-v0.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "b2508f746600bd5327c1404495bf22fc3214ffc5fb19046e3105d898226c09aa"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.19.0/plete-v0.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "1cea9d6cefc38de3c14e951f4b4527d758b0f89a1f0bb3258842daaad8b796fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.19.0/plete-v0.19.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c71e3cd8cdbd3d4aa013d8bf9d171076eec9d78b27b3df9d71d2f0071acb3e4"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.19.0/plete-v0.19.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3fd70caeb9352f5325c867076740fab7bad4ace3385cf848ee4cf89c369fd0d5"
    end
  end

  depends_on "git"

  def install
    bin.install "plete"
    # Renamed from jeet: running agents' hooks and launchd jobs call
    # bin/jeet, so it stays as a link. pt is never installed here; see
    # `plete alias install`.
    bin.install_symlink bin/"plete" => "jeet"
    generate_completions_from_executable(bin/"plete", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/plete --version")
    assert_match version.to_s, shell_output("#{bin}/jeet --version")
  end
end
