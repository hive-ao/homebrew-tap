# dooray-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/dooray-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class DoorayCli < Formula
  desc "Dooray 프로젝트·업무·위키·드라이브·메신저 조회·등록·수정"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.11.0/dooray-cli-v0.11.0-darwin-arm64.tar.gz"
      sha256 "dc4a1351878adbade17b58cbb969702871f9c918a843cb41c4d5546924a44d6c"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.11.0/dooray-cli-v0.11.0-darwin-amd64.tar.gz"
      sha256 "063937fb5962b022451d624b79bd4118fd577a7e6112b9f8b3ad92cc03f851fc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.11.0/dooray-cli-v0.11.0-linux-arm64.tar.gz"
      sha256 "c76feadc55a9bba815085435cf4ae4bbb510303b70f4c2406fd2388b96fef6fe"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.11.0/dooray-cli-v0.11.0-linux-amd64.tar.gz"
      sha256 "e62ea1c63acdc7fcff23c4750476229588cf1f369b98b6d3eb3403492cc9e99f"
    end
  end

  def install
    bin.install "dooray-cli"
  end

  test do
    system "#{bin}/dooray-cli", "--help"
  end
end
