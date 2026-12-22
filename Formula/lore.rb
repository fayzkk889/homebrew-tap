# Generated Homebrew Formula for Lore (https://loredev.co)
# Publish in a dedicated public tap repository: github.com/fayzkk889/homebrew-tap
# Users install with:
#   brew install fayzkk889/tap/lore
#
# Note: macOS release binaries are ad-hoc signed unless Apple notarization is enabled.

class Lore < Formula
  desc "Local-first, cited cross-agent memory engine and MCP server for AI assistants"
  homepage "https://loredev.co"
  version "0.11.0-rc.2"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.2/lore_0.11.0-rc.2_darwin_arm64.tar.gz"
      sha256 "ded336d43ca1c281ca6de7e6baf28648ce429999335ae926dc6ed828c997a125"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.2/lore_0.11.0-rc.2_darwin_amd64.tar.gz"
      sha256 "4eaea2d71a7323df6ebc96136362964882c5433a9cfe1854df37959d0e6d4b46"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.2/lore_0.11.0-rc.2_linux_arm64.tar.gz"
      sha256 "6c74f095edfc1d6413ac94ea5a10a03c580a95e81948cc6236cbcd235079a3dc"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.2/lore_0.11.0-rc.2_linux_amd64.tar.gz"
      sha256 "c44ccca433a0d6518a8d0102faf8997dee15390e1baed466a70dc7f5cf11f711"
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
