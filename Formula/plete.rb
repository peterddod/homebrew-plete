# typed: false
# frozen_string_literal: true

class Plete < Formula
  desc "Global git repo index and worktree manager"
  homepage "https://github.com/peterddod/plete"
  version "0.18.0"
  license "MIT"
  head "https://github.com/peterddod/plete.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.18.0/plete-v0.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "136958be89be4f4b5d09655db367e4a2aac675dc0b8dd7dd3f2bfd73172f6e7c"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.18.0/plete-v0.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "2e1192e2d32ea57737e9bb017ac578759aa36a449c58b6dfe86487aad71d3173"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.18.0/plete-v0.18.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b84daed3980e8cbcc7655a3b06f4eb1a35fead49465206f3d0f1c61e56b0ffff"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.18.0/plete-v0.18.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3d02ee68900145de6b7b6c4b9f2b5fba742e379f06fa396634d3f1a699257f9c"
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
