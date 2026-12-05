cask "orlens" do
  version "1.0.0"
  sha256 "a8cb8997fa00ceac027e3c17c833943baa66f4f7480adafcee0bb7e2fd466000"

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
