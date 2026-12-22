cask "seclogin" do
  version "0.3.1"
  sha256 "9017c620cf2a1f4cb2b83484a2e628cad4017d517c93551e2f31119c658d3260"

  url "https://github.com/craftyshelf/homebrew-tap/releases/download/v#{version}/seclogin_universal.dmg"
  name "seclogin"
  desc "Tray app for SSM port-forward tunnels to private AWS resources"
  homepage "https://github.com/craftyshelf/seclogin"

  app "seclogin.app"

  # The build is not code-signed, so strip the quarantine flag to skip the
  # "unidentified developer" prompt.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/seclogin.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/seclogin",
  ]
end
