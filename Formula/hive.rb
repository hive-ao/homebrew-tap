# 하이브 Homebrew formula — scripts/release/brew-formula.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 탭 저장소(hive-ao/homebrew-tap)의 Formula/hive.rb로 올린다. 직접 고치지 않는다.
class Hive < Formula
  desc "claude 세션을 여럿 띄워 일을 나누고 웹 화면으로 관제하는 하이브"
  homepage "https://github.com/hive-ao/hive-releases"
  version "0.1.42"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.42/hive-v0.1.42-darwin-arm64.tar.gz"
      sha256 "9c29e874e7c2bfb64331bae4d36f84e08b08121542c5981000e805e286b66ddb"
    end
    on_intel do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.42/hive-v0.1.42-darwin-amd64.tar.gz"
      sha256 "77d76d7076519663b57976be26d429f553f61bdea2673cc0bbddc6128c33f0a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.42/hive-v0.1.42-linux-arm64.tar.gz"
      sha256 "75c93b24e98eccd908dbf285001539258637218259bcf450060c1540c2d419c9"
    end
    on_intel do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.42/hive-v0.1.42-linux-amd64.tar.gz"
      sha256 "fa3b1f4cd0f24bdf717be91cffd1f68c93c68633d25cda69ac03f7363d939897"
    end
  end

  # homebrew-core에 Apache Hive가 `hive`라는 이름으로 있다 — `brew install hive`는 그쪽을 깐다.
  # 이 formula는 `brew install hive-ao/tap/hive`로만 깐다.
  depends_on "tmux"

  conflicts_with "hive", because: "Apache Hive도 `hive` 명령을 설치한다"

  def install
    bin.install "hive", "hivectl"
    doc.install "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      서비스 등록·기동은 설치 뒤 한 번:
        hive install
      올리기는 brew가 한다(하이브 업데이터는 바이너리를 바꾸지 않는다):
        brew upgrade hive-ao/tap/hive && hivectl system restart
      지우기: hive uninstall 뒤 brew uninstall hive-ao/tap/hive
      claude는 따로 설치한다(tmux는 brew가 함께 깐다).
    EOS
  end

  test do
    assert_match "v#{version}", shell_output("#{bin}/hive version")
  end
end
