# Made by tools/homebrew/formula.sh in https://github.com/Boredphilosopher96/nosferatab. Change it there.
class Nosferatab < Formula
  desc "Headless browser for agents that build and test web apps"
  homepage "https://github.com/Boredphilosopher96/nosferatab"
  # A Mac's archive. Linux takes its own below.
  url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.6/nosferatab-0.1.6-macos-arm64.tar.gz"
  version "0.1.6"
  sha256 "f987bdaa1c3e29a7d5426117f59d86300ed6c2bcfff1b53e989b6bb1f05e629c"
  # Of our own code and of what it follows. THIRD-PARTY-LICENSES.txt has those of the libraries in it too.
  license all_of: ["MIT", "LGPL-2.0-or-later", "LGPL-2.1-or-later", "BSD-3-Clause"]

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    on_intel do
      url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.6/nosferatab-0.1.6-linux-x64.tar.gz"
      sha256 "c7363d3dc3dbf1027ef366ca9cd9274654043f4cedc6833090fe1da20476a950"
    end
    on_arm do
      url "https://github.com/Boredphilosopher96/nosferatab/releases/download/v0.1.6/nosferatab-0.1.6-linux-arm64.tar.gz"
      sha256 "4656bcc3254cfa322fdd091f62fdf63e745dbb85cba41d3c1471ce884f7a0caa"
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
