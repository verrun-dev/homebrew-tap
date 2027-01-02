# The formula in the tap verrun-dev/homebrew-tap (brew install verrun-dev/tap/verrun), as Formula/verrun.rb there.
# At each release: set url to the sdist of that version and sha256 to its checksum (docs/RELEASING.md).
class Verrun < Formula
  include Language::Python::Virtualenv

  desc "Local-first AI software engineering orchestration with human governance"
  homepage "https://github.com/verrun-dev/verrun"
  url "https://github.com/verrun-dev/verrun/releases/download/v0.8.0b9/verrun-0.8.0b9.tar.gz"
  sha256 "58ff522ed9dc5338e18dcdbc36df6c46cc86d4465464300b09f415bcd38337e5"
  license "Apache-2.0"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources # no resources: Verrun uses the standard library only
  end

  test do
    assert_match "verrun #{version}", shell_output("#{bin}/verrun --version")
    # If a different installation comes first on PATH, help names the invoked executable.
    executable = bin/"verrun"
    help = shell_output("#{executable} --help")
    assert_match(/^usage: (?:verrun|#{Regexp.escape(executable.to_s)}) COMMAND /, help)
  end
end
