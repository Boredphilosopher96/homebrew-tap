# typed: strict
# frozen_string_literal: true

# The complete Rottweiler engine and OpenTUI application bundle.
class Rottweiler < Formula
  desc "Provider-blind coding-agent harness with an OpenTUI frontend"
  homepage "https://github.com/Boredphilosopher96/Rottweiler"
  version "0.1.4"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Boredphilosopher96/Rottweiler/releases/download/v0.1.4/rottweiler-0.1.4-darwin-arm64.tar.gz"
      sha256 "d4305156a02e54160dd063d98c3207df2ecd85b98c201495dc1069368bdd6ec1"
    else
      odie "Rottweiler does not publish a macOS bundle for this CPU"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Boredphilosopher96/Rottweiler/releases/download/v0.1.4/rottweiler-0.1.4-linux-x86_64.tar.gz"
      sha256 "5dcd98852ca92947596aac9f8cedff4b6e0f6a7f0a96b31247fd4f55e3c55df9"
    else
      odie "Rottweiler does not publish a Linux bundle for this CPU"
    end
  end
  # OpenTUI's private renderer is loaded by absolute sibling path. Preserve its
  # compact @rpath Mach-O ID instead of making Homebrew expand it in-place.
  preserve_rpath

  def install
    # The engine, compiled OpenTUI client, and its native renderer are one
    # application bundle. Only the supervising `rw` entrypoint is public.
    libexec.install Dir["bin/*"]
    (bin/"rw").write_env_script libexec/"rw", ROTTWEILER_PACKAGE_MANAGER: "homebrew"
  end

  test do
    assert_equal "rw #{version}\n", shell_output("#{bin}/rw --version")
    assert_predicate libexec/"rottweiler-tui", :executable?
    assert_predicate libexec/"rottweiler-wasm-host", :executable?
    native = OS.mac? ? "libopentui.dylib" : "libopentui.so"
    assert_predicate libexec/native, :file?
    refute_path_exists bin/"rottweiler-tui"
    guidance = shell_output("#{bin}/rw upgrade 2>&1", 1)
    assert_match "managed by Homebrew", guidance
    assert_match "brew upgrade", guidance
  end
end
