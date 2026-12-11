# brave-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/brave-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class BraveCli < Formula
  desc "Brave Search API 웹·뉴스·이미지·동영상 검색, 자동완성, 요약"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/brave/v0.1.0/brave-cli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "797fd0ce8e4378eec5e077044c82e2f064a82014ee8347b2e9c8262a7f9cda94"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/brave/v0.1.0/brave-cli-v0.1.0-darwin-amd64.tar.gz"
      sha256 "4f08ee101977b2a4daba9f163cb94d03f71cb040f25ec32e6bcb190553da89db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/brave/v0.1.0/brave-cli-v0.1.0-linux-arm64.tar.gz"
      sha256 "d3383d3d45d86df8171829213e8f07aa59ffa8f5832980140f3eb5a8072eb520"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/brave/v0.1.0/brave-cli-v0.1.0-linux-amd64.tar.gz"
      sha256 "0452e6f2e2384877c8b9cb217ecc048564869293c8c004bb5f9ea83584a13156"
    end
  end

  def install
    bin.install "brave-cli"
  end

  test do
    system "#{bin}/brave-cli", "--help"
  end
end
