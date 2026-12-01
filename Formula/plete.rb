# typed: false
# frozen_string_literal: true

class Plete < Formula
  desc "Global git repo index and worktree manager"
  homepage "https://github.com/peterddod/plete"
  version "0.20.0"
  license "MIT"
  head "https://github.com/peterddod/plete.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.20.0/plete-v0.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "89bb3e8fb16292a155269e52e86a84112a31ff7ea9e1828e8c2de32d8a77867b"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.20.0/plete-v0.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "1d95cb160bcee86d9b7929e3c81126dc9d2d67f613c21cacef375e5048dab3b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.20.0/plete-v0.20.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f67ded50a6ee2168d6b5ae3cc63dbdc3c2320d65cc0d87acd1e0f99c816a20c"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.20.0/plete-v0.20.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "93420c12eb7db7f19231103fdd4780af4bcbee159626520548a8801723e142cd"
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
