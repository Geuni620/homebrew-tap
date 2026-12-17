cask "deepk" do
  version "0.7.0"
  sha256 "a4d728da7f4f1578c4a821d3181eb9e7971b271126e04e8a78bb6ec14133ae89"

  url "https://github.com/Geuni620/deepK/releases/download/v#{version}/deepK-distribution-#{version}-arm64-35dfbb840778.zip"
  name "deepK"
  desc "Menu bar translator for Korean, English, Japanese, Chinese and Spanish"
  homepage "https://github.com/Geuni620/deepK"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "deepK.app"

  caveats <<~EOS
    Install and sign in to Codex CLI, Claude Code, or Antigravity CLI (agy) for Gemini separately.
    In deepK settings, select your provider and check its connection.
    Allow Input Monitoring for double-copy translation, and Accessibility
    if you want to insert a translation back into the original app.

    Version 0.7.0 adds Spanish (Español) as a source and target language for text translation,
    while keeping Gemini translation via Antigravity CLI (agy) and in-app auto-updates.
    Image translation remains Korean-English.

    Third-party notices:
      https://github.com/Geuni620/deepK/blob/main/THIRD-PARTY-NOTICES.txt
  EOS
end
