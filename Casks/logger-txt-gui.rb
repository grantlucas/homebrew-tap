cask "logger-txt-gui" do
  version "2.0.6"
  sha256 "262e85d4ac2b591cbe7be5c8dbba54756767c9612d44a9bfc36c1c7e4e7ac55b"

  url "https://github.com/grantlucas/Logger-TXT-macOS/releases/download/v#{version}/Logger-TXT-#{version}-macos.zip"
  name "Logger-TXT"
  desc "macOS menu bar app for quick timestamped logging"
  homepage "https://github.com/grantlucas/Logger-TXT-macOS"

  depends_on macos: :sonoma

  app "Logger-TXT.app"

  zap trash: [
    "~/Documents/Logger-TXT",
    "~/Library/Preferences/com.logger-txt.app.plist",
  ]
end
