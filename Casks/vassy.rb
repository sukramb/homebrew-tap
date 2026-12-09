cask "vassy" do
  version "1.8.0"
  sha256 "11c844577e1afccd8582e257d9556fe711a228f9a2318ee6755cbb7506d6f099"

  url "https://github.com/sukramb/vassy/releases/download/v#{version}/Vassy.zip"
  name "Vassy"
  desc "Menu bar queue for Claude Code and Codex sessions that are waiting on you"
  homepage "https://www.vassy.app/"

  livecheck do
    url "https://www.vassy.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Vassy.app"

  caveats <<~EOS
    Open Vassy once to choose which agents it watches; it adds a hook to each.
    Before uninstalling, remove those hooks with:
      ~/.vassy/hook --uninstall
  EOS
end
