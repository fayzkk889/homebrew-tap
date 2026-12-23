# Generated Homebrew Formula for Lore (https://loredev.co)
# Publish in a dedicated public tap repository: github.com/fayzkk889/homebrew-tap
# Users install with:
#   brew install fayzkk889/tap/lore
#
# Note: macOS release binaries are ad-hoc signed unless Apple notarization is enabled.

class Lore < Formula
  desc "Local-first, cited cross-agent memory engine and MCP server for AI assistants"
  homepage "https://loredev.co"
  version "0.11.0-rc.5"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.5/lore_0.11.0-rc.5_darwin_arm64.tar.gz"
      sha256 "549b43220ba3b43cc676daa34e7e4131c96eb9624ed38a5c10e23ddec8fa573c"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.5/lore_0.11.0-rc.5_darwin_amd64.tar.gz"
      sha256 "39def6372817e1fb02c17e36892f459b97e4b6d6aa12365b2692797ed8c270a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.5/lore_0.11.0-rc.5_linux_arm64.tar.gz"
      sha256 "c24df42108890f3c149452dfeb311c652a8326470fd27d3bc9d9f3883a43f3a7"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.5/lore_0.11.0-rc.5_linux_amd64.tar.gz"
      sha256 "efd6d4a64e7730328d64277969c372d3a3d4127d43cca6c091272d0fc8dc0610"
    end
  end

  def install
    bin.install "lore"
    prefix.install "LICENSE", "PRIVACY.md", "THIRD_PARTY_NOTICES.txt"
  end

  def caveats
    <<~EOS
      Run one-command zero-effort setup to connect detected AI apps:
        lore setup

      Lore runs 100% locally and offline by default with zero API keys.
      Optional local hybrid semantic search (requires local Ollama on 127.0.0.1):
        lore setup --semantic

      Note: macOS binaries are ad-hoc signed, not Apple-notarized.
    EOS
  end

  test do
    assert_match "lore version #{version}", shell_output("#{bin}/lore --version")
  end
end
