cask "lyrivo" do
  version "0.1.0"
  sha256 "53379123eabbf78f6744f4505a0f474a6a55103d153866f6683e0838ed293c72"

  url "https://github.com/BardiaT94/Lyrivo/releases/download/v#{version}/lyrivo-macos.zip"
  name "Lyrivo"
  desc "Music player for YouTube Music with lyrics at its center"
  homepage "https://github.com/BardiaT94/Lyrivo"

  depends_on macos: :monterey

  app "Lyrivo.app"

  zap trash: [
    "~/Library/Application Support/lyrivo",
    "~/Library/Caches/lyrivo",
  ]

  caveats <<~EOS
    Lyrivo is not notarized by Apple. The first time, open it once, then go to
    System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
