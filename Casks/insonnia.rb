cask "insonnia" do
  version "0.1.0"
  sha256 "10c025493911882b0c911a1489cd666b86e1aa2c045302d9765c5d28349974c1"

  url "https://github.com/nunziogianfelice/insonnia/releases/download/v#{version}/Insonnia-#{version}.pkg"
  name "Insonnia"
  desc "Menu bar app to keep the Mac awake with the lid closed, with a timer and battery guard"
  homepage "https://github.com/nunziogianfelice/insonnia"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  pkg "Insonnia-#{version}.pkg"

  uninstall launchctl: "it.nunziogianfelice.insonnia",
            quit:      "it.nunziogianfelice.insonnia",
            script:    {
              executable: "/usr/bin/pmset",
              args:       ["-a", "disablesleep", "0"],
              sudo:       true,
            },
            pkgutil:   "it.nunziogianfelice.insonnia",
            delete:    [
              "/Applications/Insonnia.app",
              "/etc/sudoers.d/insonnia",
            ]

  zap trash: [
    "~/Library/Application Support/Insonnia",
    "~/Library/LaunchAgents/it.nunziogianfelice.insonnia.plist",
  ]

  caveats <<~EOS
    Insonnia is not signed with an Apple Developer ID.
    The installer adds /etc/sudoers.d/insonnia, which only allows
    `pmset -a disablesleep 0|1` for your user, and starts the app at login.
  EOS
end
