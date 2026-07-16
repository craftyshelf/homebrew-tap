cask "seclogin" do
  version "0.1.0"
  sha256 "652dff081c284e27c09220514ed503558eb590c15127ecb781c7b8fc32204635"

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
