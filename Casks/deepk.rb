cask "deepk" do
  version "0.4.0"
  sha256 "f1624a2b4e2118878549f464c38948fba17d7a5979f4b59fec69be0019aaf246"

  url "https://github.com/Geuni620/deepK/releases/download/v#{version}/deepK-distribution-#{version}-arm64-abf089496a62.zip"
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

    Version 0.4.0 adds language swapping and improves full-screen behavior.
    Use Command-Shift-S to swap languages after a translation finishes.
    Image translation remains Korean-English.

    Third-party notices:
      https://github.com/Geuni620/deepK/blob/main/THIRD-PARTY-NOTICES.txt
  EOS
end
