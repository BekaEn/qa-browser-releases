cask "qa-browser" do
  arch arm: "arm64", intel: "x64"

  # Always the newest release, so this file needs no change per version
  version :latest
  sha256 :no_check

  url "https://github.com/BekaEn/qa-browser-releases/releases/latest/download/QA-Browser-mac-#{arch}.dmg",
      verified: "github.com/BekaEn/qa-browser-releases/"
  name "QA Browser"
  desc "Testing browser that AI tools can drive through MCP"
  homepage "https://browserqa.io/qa-browser"

  depends_on :macos

  app "QA Browser.app"
end
