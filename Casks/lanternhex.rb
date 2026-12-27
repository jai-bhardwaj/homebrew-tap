cask "lanternhex" do
  version "0.7.5"
  sha256 "db30b290ec50f796a4944b4d485993f86ae4d67f50a1c3b18855a1060db0bb1a"

  url "https://github.com/jai-bhardwaj/lanternhex/releases/download/v#{version}/Lanternhex-#{version}.dmg"
  name "Lanternhex"
  desc "Native client for Kubernetes secrets, deployments, pods and services"
  homepage "https://github.com/jai-bhardwaj/lanternhex"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  # A bare symbol already means "this version or newer"; the string comparison
  # form is deprecated and warned on every brew command that touched this tap.
  depends_on macos: :sonoma

  app "Lanternhex.app"

  # Lanternhex is ad-hoc signed (personal project, no Apple Developer account).
  # Homebrew has already verified the DMG against the sha256 above, which is
  # published in the repo's release manifest alongside the code that built it.
  # Without this, Gatekeeper would refuse the first launch outright.
  #
  # must_succeed: false because this must never be able to fail an install.
  # `xattr -dr` exits non-zero when the path isn't there (an app the user moved),
  # and a failed step aborts the whole install for something entirely
  # recoverable. Worst case without it is one Gatekeeper prompt on first launch;
  # worst case with it is no app at all.
  #
  # {{appdir}} is Homebrew's own placeholder, filled in at install time. This
  # needs Homebrew 6.0.16 (August 2026) or newer; `brew update` brings it.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Lanternhex.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Caches/com.sujalsharma.k8secret",
    "~/Library/HTTPStorages/com.sujalsharma.k8secret",
    "~/Library/HTTPStorages/com.sujalsharma.k8secret.binarycookies",
    "~/Library/Preferences/com.sujalsharma.k8secret.plist",
    "~/Library/Saved Application State/com.sujalsharma.k8secret.savedState",
  ]

  caveats <<~EOS
    Lanternhex is ad-hoc signed and not notarized — integrity is verified by the sha256 in this
    cask, which matches release/latest.json in the main repo. The app updates
    itself (sha256-gated); `brew upgrade` will also work but isn't required.
  EOS
end
