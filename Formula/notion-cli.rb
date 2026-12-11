# notion-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/notion-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class NotionCli < Formula
  desc "Notion 검색·페이지·블록·데이터베이스·댓글·사용자 조회·작성"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/notion/v0.1.0/notion-cli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "bfc354f9cfb9285b62be380959b8460f3a4bf97d3919cc6beae73be80a9a4021"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/notion/v0.1.0/notion-cli-v0.1.0-darwin-amd64.tar.gz"
      sha256 "35b341aca58f26283c6e6154b99fe7cc1041fd0f4872bfe6a8610ebeb113c51b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/notion/v0.1.0/notion-cli-v0.1.0-linux-arm64.tar.gz"
      sha256 "b5a0a6f887ff70fdd5d53cb0047f72a49408811a50f1f0b87d48f670150312d1"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/notion/v0.1.0/notion-cli-v0.1.0-linux-amd64.tar.gz"
      sha256 "80b80c2de55ba7409370f7bb1a432544ccaff0c29d4113cade8739233fdfc820"
    end
  end

  def install
    bin.install "notion-cli"
  end

  test do
    system "#{bin}/notion-cli", "--help"
  end
end
