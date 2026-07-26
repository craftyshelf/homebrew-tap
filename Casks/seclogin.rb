cask "seclogin" do
  version "0.1.4"
  sha256 "85d3b26260c81bc71dcea754cd7d473d8b54aa6fdee0e1269df8ef1d0c450682"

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
