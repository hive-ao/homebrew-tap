# weather-cli Homebrew formula — go-platform-cli의 scripts/release/package.sh가 릴리스마다 버전·주소·체크섬을 채워 만든다.
# 직접 고치지 않는다. 탭 저장소(hive-ao/homebrew-tap)의 Formula/weather-cli.rb에는 scripts/release/tap-sync.sh가 넣는다.
class WeatherCli < Formula
  desc "Open-Meteo(키 없음) 날씨 예보·대기질·과거 관측·지명 찾기"
  homepage "https://github.com/hive-ao/go-platform-cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/weather/v0.1.0/weather-cli-v0.1.0-darwin-arm64.tar.gz"
      sha256 "773b9c3eb5e8f8980cdadf36728ee119f8937954a08ce6c05ab4dff4070cabbe"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/weather/v0.1.0/weather-cli-v0.1.0-darwin-amd64.tar.gz"
      sha256 "3052f71a03a2b69c572441bc99f2ed0285618741ac561db493487e3a51091104"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/weather/v0.1.0/weather-cli-v0.1.0-linux-arm64.tar.gz"
      sha256 "1fb82af0cda62440a4fe5553c9140e6c7ad705e4d69b0e708b6f1be021e1eec4"
    end
    on_intel do
      url "https://github.com/hive-ao/go-platform-cli/releases/download/cli/weather/v0.1.0/weather-cli-v0.1.0-linux-amd64.tar.gz"
      sha256 "b8d1659e164946cd182c4ffd25aefccc785c15fa9ce08cb36f5ee68e4204e39a"
    end
  end

  def install
    bin.install "weather-cli"
  end

  test do
    system "#{bin}/weather-cli", "--help"
  end
end
