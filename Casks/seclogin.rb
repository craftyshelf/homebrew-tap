cask "seclogin" do
  version "0.3.0"
  sha256 "80c10b860f3909d742546837cec7c2957bf9d957a83787b470557b5b048c0239"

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
