cask "orlens" do
  version "0.1.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/vildibald/orlens/releases/download/v#{version}/orlens-#{version}-arm64.dmg"
  name "orlens"
  desc "Native Kubernetes desktop client built on GPUI"
  homepage "https://github.com/vildibald/orlens"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "orlens.app"

  # The app is ad-hoc signed, not notarized, so Gatekeeper would refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/orlens.app"]
  end

  zap trash: "~/.orlens"
end
