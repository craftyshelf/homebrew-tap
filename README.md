# craftyshelf tap — install seclogin

[seclogin](https://github.com/craftyshelf/seclogin) — a tray app that opens SSM
port-forward tunnels to private AWS resources (no VPN, no bastion). Installers
are published here; the source is private.

## macOS (Homebrew)

```sh
brew install --cask craftyshelf/tap/seclogin
```

Upgrade later with `brew upgrade --cask seclogin`. The build is unsigned; the
cask strips the quarantine flag so it opens without the Gatekeeper prompt.

## Linux (.deb — Debian/Ubuntu)

```sh
curl -L https://github.com/craftyshelf/homebrew-tap/releases/latest/download/seclogin_amd64.deb -o seclogin.deb
sudo apt install ./seclogin.deb
```

Upgrade by re-running the same command. (Needs `libwebkit2gtk-4.1-0` and
`libayatana-appindicator3-1`, which `apt install ./…` pulls in automatically.)

## Windows

Download and run the installer:
<https://github.com/craftyshelf/homebrew-tap/releases/latest/download/seclogin_x64.msi>

## First run

The app writes a starter config to `~/Library/Application Support/seclogin/`
(macOS) / `~/.config/seclogin/` (Linux) / `%APPDATA%\seclogin\` (Windows) on
first launch. Fill in your `[sso]` block, then click **Connect to AWS**.
