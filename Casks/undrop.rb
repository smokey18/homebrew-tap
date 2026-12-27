cask "undrop" do
  version "0.1.0"
  sha256 "9a87cc00f86dec117bb6a4336214166667e4fc24b3605de80221f21790125164"

  url "https://github.com/smokey18/undrop/releases/download/v#{version}/Undrop.zip"
  name "Undrop"
  desc "Undo for your local MySQL databases"
  homepage "https://github.com/smokey18/undrop"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Undrop.app"

  # The app is not notarized, so macOS would block it on first open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Undrop.app"]
  end

  uninstall quit: "io.kmbo.undrop"

  # Saved database copies are left alone on purpose.
  zap trash: "~/Library/Preferences/io.kmbo.undrop.plist"
end
