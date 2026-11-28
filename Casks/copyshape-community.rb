cask "copyshape-community" do
  version "1.0.0"
  sha256 "5ded1ea88e303752931b0849406494095c1f40567d4a3885cd2598e65590b1d7"

  url "https://github.com/DustinDoan315/copyshape/releases/download/v#{version}/Copyshape-Community-#{version}.dmg"
  name "Copyshape Community"
  desc "Copy text you can't select, with on-device OCR"
  homepage "https://github.com/DustinDoan315/copyshape"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Copyshape Community.app"

  zap trash: [
    "~/Library/Application Scripts/com.dustindoan.copyshape.community",
    "~/Library/Containers/com.dustindoan.copyshape.community",
  ]
end
