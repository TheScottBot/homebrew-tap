# Written by packaging/macos/package-release.sh in tfii's repository, from the
# template there: a change made only here is lost at the next release.
class Tfii < Formula
  desc "Find and focus the windows and browser tabs that are already open"
  homepage "https://github.com/TheScottBot/tfii"
  url "https://github.com/TheScottBot/tfii/releases/download/v0.3.1/tfii-0.3.1-macos-arm64.tar.gz"
  version "0.3.1"
  sha256 "8953a098a19914e05f1ff108ab62a0a8ce17bfa3748af1c20ee0571d8a40b3c7"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  def install
    # Homebrew itself tells only major versions of macOS apart.
    odie "tfii needs macOS 27.2 or later." if MacOS.full_version < "27.2"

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
