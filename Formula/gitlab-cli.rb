# gitlab-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/gitlab-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class GitlabCli < Formula
  desc "Self-hosted GitLab 프로젝트·MR·이슈·파이프라인 관리"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.15.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.1/gitlab-cli-v0.15.1-darwin-arm64.tar.gz"
      sha256 "31680cde924a05b90414dc27b36a065a72938b1aca6e83675fc302d4dc3768d0"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.1/gitlab-cli-v0.15.1-darwin-amd64.tar.gz"
      sha256 "cad6895dbc78cef6eec4b325868ff6ded3253c1ba874fa0f1f32347f27f1fed2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.1/gitlab-cli-v0.15.1-linux-arm64.tar.gz"
      sha256 "4d1b4c2555903f52c789b10b494739dc61b6aff3fc655ce6962a943d13cc522f"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/gitlab/v0.15.1/gitlab-cli-v0.15.1-linux-amd64.tar.gz"
      sha256 "0fd845179e824fb9dabf2bb4d7187d18747abc2becfeff07924b0bb87b2ec45b"
    end
  end

  def install
    bin.install "gitlab-cli"
  end

  test do
    system "#{bin}/gitlab-cli", "--help"
  end
end
