cask "vassy" do
  version "1.4.0"
  sha256 "7f8efda6b6644e17c8e013bd27eb109fc486286866dbbba3bf0da972adc51baf"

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
