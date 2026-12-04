cask "orlens" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "0000000000000000000000000000000000000000000000000000000000000000",
         intel: "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/vildibald/orlens/releases/download/v#{version}/orlens-#{version}-#{arch}.dmg"
  name "orlens"
  desc "Native Kubernetes desktop client built on GPUI"
  homepage "https://github.com/vildibald/orlens"

  depends_on macos: ">= :monterey"

  app "orlens.app"

  # The app is ad-hoc signed, not notarized, so Gatekeeper would refuse to open it.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/orlens.app"]
  end

  zap trash: "~/.orlens"
end
