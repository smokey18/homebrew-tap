cask "no-refunds" do
  version "0.1.2"
  sha256 "de33938d5e77003a3204171d79a063e1e61da831d525f6d76e010f3350f3786d"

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
