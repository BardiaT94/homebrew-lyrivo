cask "lyrivo" do
  version "0.1.1"
  sha256 "c055d928adce33e51c0b5bac9d89874c207dfaf67ad55f9e3d1c303b9cd5c1d0"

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
