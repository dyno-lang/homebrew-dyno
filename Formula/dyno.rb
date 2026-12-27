class Dyno < Formula
  desc "Programming language for robots"
  homepage "https://dyno-lang.org"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/dyno-lang/dyno/releases/download/v0.5.0/dyno-macos-arm64.tar.gz"
      sha256 "444a7b50a665c18f33e98c0dadbd6fda198340674bc3bc762dffb14bf17395c7"
    end
    # No release is built for an Intel Mac, so there it comes from the source.
    on_intel do
      url "https://github.com/dyno-lang/dyno/archive/refs/tags/v0.5.0.tar.gz"
      sha256 "c5b9373f94e03191d6bc16a00d6635a4d0f4a7cfd007b19cc6aa16b84fb2c3ba"

      depends_on "rust" => :build
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dyno-lang/dyno/releases/download/v0.5.0/dyno-linux-arm64.tar.gz"
      sha256 "3e6ae0b0a70949e13ecc999191c9c3c2c4b9969d54308bbdb346454f7e0da340"
    end
    on_intel do
      url "https://github.com/dyno-lang/dyno/releases/download/v0.5.0/dyno-linux-x86_64.tar.gz"
      sha256 "1c39d688a5b99397f04276e77335a2dda4df7be93cf0ef98aa20b43b536c61ce"
    end
  end

  def install
    if File.exist?("Cargo.toml")
      system "cargo", "install", *std_cargo_args
    else
      bin.install "dyno"
    end
    pkgshare.install "examples", "drivers"
  end

  def caveats
    <<~EOS
      The examples and the servo drivers are in:
        #{opt_pkgshare}
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dyno -V")
    system bin/"dyno", "test", pkgshare/"examples/tank.dy"
    assert_match "reached", shell_output("#{bin}/dyno run #{pkgshare}/examples/arm.dy")
  end
end
