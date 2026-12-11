# dooray-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/dooray-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class DoorayCli < Formula
  desc "Dooray 프로젝트·업무·위키·드라이브·메신저 조회·등록·수정"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.0/dooray-cli-v0.10.0-darwin-arm64.tar.gz"
      sha256 "217001f074e9816343708436de9f8c5efe3fae6669803f08ed3b952b324b3d5b"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.0/dooray-cli-v0.10.0-darwin-amd64.tar.gz"
      sha256 "76ecf02748e72707b6cfe4e3f61f06edd0843b71e7b818799bb051a892d907fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.0/dooray-cli-v0.10.0-linux-arm64.tar.gz"
      sha256 "cf48fa89f3f12d1d7c1fdb3427064af3397e48801d83c5639a72744f7ec41750"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.0/dooray-cli-v0.10.0-linux-amd64.tar.gz"
      sha256 "9cf1563bd0b268242d665e22ab25aa514a4302a50fe66cac0f844eb758cb06f5"
    end
  end

  def install
    bin.install "dooray-cli"
  end

  test do
    system "#{bin}/dooray-cli", "--help"
  end
end
