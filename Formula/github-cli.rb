# github-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/github-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class GithubCli < Formula
  desc "GitHub 저장소·이슈·PR·라벨·Actions 관리(GHES는 프로필)"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.11.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.1/github-cli-v0.11.1-darwin-arm64.tar.gz"
      sha256 "5d098d9c825984748c3876b7cbe8f2abc3ede646e130fabbda9411e391f336fe"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.1/github-cli-v0.11.1-darwin-amd64.tar.gz"
      sha256 "92dbbc0e363693463ccc4755078a76d7509b235f89422107cf01ed8b4cf65a9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.1/github-cli-v0.11.1-linux-arm64.tar.gz"
      sha256 "539fabd3867332e9d47c537ee16eb3f1da065b2d7b21efd3163d7001a5f0483c"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.1/github-cli-v0.11.1-linux-amd64.tar.gz"
      sha256 "07f37cd45c1ea8bf8452777af21639157f6b9649073e813996a6a3e07aeb0b0c"
    end
  end

  def install
    bin.install "github-cli"
  end

  test do
    system "#{bin}/github-cli", "--help"
  end
end
