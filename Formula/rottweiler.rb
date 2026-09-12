# typed: strict
# frozen_string_literal: true

# The complete Rottweiler engine and OpenTUI application bundle.
class Rottweiler < Formula
  desc "Provider-blind coding-agent harness with an OpenTUI frontend"
  homepage "https://github.com/Boredphilosopher96/Rottweiler"
  version "0.1.5"
  license "Apache-2.0"
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Boredphilosopher96/Rottweiler/releases/download/v0.1.5/rottweiler-0.1.5-darwin-arm64.tar.gz"
      sha256 "c13357b1e1b0e2772b7f8bf84e4f808a871de222c81ec97b322d466d1e9da614"
    else
      odie "Rottweiler does not publish a macOS bundle for this CPU"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/Boredphilosopher96/Rottweiler/releases/download/v0.1.5/rottweiler-0.1.5-linux-x86_64.tar.gz"
      sha256 "f53b689a101602228dd7832c5297d84445483416a07629414e25ffa6b3c0be3b"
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
    bin.install_symlink libexec/"rw"
  end

  test do
    assert_equal "rw #{version}\n", shell_output("#{bin}/rw --version")
    assert_predicate libexec/"rottweiler-js-host", :executable?
    assert_predicate libexec/"rottweiler-wasm-host", :executable?
    native = OS.mac? ? "libopentui.dylib" : "libopentui.so"
    assert_predicate libexec/native, :file?
    refute_path_exists bin/"rottweiler-js-host"
    guidance = shell_output("#{bin}/rw upgrade 2>&1", 1)
    assert_match "managed by Homebrew", guidance
    assert_match "brew upgrade", guidance
  end
end
