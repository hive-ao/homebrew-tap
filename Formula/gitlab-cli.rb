# gitlab-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/gitlab-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class GitlabCli < Formula
  desc "Self-hosted GitLab 프로젝트·MR·이슈·파이프라인 관리"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.0/gitlab-cli-v0.15.0-darwin-arm64.tar.gz"
      sha256 "5f9b698ce4c8e3d6395f13dfb70c5f2feeda316a5987706c05e5205e2a2ac09b"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.0/gitlab-cli-v0.15.0-darwin-amd64.tar.gz"
      sha256 "2bb6adad6787f85518da15d92b16b6783eb3d5df0bd02c80dbce3d63e7a04bd6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.0/gitlab-cli-v0.15.0-linux-arm64.tar.gz"
      sha256 "0e4e652cceab6783455d4e94fa767e1234045264b3026dde9bcc5d9f030ef6f3"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.0/gitlab-cli-v0.15.0-linux-amd64.tar.gz"
      sha256 "2a05994e7a10b08f33dc2200e368be0a0ee8e6b005b324dd982a1c7102cb4711"
    end
  end

  def install
    bin.install "gitlab-cli"
  end

  test do
    system "#{bin}/gitlab-cli", "--help"
  end
end
