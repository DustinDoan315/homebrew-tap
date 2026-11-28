cask "copyshape-community" do
  version "1.0.1"
  sha256 "600ba2208def43776f914ea80a7debc6d57d4f32c827291401207a8915233e93"

  url "https://github.com/DustinDoan315/copyshape/releases/download/v#{version}/Copyshape-Community-#{version}.dmg"
  name "Copyshape Community"
  desc "Copy text you can't select, with on-device OCR"
  homepage "https://github.com/DustinDoan315/copyshape"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Copyshape Community.app"

  zap trash: [
    "~/Library/Application Scripts/com.dustindoan.copyshape.community",
    "~/Library/Containers/com.dustindoan.copyshape.community",
  ]
end
