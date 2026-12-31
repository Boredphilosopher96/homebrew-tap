# Made by tools/homebrew/formula.sh in https://github.com/Boredphilosopher96/nosferatab. Change it there.
class Nosferatab < Formula
  desc "Headless browser for agents that build and test web apps"
  homepage "https://github.com/Boredphilosopher96/nosferatab"
  # A Mac's archive. Linux takes its own below.
  url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.7/nosferatab-0.1.7-macos-arm64.tar.gz"
  version "0.1.7"
  sha256 "9f354652b854647e1ff1ba603c145fc8a89889e30201b4609fcd41111a27b8e6"
  # Of our own code and of what it follows. THIRD-PARTY-LICENSES.txt has those of the libraries in it too.
  license all_of: ["MIT", "LGPL-2.0-or-later", "LGPL-2.1-or-later", "BSD-3-Clause"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.7/nosferatab-0.1.7-linux-x64.tar.gz"
      sha256 "657ed1c7c0c427bd4521427531f38e8a0ba224f77b22328dd6b35c84685af22d"
    end
    on_arm do
      url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.7/nosferatab-0.1.7-linux-arm64.tar.gz"
      sha256 "0a767b74b1531fb1e0c6c17a336653d9a2033942fe6db1f05f00bb67fa5404bd"
    end
  end

  def install
    bin.install "nosferatab"
    doc.install "THIRD-PARTY-LICENSES.txt", "SOURCE.txt"
  end

  def caveats
    <<~EOS
      Check that it works, also with your app:
        nosferatab doctor localhost:5173
      Give it to Claude Code:
        claude mcp add nosferatab -- nosferatab mcp
      Run your Playwright tests with it, in playwright.config.js:
        use: { launchOptions: { executablePath: '#{opt_bin}/nosferatab' } }
    EOS
  end

  test do
    ENV["NOSFERATAB_HOME"] = testpath/"home"
    (testpath/"page.html").write "<title>Test</title><h1>Hello</h1>"
    assert_match version.to_s, shell_output("#{bin}/nosferatab --version")
    # Homebrew runs this in a sandbox, and macOS doesn't allow a second one inside.
    system bin/"nosferatab", "capture", "page.html", "--out", "shots", "--no-sandbox"
    assert_path_exists testpath/"shots/screenshot.png"
  end
end
