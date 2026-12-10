cask "orlens" do
  version "1.1.1"
  sha256 "778199d9180b16fbfeed4a905e27195a4ff436374923c3e69a597f94643de878"

  url "https://github.com/vildibald/orlens/releases/download/v#{version}/orlens-#{version}-arm64.dmg"
  name "orlens"
  desc "Native Kubernetes desktop client built on GPUI"
  homepage "https://github.com/vildibald/orlens"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "orlens.app"

  # The app is ad-hoc signed, not notarized, so Gatekeeper would refuse to open it.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/orlens.app"]
  end

  zap trash: "~/.orlens"
end
