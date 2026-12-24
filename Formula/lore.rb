# Generated Homebrew Formula for Lore (https://loredev.co)
# Publish in a dedicated public tap repository: github.com/fayzkk889/homebrew-tap
# Users install with:
#   brew install fayzkk889/tap/lore
#
# Note: macOS release binaries are ad-hoc signed unless Apple notarization is enabled.

class Lore < Formula
  desc "Local-first, cited cross-agent memory engine and MCP server for AI assistants"
  homepage "https://loredev.co"
  version "0.11.0-rc.6"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.6/lore_0.11.0-rc.6_darwin_arm64.tar.gz"
      sha256 "b61c7b62eaef2c64a5e33accdbf8b1a2cde86ef82c6a2bbaa8fc69e687c36b65"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.6/lore_0.11.0-rc.6_darwin_amd64.tar.gz"
      sha256 "404a44f756f54d0052dd4e8088384fb4ec256bbb35a941829184d55a8fb9d98d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.6/lore_0.11.0-rc.6_linux_arm64.tar.gz"
      sha256 "8eeabd012362b8fb0bf04a85d98a925addca2b03be3fbc3ec92442e0154f36f5"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.6/lore_0.11.0-rc.6_linux_amd64.tar.gz"
      sha256 "5e0dbc456c985220051e4c4f759c0ec0bb9d127a1120c0d4917bb94276299003"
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
