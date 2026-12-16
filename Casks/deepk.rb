cask "deepk" do
  version "0.6.1"
  sha256 "1cb1c344f8c1725fea7e8cce09467e4cf21e220bab3b8321cdbb2f3270cf8096"

  url "https://github.com/Geuni620/deepK/releases/download/v#{version}/deepK-distribution-#{version}-arm64-98a61ae0bfde.zip"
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

    Version 0.6.1 fixes an in-app auto-update relaunch deadlock and keeps
    Gemini translation via Antigravity CLI (agy). Image translation remains Korean-English.

    Third-party notices:
      https://github.com/Geuni620/deepK/blob/main/THIRD-PARTY-NOTICES.txt
  EOS
end
