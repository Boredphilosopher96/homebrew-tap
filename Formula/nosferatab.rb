# Made by tools/homebrew/formula.sh in https://github.com/Boredphilosopher96/nosferatab. Change it there.
class Nosferatab < Formula
  desc "Headless browser for agents that build and test web apps"
  homepage "https://github.com/Boredphilosopher96/nosferatab"
  # A Mac's archive. Linux takes its own below.
  url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.4/nosferatab-0.1.4-macos-arm64.tar.gz"
  version "0.1.4"
  sha256 "8f1e9c6015af9f0ee74a0e7d4704fde4462e11fc9f847d2b3134be8e6db5a844"
  # Of our own code and of what it follows. THIRD-PARTY-LICENSES.txt has those of the libraries in it too.
  license all_of: ["MIT", "LGPL-2.0-or-later", "LGPL-2.1-or-later", "BSD-3-Clause"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.4/nosferatab-0.1.4-linux-x64.tar.gz"
      sha256 "3b1fa7c9b4d53a2f64e512e326af67f47ef4eae288be5208441f101618396683"
    end
    on_arm do
      url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.4/nosferatab-0.1.4-linux-arm64.tar.gz"
      sha256 "a472142accb60657c7c9d24cf5ffdf6c5a1416e54486c5e58aaad867d09b3a61"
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
