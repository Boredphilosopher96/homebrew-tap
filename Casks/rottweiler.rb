cask "rottweiler" do
  version "0.1.2"
  sha256 "5be3794dc8ddc9cc849f9f9f6b356b9eff0992a41f34895624ba9e21ade6be85"

  url "https://github.com/Boredphilosopher96/Rottweiler/releases/download/v0.1.2/rottweiler-0.1.2-darwin-arm64.tar.gz"
  name "Rottweiler"
  desc "Provider-blind coding-agent harness with an OpenTUI frontend"
  homepage "https://github.com/Boredphilosopher96/Rottweiler"

  depends_on arch: :arm64

  command_wrapper "rw",
                  executable: "#{staged_path}/rottweiler-#{version}-darwin-arm64/bin/rw",
                  env:        { "ROTTWEILER_PACKAGE_MANAGER" => "homebrew" }
end
