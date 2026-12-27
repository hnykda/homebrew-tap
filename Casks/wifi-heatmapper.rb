cask "wifi-heatmapper" do
  arch arm: "aarch64", intel: "x64"

  # version and sha256 are rewritten by .github/workflows/update.yml from the
  # latest published release. Checksums of all zeros (ending in 0 or 1) are
  # placeholders: there is no release yet.
  version "1.1.0"
  sha256 arm:   "f127ab10b2f34b3901461ccddcb517b8ba8bcdee9a15361175608e7796968d0d",
         intel: "8ab5cad56b53b9637546aceebc86fdb9309f3ff4b1f235d3974e3534d9475eb4"

  url "https://github.com/hnykda/wifi-heatmapper/releases/download/v#{version}/WiFi.Heatmapper_#{version}_#{arch}.dmg"
  name "WiFi Heatmapper"
  desc "Measure Wi-Fi signal and throughput and draw heat maps on a floor plan"
  homepage "https://github.com/hnykda/wifi-heatmapper"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "iperf3"
  depends_on macos: :ventura

  app "WiFi Heatmapper.app"

  zap trash: [
    "~/Library/Application Support/com.github.hnykda.wifi-heatmapper",
    "~/Library/Caches/com.github.hnykda.wifi-heatmapper",
    "~/Library/HTTPStorages/com.github.hnykda.wifi-heatmapper",
    "~/Library/Logs/com.github.hnykda.wifi-heatmapper",
    "~/Library/Preferences/com.github.hnykda.wifi-heatmapper.plist",
    "~/Library/Saved Application State/com.github.hnykda.wifi-heatmapper.savedState",
    "~/Library/WebKit/com.github.hnykda.wifi-heatmapper",
  ]

  caveats <<~EOS
    WiFi Heatmapper is not signed or notarized by Apple, so macOS blocks it
    the first time you open it, and again after each upgrade. To open it:

      1. Open WiFi Heatmapper. When macOS says it cannot verify the app,
         click Done.
      2. Go to System Settings > Privacy & Security, scroll down and click
         Open Anyway.

    Or, if you trust this build, remove the quarantine flag yourself:

      xattr -dr com.apple.quarantine "#{appdir}/WiFi Heatmapper.app"

    Your surveys and floor plans are kept in
      ~/Library/Application Support/com.github.hnykda.wifi-heatmapper/data
    `brew uninstall --zap --cask wifi-heatmapper` deletes them.
  EOS
end
