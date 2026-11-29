cask "wiklab" do
  version "1.0"
  sha256 "f13741f3ed841e6441fa3fadbead8c889d484fe974284ec36dcbc873e18f84a4"

  url "https://github.com/wiklapandu/wiklab/releases/download/v#{version}/Wiklab-#{version}.zip"
  name "Wiklab"
  desc "Menu bar clipboard history with Finder cut and move"
  homepage "https://github.com/wiklapandu/wiklab"

  depends_on macos: ">= :sonoma"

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
