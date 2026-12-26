cask "contrail" do
  version "0.1.0"
  sha256 "a979af30bc17e1f94c0599ab855d53479e96f022a427c8e26649deccb39c07a2"

  url "https://github.com/smokey18/contrail/releases/download/v#{version}/Contrail.zip"
  name "Contrail"
  desc "Writes your work update from your git commits"
  homepage "https://github.com/smokey18/contrail"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Contrail.app"

  # The app is not notarized, so macOS would block it on first open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Contrail.app"]
  end

  uninstall quit: "io.kmbo.contrail"

  zap trash: "~/Library/Preferences/io.kmbo.contrail.plist"
end
