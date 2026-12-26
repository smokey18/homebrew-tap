cask "flatmate" do
  version "0.1.0"
  sha256 "14ed28057326aa3327b51ec2ecdc253a0027ef69a12d0fbcedb0301b41430ec3"

  url "https://github.com/smokey18/flatmate/releases/download/v#{version}/Flatmate.zip"
  name "Flatmate"
  desc "Leaves passive-aggressive sticky notes about how you use your computer"
  homepage "https://github.com/smokey18/flatmate"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Flatmate.app"

  # The app is not notarized, so macOS would block it on first open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Flatmate.app"]
  end

  uninstall quit: "io.kmbo.flatmate"

  zap trash: "~/Library/Preferences/io.kmbo.flatmate.plist"
end
