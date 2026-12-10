cask "orlens" do
  version "1.2.0"
  sha256 "b4fef2ae7d453f15bbdc90f2d73eaa729ea737599b7c2fea6fd40cae8d5e2635"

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
