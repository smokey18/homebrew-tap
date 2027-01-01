cask "contrail" do
  version "0.2.0"
  sha256 "5838c831f5cab35f11817f09729bd3bfa943719dadaf6ba91919eeeba00e4197"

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
