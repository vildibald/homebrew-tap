cask "orlens" do
  version "0.2.2"
  sha256 "4f61d9bb0c3124b56b6704b9838364c30eb0fd977cb5ef675b8311e363f5ce5b"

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
