# typed: false
# frozen_string_literal: true

class Plete < Formula
  desc "Global git repo index and worktree manager"
  homepage "https://github.com/peterddod/plete"
  version "0.22.0"
  license "MIT"
  head "https://github.com/peterddod/plete.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.22.0/plete-v0.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "2a16166748b60ee4bacc1dc0f460c3f4288210daa2903016e97d4c52aa37cf52"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.22.0/plete-v0.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "6cffa655206d92b9e3fc1f30a1a99459f07b6c49795e56f5a0d7f784b6d74a5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.22.0/plete-v0.22.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a1355ee915ca057f7cb185d5fa2e24b1ba832b23f4cd4bc4f70278b1e6ce42c8"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.22.0/plete-v0.22.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ed77b3eafe2e7e953c61e2f8fa1d02ffe17693e5d9424e8146cceaa0c291b5b0"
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
