cask "wiklab" do
  version "1.0.1"
  sha256 "2706328cb8beda91d1713c06f331e515283e6c92c95e68a6d93e8c7a5915840f"

  url "https://github.com/wiklapandu/wiklab/releases/download/v#{version}/Wiklab-#{version}.zip"
  name "Wiklab"
  desc "Menu bar clipboard history with Finder cut and move"
  homepage "https://github.com/wiklapandu/wiklab"

  depends_on macos: :sonoma

  app "Wiklab.app"
  binary "#{appdir}/Wiklab.app/Contents/Resources/wiklab"

  zap trash: [
    "~/Library/Application Support/Wiklab",
    "~/Library/Preferences/app.wiklab.Wiklab.plist",
  ]

  caveats <<~EOS
    Wiklab is not notarized yet, so macOS blocks the first launch.
    Open it once, then go to System Settings > Privacy & Security and click "Open Anyway".

    Finder cut and auto-paste need Accessibility access:
    System Settings > Privacy & Security > Accessibility > turn on Wiklab.

    Run `wiklab` in a terminal to open Settings.
  EOS
end
