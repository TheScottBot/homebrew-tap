# Written by packaging/macos/package-release.sh in tfii's repository, from the
# template there: a change made only here is lost at the next release.
class Tfii < Formula
  desc "Find and focus the windows and browser tabs that are already open"
  homepage "https://github.com/TheScottBot/tfii"
  url "https://github.com/TheScottBot/tfii/releases/download/v0.3.2/tfii-0.3.2-macos-arm64.tar.gz"
  version "0.3.2"
  sha256 "d63a44fc8ad704d329a8d9a3655a300311fee13585f68545fee0969172d0c3c6"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    # Homebrew itself tells only major versions of macOS apart.
    odie "tfii needs macOS 15.0 or later." if MacOS.full_version < "15.0"

    libexec.install Dir["*"]
    bin.write_exec_script opt_libexec/"tfii", opt_libexec/"tfii-setup", opt_libexec/"tfii-remove"
    prefix.install_symlink libexec/"LICENSE", libexec/"THIRD_PARTY_LICENCES", libexec/"THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      tfii needs one more step. Homebrew may not write in your home folder, so
      run this command, now and after each upgrade:
        tfii-setup

      Before you uninstall it, run this, or tfii stays and keeps running:
        tfii-remove
    EOS
  end

  test do
    assert_match "tfii-setup", shell_output("#{bin}/tfii 2>&1", 1)
  end
end
