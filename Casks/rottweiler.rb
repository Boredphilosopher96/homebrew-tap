cask "rottweiler" do
  version "0.1.4"
  sha256 "d4305156a02e54160dd063d98c3207df2ecd85b98c201495dc1069368bdd6ec1"

  url "https://github.com/Boredphilosopher96/Rottweiler/releases/download/v0.1.4/rottweiler-0.1.4-darwin-arm64.tar.gz"
  name "Rottweiler"
  desc "Provider-blind coding-agent harness with an OpenTUI frontend"
  homepage "https://github.com/Boredphilosopher96/Rottweiler"

  depends_on arch: :arm64

  command_wrapper "rw",
                  executable: "#{staged_path}/rottweiler-#{version}-darwin-arm64/bin/rw",
                  env:        { "ROTTWEILER_PACKAGE_MANAGER" => "homebrew" }

  # Pre-v1 archives are checksum-verified but not yet Apple-notarized. Remove
  # quarantine before the first launch so Gatekeeper does not cache a rejected
  # assessment for the extracted inode.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{staged_path}/rottweiler-#{version}-darwin-arm64"]
  end

  caveats <<~EOS
    This pre-v1 CLI is not Apple-notarized. The Cask removes quarantine only
    after Homebrew verifies the release archive's SHA-256 checksum.
  EOS
end
