# m365-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/m365-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class M365Cli < Formula
  desc "Microsoft 365 메일·캘린더·To Do·OneDrive·OneNote(Graph)"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/msgraph/v0.1.0/m365-cli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "0498a770dbe871f5e4630283461287597bc15d35f2503e0974c6031dfa85da2a"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/msgraph/v0.1.0/m365-cli-v0.1.0-darwin-amd64.tar.gz"
      sha256 "7afb6367c9a2d65b77d3206bb877a0f1bc03021ee1c3a3bbef222467372dc56d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/msgraph/v0.1.0/m365-cli-v0.1.0-linux-arm64.tar.gz"
      sha256 "5aeec2d82fa8b5366bbe5d194ac3a13d2f1c8f3c8e57c4cdec90f6586889a31c"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/msgraph/v0.1.0/m365-cli-v0.1.0-linux-amd64.tar.gz"
      sha256 "4afc8585d4f01532cc23ee7baff171153ef8a6d154da7afc87a8623e6cb498d4"
    end
  end

  def install
    bin.install "m365-cli"
  end

  test do
    system "#{bin}/m365-cli", "--help"
  end
end
