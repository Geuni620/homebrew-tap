cask "deepk" do
  version "0.5.0"
  sha256 "3d2238046d96a88aa279575f49069a9c5bfb28f75d2b7be31edf9c78a9b0e340"

  url "https://github.com/Geuni620/deepK/releases/download/v#{version}/deepK-distribution-#{version}-arm64-6db61347352e.zip"
  name "deepK"
  desc "Menu bar translator for Korean, English, Japanese and Chinese"
  homepage "https://github.com/Geuni620/deepK"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "deepK.app"

  caveats <<~EOS
    Install and sign in to Codex CLI or Claude Code separately.
    In deepK settings, select your provider and check its connection.
    Allow Input Monitoring for double-copy translation, and Accessibility
    if you want to insert a translation back into the original app.

    Version 0.5.0 adds launch update prompts and in-app automatic updates.
    Future updates can be downloaded, verified, installed, and reopened inside deepK.
    Image translation remains Korean-English.

    Third-party notices:
      https://github.com/Geuni620/deepK/blob/main/THIRD-PARTY-NOTICES.txt
  EOS
end
