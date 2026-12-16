cask "deepk" do
  version "0.6.0"
  sha256 "9f1f2e4a09217ec7475772d3db512901335c11a5090561d8c7c12f58d9123269"

  url "https://github.com/Geuni620/deepK/releases/download/v#{version}/deepK-distribution-#{version}-arm64-019c07e84dfc.zip"
  name "deepK"
  desc "Menu bar translator for Korean, English, Japanese and Chinese"
  homepage "https://github.com/Geuni620/deepK"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "deepK.app"

  caveats <<~EOS
    Install and sign in to Codex CLI, Claude Code, or Antigravity CLI (agy) for Gemini separately.
    In deepK settings, select your provider and check its connection.
    Allow Input Monitoring for double-copy translation, and Accessibility
    if you want to insert a translation back into the original app.

    Version 0.6.0 adds Gemini translation via Antigravity CLI (agy) and improves
    update notice skipping and placement. Image translation remains Korean-English.

    Third-party notices:
      https://github.com/Geuni620/deepK/blob/main/THIRD-PARTY-NOTICES.txt
  EOS
end
