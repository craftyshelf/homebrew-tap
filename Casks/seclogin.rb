cask "seclogin" do
  version "0.1.5"
  sha256 "3a389dd675215d6c7c17af53fbdac5c0aedcd174f5b031586acc40b8921cf6dd"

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
