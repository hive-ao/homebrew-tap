# google-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/google-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class GoogleCli < Formula
  desc "구글 워크스페이스 지메일·챗·캘린더·드라이브·킵(OAuth)"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/google/v0.1.0/google-cli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "f3956148a4684123d73c908ce99222906b31a21bd3e7c5f3d048f360c5dda116"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/google/v0.1.0/google-cli-v0.1.0-darwin-amd64.tar.gz"
      sha256 "127342d8b91b77fd2ab30f691036fe05a09cab6cd4a601075493ab9add53fea3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/google/v0.1.0/google-cli-v0.1.0-linux-arm64.tar.gz"
      sha256 "f962f6228444499de4a4149ab8b7fb8ec043406c5af8b2bdcd02bf26f334f07c"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/google/v0.1.0/google-cli-v0.1.0-linux-amd64.tar.gz"
      sha256 "75c4eb632a5f7da95baaefbdf03abf68bb7352c4857c8c598dc1f6b1a6bd4b7e"
    end
  end

  def install
    bin.install "google-cli"
  end

  test do
    system "#{bin}/google-cli", "--help"
  end
end
