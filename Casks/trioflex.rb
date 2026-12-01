cask "trioflex" do
  version "1.0.0"
  sha256 "57594390f47b946d3aa4e588fbaf2e05976622de3e1fe7b46c187af1a6c20b42"

  url "https://github.com/gaoshaoxing/trioflex/releases/download/v#{version}/TrioFlex-v#{version}-macOS-universal.dmg"
  name "TrioFlex"
  desc "Any AI, Side by Side. Local-first multi-AI coding workbench"
  homepage "https://trioflex.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "TrioFlex.app"

  zap trash: [
    "~/Library/Preferences/dev.trioflex.app.plist",
    "~/Library/Saved Application State/dev.trioflex.app.savedState",
  ]
end
