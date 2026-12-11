# dooray-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/dooray-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class DoorayCli < Formula
  desc "Dooray 프로젝트·업무·위키·드라이브·메신저 조회·등록·수정"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.10.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.1/dooray-cli-v0.10.1-darwin-arm64.tar.gz"
      sha256 "826ffc3d79488c33c6636d1493f9ec8109b1ec3aa6a7dd38906530e12768a1c0"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.1/dooray-cli-v0.10.1-darwin-amd64.tar.gz"
      sha256 "407fcac5d2fd91c050de78cef7956d60b3c09eed90010b2447a84e2dfb63cb95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.1/dooray-cli-v0.10.1-linux-arm64.tar.gz"
      sha256 "3fc7e04d2c18ec7d2206b445fba3138521725530db59c749c6ddf1d4eb74244c"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/dooray/v0.10.1/dooray-cli-v0.10.1-linux-amd64.tar.gz"
      sha256 "29de846e418ce0ae756a843d8de98ff46fbea040edab9f7479728b629f7a3db8"
    end
  end

  def install
    bin.install "dooray-cli"
  end

  test do
    system "#{bin}/dooray-cli", "--help"
  end
end
