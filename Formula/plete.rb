# typed: false
# frozen_string_literal: true

class Plete < Formula
  desc "Global git repo index and worktree manager"
  homepage "https://github.com/peterddod/plete"
  version "0.21.0"
  license "MIT"
  head "https://github.com/peterddod/plete.git", branch: "main"

  on_macos do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.21.0/plete-v0.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "b3c9204295f11589b1fac0bc29eeb01155bdf1c357f430396c231bbd782b3898"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.21.0/plete-v0.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "cd57dbbd952a710b216b14f33669313b4fd6017bf77662170c685a322b6e7ca3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/peterddod/plete/releases/download/v0.21.0/plete-v0.21.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bb382ea15506025b97164fcdebeba96984cadd59653fc8309d9c4401802e90ef"
    end
    on_intel do
      url "https://github.com/peterddod/plete/releases/download/v0.21.0/plete-v0.21.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5b7ac8f3c2b3b507803d2b17a63ddeeb06eed87781e26c5e9da664ce0c14475c"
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
