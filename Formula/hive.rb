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
      sha256 "ec89fff1597aa33a628e4cca6697f07ce59c6c31d42be72550057a08fe989623"
    end
    on_intel do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.42/hive-v0.1.42-darwin-amd64.tar.gz"
      sha256 "2f432b30f728f5154b4fb2c3825049cb8cb4e112f082a294f7373e7f07f89b42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.42/hive-v0.1.42-linux-arm64.tar.gz"
      sha256 "9de2fc06a4af5a977e1483bcf26539ca9ca80f26ff7da8295f30a2bde3675ae0"
    end
    on_intel do
      url "https://github.com/hive-ao/hive-releases/releases/download/v0.1.42/hive-v0.1.42-linux-amd64.tar.gz"
      sha256 "3b9a6dd2328e9ece3d5a6f6c27c271da535399a2fb2b970d5b551b33048a8027"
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
