# github-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/github-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class GithubCli < Formula
  desc "GitHub 저장소·이슈·PR·라벨·Actions 관리(GHES는 프로필)"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.0/github-cli-v0.11.0-darwin-arm64.tar.gz"
      sha256 "41f5abd1181991792835068141464a5cf7ce9d215b707e5d406eceb031fbad87"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.0/github-cli-v0.11.0-darwin-amd64.tar.gz"
      sha256 "d4d52392c8afed287f57b43ebf9106e60327784c4243996ea7f20f6600aa2cc8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.0/github-cli-v0.11.0-linux-arm64.tar.gz"
      sha256 "14013cb0d36e78e6c322350641c866e139c54607d7ae19ae0ac4dc3252c6341d"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/github/v0.11.0/github-cli-v0.11.0-linux-amd64.tar.gz"
      sha256 "f17058a7365c5dd9a82061a44c7bff31dccca5c3b237ca550a809d008477552a"
    end
  end

  def install
    bin.install "github-cli"
  end

  test do
    system "#{bin}/github-cli", "--help"
  end
end
