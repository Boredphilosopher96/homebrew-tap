cask "rottweiler" do
  version "0.1.5"
  sha256 "c13357b1e1b0e2772b7f8bf84e4f808a871de222c81ec97b322d466d1e9da614"

  url "https://github.com/Boredphilosopher96/Rottweiler/releases/download/v0.1.5/rottweiler-0.1.5-darwin-arm64.tar.gz"
  name "Rottweiler"
  desc "Provider-blind coding-agent harness with an OpenTUI frontend"
  homepage "https://github.com/Boredphilosopher96/Rottweiler"

  depends_on arch: :arm64

  binary "#{staged_path}/rottweiler-0.1.5-darwin-arm64/bin/rw", target: "rw"

  # Pre-v1 archives are checksum-verified but not yet Apple-notarized. Remove
  # quarantine before the first launch so Gatekeeper does not cache a rejected
  # assessment for the extracted inode.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/rottweiler-0.1.5-darwin-arm64"]
  end

  caveats <<~EOS
    This pre-v1 CLI is not Apple-notarized. The Cask removes quarantine only
    after Homebrew verifies the release archive's SHA-256 checksum.
  EOS
end
