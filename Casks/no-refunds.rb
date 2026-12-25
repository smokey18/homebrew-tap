cask "no-refunds" do
  version "0.1.1"
  sha256 "2ba149a31ca520b1acb5e2ae957f5c1c4530240654658d54a347444fcd1b4bc7"

  url "https://github.com/smokey18/no-refunds/releases/download/v#{version}/No-Refunds.zip"
  name "No Refunds"
  desc "Prints your day as a shop receipt"
  homepage "https://github.com/smokey18/no-refunds"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "No Refunds.app"

  # The app is not notarized, so macOS would block it on first open.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/No Refunds.app"]
  end

  uninstall quit: "io.kmbo.norefunds"

  zap trash: [
    "~/Library/Application Support/NoRefunds",
    "~/Library/Preferences/io.kmbo.norefunds.plist",
  ]
end
