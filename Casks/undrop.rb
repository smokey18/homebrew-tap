cask "undrop" do
  version "0.2.0"
  sha256 "6b1365300f284cb55edd6ba56c4c59fb8c8cc31d97f07383c2725cc0262a3de7"

  url "https://github.com/smokey18/undrop/releases/download/v#{version}/Undrop.zip"
  name "Undrop"
  desc "Undo for your local databases"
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
