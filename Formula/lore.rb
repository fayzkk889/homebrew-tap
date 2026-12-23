# Generated Homebrew Formula for Lore (https://loredev.co)
# Publish in a dedicated public tap repository: github.com/fayzkk889/homebrew-tap
# Users install with:
#   brew install fayzkk889/tap/lore
#
# Note: macOS release binaries are ad-hoc signed unless Apple notarization is enabled.

class Lore < Formula
  desc "Local-first, cited cross-agent memory engine and MCP server for AI assistants"
  homepage "https://loredev.co"
  version "0.11.0-rc.4"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.4/lore_0.11.0-rc.4_darwin_arm64.tar.gz"
      sha256 "a59a5771356ae36b6c0434c22f8bce1cccf6bab8dd36990c2ea90b026a95dcb8"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.4/lore_0.11.0-rc.4_darwin_amd64.tar.gz"
      sha256 "ca0dab27704824fb91abefbf541bf77a2084cbb682d66c86804a84af38a77f22"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.4/lore_0.11.0-rc.4_linux_arm64.tar.gz"
      sha256 "04c5fbcb90dd44e4059188c03c1e10ce0a262d687a68485031884cd704cfeb24"
    else
      url "https://github.com/fayzkk889/lore/releases/download/v0.11.0-rc.4/lore_0.11.0-rc.4_linux_amd64.tar.gz"
      sha256 "d134a6f36d9853f6ffa1e4cd4567b63092725d2661f0ee683d32186d06e15814"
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
