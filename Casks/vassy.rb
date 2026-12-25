cask "vassy" do
  version "1.12.0"
  sha256 "f4f0adf0a6836d51bcd485603b17da84c6b82efbb8d183960f38a8e24a0f4459"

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
