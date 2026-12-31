cask "lyrivo" do
  version "0.5.0"
  sha256 "6edbe906dea3c1d90faa2ac3547bcf1ec89db757f615d6651b00bf8d2bb2d6e9"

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
